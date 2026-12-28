<img src="https://github.com/IKNL/guidelines/blob/master/resources/logos/iknl_nl.png?raw=true" width=200 align="right">

# NKR to ECCDM

Turns rows of the NKR synthetic breast cancer dataset into FHIR R4 Bundles for the European Common Cancer Data Model (ECCDM), using a FHIR Mapping Language (FML) map.

[MAPPING.md](MAPPING.md) explains the mapping: every column, the codes used, the gaps in the ECCDM and the open choices. Last updated on 28 December 2026.

The dataset is not in this repository, because its terms don't allow publishing it, edited or not. You can [request it from IKNL](https://iknl.nl/nkr/cijfers-op-maat/synthetische-dataset) (page in Dutch) and put the Excel file in `data-input/`.

Run all commands from this folder.

## Folders and files

| Path | What it holds |
|---|---|
| `data-input/` | The Excel file, `rows/` (made in step 4) and `sample-rows/` (four fixed examples). Not in git |
| `data-output/` | Generated Bundles and validation reports. Not in git |
| `input/maps/` | The map, `NkrBreastToEccdm.map`. Edit this copy |
| `input/fsh/` | Our source model and ConceptMaps, in FSH. SUSHI needs them here |
| `defs/` | What the validator reads: the compiled FSH plus a copy of the map |
| `cancer-common/` | The ECCDM profiles, cloned from GitHub |
| `BulkTransform.java` | Transforms a whole folder of rows, see step 5 |
| `BulkValidate.java` | Validates a whole folder of Bundles, see step 6 |
| `load_bundles.py` | Loads a folder of Bundles into a FHIR server, see step 7 |

## Set up once

### 1. Install the tools

You need Java 17 or later, Node, Python and git.

```
npm install -g fsh-sushi
python3 -m venv venv
source venv/bin/activate
pip install pandas openpyxl
curl -LO https://github.com/hapifhir/org.hl7.fhir.core/releases/latest/download/validator_cli.jar
```

In a new terminal, run `source venv/bin/activate` again before step 4. The map was tested with validator 7.0.10.

### 2. Get and compile the ECCDM profiles

```
git clone -b fhir-profiles-initial https://github.com/hl7-eu/cancer-common
(cd cancer-common && sushi build .)
```

## Run

### 3. Compile our FSH and fill `defs/`

```
sushi build .
mkdir -p defs
cp fsh-generated/resources/*.json input/maps/NkrBreastToEccdm.map defs/
```

Repeat this step after you change a `.fsh` file. SUSHI's warnings about names such as `key_nkr` are harmless.

**If you only edited the map, copy it again.** The validator reads the copy in `defs/`, so without this it keeps using the old version:

```
cp input/maps/NkrBreastToEccdm.map defs/
```

### 4. Make the input rows

```
python3 preprocess.py "data-input/NKR_IKNL_breast_syntheticdata 1.xlsx" data-input/rows --limit 10
```

This writes one JSON file per row. Leave out `--limit 10` to convert all 60,000 rows.

### 5. Transform rows into Bundles

#### One row

```
mkdir -p data-output
java -jar validator_cli.jar transform \
  https://iknl.nl/fhir/StructureMap/NkrBreastToEccdm \
  data-input/rows/FAKE_EPISODE_1.json \
  -version 4.0 -ig defs -output data-output/bundle1.json
```

**Look for `...success` in the output.** The line "Successfully transformed" is printed even when the transform failed. A failed run shows `...Failure:` with the reason, and any older Bundle with that name stays in place.

#### All rows

The command for one row loads the FHIR packages again each time. `BulkTransform.java` uses the same engine but loads it once, so it suits the full dataset:

```
java -cp validator_cli.jar BulkTransform.java defs data-input/rows data-output/bundles
```

It transforms every row in `data-input/rows` and gives each Bundle the name of its row. Rows that fail are listed on screen with the reason, and any older Bundle with that name stays in place.

