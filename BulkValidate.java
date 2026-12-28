import org.hl7.fhir.model.core.ImplementationGuide;
import org.hl7.fhir.model.utilities.formats.FhirFormat;
import org.hl7.fhir.utilities.ByteProvider;
import org.hl7.fhir.utilities.FhirPublication;
import org.hl7.fhir.utilities.validation.ValidationMessage;
import org.hl7.fhir.validation.ValidationEngine;
import org.hl7.fhir.validation.ValidationRecord;
import org.hl7.fhir.validation.service.model.InstanceValidatorParameters;
import java.io.PrintWriter;
import java.nio.file.*;
import java.util.*;
import java.util.concurrent.*;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.regex.Pattern;

/**
 * Loads the HL7 validator's engine once and validates every Bundle of a folder against the ECCDM.
 * Written for validator_cli.jar 7.0.10. Run from the ncr-to-eccdm folder:
 *
 *   java -cp validator_cli.jar BulkValidate.java data-output/bundles data-output/validation
 *
 * Options, after the two folders:
 *   --threads 4   how many Bundles to check side by side (default 4)
 *   --limit 100   only the first 100 Bundles
 *   --no-tx       don't use the terminology server; codes are then mostly NOT checked
 *
 * Writes summary.txt (also shown on screen) and errors.csv (one line per error) to the second folder.
 * The exit code is 1 if there are unexpected errors, or Bundles or codes that could not be checked.
 */
public class BulkValidate {
  static final List<String> IGS = List.of("hl7.fhir.eu.base#2.0.0", "cancer-common/fsh-generated/resources");
  static final String TX = "https://tx.fhir.org";

  /** One kind of message: how often it occurs, in how many Bundles, and one Bundle to look at. */
  static class Kind {
    int count, bundles;
    String example;
  }

  static final Map<String, Kind> unexpected = new HashMap<>(), expected = new HashMap<>(), warnings = new HashMap<>(), infos = new HashMap<>();
  static final List<String> csv = new ArrayList<>(), crashed = new ArrayList<>();
  static int clean, onlyExpected, withUnexpected, serverFailed;

  /**
   * NKR doesn't record the intent of a treatment of metastatic disease, so the map sends "unknown" there,
   * and the ECCDM only allows curative or palliative.
   */
  static boolean isIntentError(ValidationMessage m) {
    return "Terminology_TX_Code_ValueSet".equals(m.getMessageId())
        && m.getMessage().startsWith("No code provided")
        && m.getMessage().matches("(?s).*/ValueSet/(surgery|cancer-treatment)-intent-vs\\b.*");
  }

