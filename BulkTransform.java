import org.hl7.fhir.model.core.ImplementationGuide;
import org.hl7.fhir.model.utilities.formats.FhirFormat;
import org.hl7.fhir.utilities.ByteProvider;
import org.hl7.fhir.validation.ValidationEngine;
import java.nio.file.*;
import java.util.*;

/**
 * Loads the HL7 validator's engine once and runs every row of a folder through NkrBreastToEccdm.
 * Written for validator_cli.jar 7.0.10. Run from the ncr-to-eccdm folder:
 *
 *   java -cp validator_cli.jar BulkTransform.java defs data-input/rows data-output/bundles
 *
 * Optional 4th argument "1/4": only part 1 of 4, so you can start four of these side by side.
 * Each Bundle gets the name of its row. Rows that fail are listed on screen; the exit code is then 1.
 */
public class BulkTransform {
  static final String MAP = "https://iknl.nl/fhir/StructureMap/NkrBreastToEccdm";

  public static void main(String[] args) throws Exception {
    Path defs = Path.of(args[0]).toAbsolutePath().normalize();
    Path rows = Path.of(args[1]);
    Path out = Files.createDirectories(Path.of(args[2]));
    String[] part = (args.length > 3 ? args[3] : "1/1").split("/");
    int k = Integer.parseInt(part[0]), n = Integer.parseInt(part[1]);

    long start = System.nanoTime();
    ValidationEngine engine = new ValidationEngine.ValidationEngineBuilder().withVersion("4.0.1")
        .withNoTerminologyServer().withCanRunWithoutTerminologyServer(true)
        .fromSource("hl7.fhir.r4.core#4.0.1");
    engine.getIgLoader().loadIg(new ArrayList<ImplementationGuide>(), new HashMap<String, ByteProvider>(),
        defs.toString(), false);
    System.out.printf("Loaded in %.1f s%n", (System.nanoTime() - start) / 1e9);

    List<Path> files;
    try (var s = Files.list(rows)) {
      files = s.filter(f -> f.toString().endsWith(".json")).sorted().toList();
    }
    int ok = 0, failed = 0;
    long t = System.nanoTime();
    for (int i = k - 1; i < files.size(); i += n) {
      Path row = files.get(i);
      try {
        byte[] bundle = engine.transform(Files.readAllBytes(row), FhirFormat.JSON, MAP, FhirFormat.JSON);
        if (bundle == null || bundle.length == 0) throw new IllegalStateException("no output");
        Files.write(out.resolve(row.getFileName()), bundle);
        ok++;
      } catch (Exception e) {
        failed++;
        System.out.println("FAILED " + row.getFileName() + "  " + e.getMessage());
      }
      if ((ok + failed) % 1000 == 0) System.out.println((ok + failed) + " rows done");
    }
    double sec = (System.nanoTime() - t) / 1e9;
    System.out.printf("%d ok, %d failed, %.0f s, %.1f ms per row%n", ok, failed, sec, 1000 * sec / Math.max(1, ok + failed));
    System.exit(failed > 0 ? 1 : 0);
  }
}