All 60,000 rows should take about 15 minutes, estimated from a test with 8,000 rows on another computer. To go faster, start four copies, each in its own terminal, with `1/4`, `2/4`, `3/4` or `4/4` at the end of the command.

The program was written for validator 7.0.10. Another version of `validator_cli.jar` may need changes to it.

### 6. Validate Bundles against the ECCDM

#### One Bundle

```
java -jar validator_cli.jar data-output/bundle1.json -version 4.0 \
  -ig hl7.fhir.eu.base#2.0.0 -ig cancer-common/fsh-generated/resources
```

The four sample rows give 0 errors, with warnings. Rows with metastases (`cm` = 1) and a treatment, or with surgery of a metastasis (`meta_chir` = 1), do give errors: the ECCDM requires a curative or palliative intent, and the map sends "unknown" because NKR doesn't record it.

#### All Bundles

This checks a whole folder and gives a summary of the errors by type:

```
java -cp validator_cli.jar BulkValidate.java data-output/bundles data-output/validation
```

It writes two files to `data-output/validation`, replacing those of an earlier run:

- `summary.txt`, also shown on screen: each kind of error and warning, how often it occurs, in how many Bundles, and one Bundle to look at.
- `errors.csv`: one line per error, with the Bundle, the resource and the path.

**Look at "UNEXPECTED ERRORS" first.** Two kinds of errors are listed separately as expected, together with the "Unable to find a profile match" errors they cause in resources that refer to them:

- The intent errors described under "One Bundle".
- 18 in situ codes in the dataset that ICD-O-3.2 doesn't list, see the open question in [MAPPING.md](MAPPING.md). You only get these with a server that has ICD-O-3.2, see below.

| Option | What it does |
|---|---|
| `--limit 100` | Checks only the first 100 Bundles |
| `--threads 4` | How many Bundles to check side by side. Default 4, each needs about 1 GB of memory |
| `--tx URL` | Uses another terminology server |
| `--no-tx` | Works without the terminology server, but then misses wrong codes |

By default the program sends the codes, not the Bundles, to HL7's public terminology server, tx.fhir.org. With `--no-tx`, a SNOMED code that doesn't exist or isn't in the required value set gives no error. If the server fails to answer, the program asks again, and the summary says so if codes stayed unchecked.

#### Checking the ICD-O-3 codes

The map gives ICD-O-3 codes version 3.2, which tx.fhir.org doesn't have. With that server you get warnings that these codes can't be validated, and wrong ones aren't found. Health Samurai's server does have ICD-O-3.2:

```
java -cp validator_cli.jar BulkValidate.java data-output/bundles data-output/validation-icdo \
  --tx https://tx-sandbox.health-samurai.io/fhir
```

It is a sandbox, so it may change or disappear. That's why it isn't the default. Bundles made before the map had the version (28 December 2026) give false errors there, such as "Unknown code 'C50.8'": make them again with step 5.

All 60,000 Bundles took 12 minutes with four threads on another computer (4 cores, 28 December 2026). None had unexpected errors. Some had only the expected intent errors.

Lines with "ignored due to error" while loading are harmless: they are example files of the ECCDM that the validator can't read. Like `BulkTransform.java`, the program was written for validator 7.0.10.

### 7. Load all Bundles into a FHIR server

With a HAPI FHIR server running on your computer:

```
python3 load_bundles.py data-output/bundles
```

The program sends each Bundle as a transaction, so the server stores the separate patients, conditions, observations and so on, or nothing from that Bundle if something in it is wrong. Bundles that fail are listed on screen with the reason.

The default address is `http://localhost:8080/fhir`. For another one, add for example `--server http://localhost:8080/baseR4`.

You can run it again: the resources have fixed ids, so they are updated, not duplicated. A resource that a newer Bundle no longer contains does stay on the server.

HAPI only checks the profiles if you set it up to do so. Use step 6 to validate.

## Licence

[MIT](LICENSE). This does not cover the NKR synthetic dataset, which has [its own terms](https://iknl.nl/nkr/cijfers-op-maat/synthetische-dataset).