  public static void main(String[] args) throws Exception {
    Path in = Path.of(args[0]), out = Files.createDirectories(Path.of(args[1]));
    int threads = 4, limit = Integer.MAX_VALUE;
    boolean tx = true;
    for (int i = 2; i < args.length; i++) {
      switch (args[i]) {
        case "--threads" -> threads = Integer.parseInt(args[++i]);
        case "--limit" -> limit = Integer.parseInt(args[++i]);
        case "--no-tx" -> tx = false;
        default -> throw new IllegalArgumentException("Unknown option " + args[i]);
      }
    }
    List<Path> files;
    try (var s = Files.list(in)) {
      files = s.filter(f -> f.toString().endsWith(".json")).sorted().limit(limit).toList();
    }

    // One engine per thread: they are not built to be shared. Costs memory, about 1 GB each.
    long start = System.nanoTime();
    boolean useTx = tx;
    var pool = Executors.newFixedThreadPool(threads);
    var engines = new ArrayList<ValidationEngine>();
    engines.add(load(useTx)); // alone, so that it can download missing packages undisturbed
    var loading = new ArrayList<Future<ValidationEngine>>();
    for (int w = 1; w < threads; w++) loading.add(pool.submit(() -> load(useTx)));
    for (var l : loading) engines.add(l.get());
    System.out.printf("Loaded in %.1f s%n", (System.nanoTime() - start) / 1e9);

    long t = System.nanoTime();
    var next = new AtomicInteger();
    var jobs = new ArrayList<Future<?>>();
    for (ValidationEngine own : engines) {
      jobs.add(pool.submit(() -> {
        for (int i; (i = next.getAndIncrement()) < files.size(); ) {
          Path f = files.get(i);
          try {
            var messages = validate(own, f);
            // The terminology server sometimes fails to answer; ask again before giving up
            for (int retry = 0; retry < 3 && messages.stream().anyMatch(BulkValidate::isServerFailure); retry++) {
              Thread.sleep(1000L << retry);
              messages = validate(own, f);
            }
            add(f, messages);
          } catch (Exception | StackOverflowError e) {
            synchronized (BulkValidate.class) { crashed.add(f.getFileName() + "  " + e); }
          }
          if ((i + 1) % 1000 == 0) {
            double sec = (System.nanoTime() - t) / 1e9;
            System.out.printf("%d of %d Bundles, about %.0f min left%n", i + 1, files.size(), sec / (i + 1) * (files.size() - i - 1) / 60);
          }
        }
      }));
    }
    pool.shutdown();
    for (var j : jobs) j.get();
    double sec = (System.nanoTime() - t) / 1e9;

    Collections.sort(csv);
    try (var w = new PrintWriter(Files.newBufferedWriter(out.resolve("errors.csv")))) {
      w.println("bundle,expected,type,resource,path,message");
      csv.forEach(w::println);
    }
    var sb = new StringBuilder();
    sb.append(String.format("%d Bundles in %s, %s%n%n", files.size(), in, tx ? "terminology server " + TX : "NO terminology server: codes mostly not checked"));
    sb.append(String.format("%7d without errors%n%7d with only the expected intent errors%n%7d with unexpected errors%n%7d could not be checked%n",
        clean, onlyExpected, withUnexpected, crashed.size()));
    crashed.stream().sorted().limit(20).forEach(c -> sb.append("        ").append(c).append(System.lineSeparator()));
    if (serverFailed > 0) {
      sb.append(String.format("%n%7d of these have codes that the terminology server failed to check. Run again later.%n", serverFailed));
    }
    section(sb, "UNEXPECTED ERRORS", unexpected);
    section(sb, "EXPECTED ERRORS: treatment intent unknown (metastatic disease)", expected);
    section(sb, "WARNINGS", warnings);
    section(sb, "INFORMATION", infos);
    Files.writeString(out.resolve("summary.txt"), sb.toString());
    System.out.println();
    System.out.print(sb);
    System.out.printf("%n%.0f s, %.1f ms per Bundle. Details: %s and %s%n", sec, 1000 * sec / Math.max(1, files.size()),
        out.resolve("summary.txt"), out.resolve("errors.csv"));
    System.exit(withUnexpected + serverFailed + crashed.size() > 0 ? 1 : 0);
  }

  static ValidationEngine load(boolean tx) throws Exception {
    var builder = new ValidationEngine.ValidationEngineBuilder().withVersion("4.0.1");
    builder = tx ? builder.withTxServer(TX, null, FhirPublication.R4, "true")
        : builder.withNoTerminologyServer().withCanRunWithoutTerminologyServer(true);
    ValidationEngine engine = builder.fromSource("hl7.fhir.r4.core#4.0.1");
    for (String ig : IGS) {
      engine.getIgLoader().loadIg(new ArrayList<ImplementationGuide>(), new HashMap<String, ByteProvider>(), ig, false);
    }
    engine.prepare();
    return engine;
  }

  static List<ValidationMessage> validate(ValidationEngine engine, Path file) throws Exception {
    var records = new ArrayList<ValidationRecord>();
    engine.validate(file.toString(), ByteProvider.forBytes(Files.readAllBytes(file)), FhirFormat.JSON,
        new InstanceValidatorParameters(), records);
    var messages = new ArrayList<ValidationMessage>();
    for (var r : records) messages.addAll(r.getMessages());
    return messages;
  }

  /** The code was not checked because the server gave no usable answer. The validator only warns about it. */
  static boolean isServerFailure(ValidationMessage m) {
    String id = String.valueOf(m.getMessageId());
    return id.startsWith("Terminology_TX_Error_") || id.startsWith("TX_SERVER_");
  }

  static synchronized void add(Path file, List<ValidationMessage> messages) {
    String name = file.getFileName().toString().replaceFirst("\\.json$", "");
    boolean bad = false, exp = false;
    var seen = new HashSet<String>();

    // Resources whose only errors are intent errors. A reference to one of those fails too
    // ("Unable to find a profile match"), which is then also expected. Any other error is unexpected.
    Set<String> intentOnly = new HashSet<>(), otherwise = new HashSet<>();
    for (var m : messages) {
      if (m.getLevel().isError()) (isIntentError(m) ? intentOnly : otherwise).add(resourceOf(m));
    }
    intentOnly.removeAll(otherwise);
    for (var m : messages) {
      boolean error = m.getLevel().isError(), known = error && (isIntentError(m) || intentOnly.contains(referenceIn(m)));
      var map = known ? expected : error ? unexpected
          : m.getLevel() == ValidationMessage.IssueSeverity.WARNING ? warnings : infos;
      bad |= error && !known;
      exp |= known;

      // Bundle.entry[3].resource/*Procedure/X-1-surgery*/.extension[0].url -> resource X-1-surgery, path Procedure.extension.url
      String loc = m.getLocation() == null ? "" : m.getLocation(), resource = resourceOf(m), path = loc;
      var x = LOCATION.matcher(loc);
      if (x.matches()) path = x.group(1) + x.group(3);
      path = path.replaceAll("\\[\\d+\\]", "");
      String text = m.getMessage().replaceAll("\\s+", " ");
      String type = path + System.lineSeparator() + "                   "
          + text.replaceAll("FAKE[-_](EPISODE|PATIENT)[-_]\\d+", "<id>").replaceAll("\\[\\d+\\]", "[]");
      if (!error) type = type.replaceAll("Unknown Code '[^']*'", "Unknown Code '<code>'"); // else one kind per ICD-O code
      Kind k = map.computeIfAbsent(type, z -> new Kind());
      k.count++;
      if (k.example == null || name.compareTo(k.example) < 0) k.example = name;
      if (seen.add(type)) k.bundles++;
      if (error) {
        csv.add(String.join(",", name, known ? "yes" : "no", q(String.valueOf(m.getMessageId())), q(resource), q(path), q(text)));
      }
    }
    if (messages.stream().anyMatch(BulkValidate::isServerFailure)) serverFailed++;
    if (bad) withUnexpected++; else if (exp) onlyExpected++; else clean++;
  }

  static final Pattern LOCATION = Pattern.compile(".*/\\*(\\w+)/([^*]*)\\*/(.*)");
  static final Pattern NO_MATCH = Pattern.compile("Unable to find a profile match for (\\w+/\\S+) among choices.*", Pattern.DOTALL);

  /** The resource a message is about, such as Procedure/FAKE-EPISODE-1-surgery. */
  static String resourceOf(ValidationMessage m) {
    var x = LOCATION.matcher(m.getLocation() == null ? "" : m.getLocation());
    return x.matches() ? x.group(1) + "/" + x.group(2) : "";
  }

  /** The resource that a failed reference points to, or null for any other message. */
  static String referenceIn(ValidationMessage m) {
    var x = NO_MATCH.matcher(m.getMessage());
    return x.matches() ? x.group(1) : null;
  }

  static String q(String s) {
    return '"' + s.replace("\"", "\"\"") + '"';
  }

  static void section(StringBuilder sb, String title, Map<String, Kind> kinds) {
    String nl = System.lineSeparator();
    sb.append(nl).append(title).append(nl);
    if (kinds.isEmpty()) sb.append("  none").append(nl);
    else sb.append("    times  Bundles").append(nl);
    kinds.entrySet().stream()
        .sorted(Comparator.<Map.Entry<String, Kind>>comparingInt(e -> -e.getValue().bundles).thenComparing(Map.Entry::getKey))
        .forEach(e -> sb.append(String.format("%9d%9d  %s%n                   e.g. %s%n",
            e.getValue().count, e.getValue().bundles, e.getKey(), e.getValue().example)));
  }
}
