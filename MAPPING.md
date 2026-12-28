# NKR synthetic breast data to ECCDM: FHIR mapping

Dec 28, 2026 · @Ward Weistra

The 46 columns of the NKR synthetic breast cancer dataset (60,000 rows, one per patient) map onto 8 ECCDM profiles on branch fhir-profiles-initial with one FML StructureMap per row, producing a transaction Bundle. Diagnosis, laterality, morphology, stage, treatments and vital status fit; dates, intent, receptors and nodal results do not fit cleanly and are listed below as gaps and choices.

## Approach

The mapping runs as five steps, with FML doing all the FHIR shaping and ConceptMaps doing all code translation. The map runs in the HL7 Java validator (7.0.10), and the Bundles for the four sample rows validate against the ECCDM profiles with 0 errors.

1. **Source logical model.** `NkrBreastSyntheticRow.fsh` declares the 46 columns (plus an optional `incdat` for real NKR extracts) as a FHIR logical model, so FML can address them as `src.later`, `src.ct` and so on.
2. **Pre-processing.** `preprocess.py` turns each xlsx row into one JSON instance of that model: blanks and NA are dropped, `"2.0"` becomes `"2"`, counts become integers. FML cannot read xlsx, and the mixed text/number storage would otherwise break every `where v = '1'` test.
3. **ConceptMaps.** `NkrConceptMaps.fsh` holds 13 maps (sex, vital status, laterality, behaviour, grade, ER/PR, HER2, surgery code, T, N, M, stage group). The map calls them with `translate()`, so terminology lives outside the transform and can be reviewed by coders.
4. **StructureMap.** `NkrBreastToEccdm.map` turns one row into one transaction Bundle with PUT entries and deterministic ids (`Patient/FAKE-PATIENT-4`, `Condition/FAKE-EPISODE-4`, `Procedure/FAKE-EPISODE-4-chemo-pre`), so reloading is idempotent. Underscores are replaced because FHIR ids may not contain them.
5. **Validate.** Run `$transform` per row, then validate each Bundle against the cancer-common IG built from the branch. Expect errors for patients whose treatment intent is unknown (see Gaps).

Per row the Bundle holds: 1 Patient, 1 BodyStructure (site and laterality, following the EU core profile), 1 Condition, 1 histology Observation, up to 2 stage Observations (clinical, pathological), 0 to 15 Procedures, 1 follow-up Observation, and optionally up to 6 base Observations for items outside the ECCDM (ER, PR, HER2, tumour size, nodes examined, nodes positive).

## Column mapping

Every column of the synthetic file, with where it lands in the ECCDM and how well it fits. 20 of 46 columns map cleanly, 15 partly, 1 not at all, and 10 have no ECCDM element (mapped optionally to base FHIR).

| NKR column | ECCDM profile and element | Transform and terminology | Fit |
| --- | --- | --- | --- |
| `key_nkr` | Patient.identifier.value (+ Patient.id with \_ to -) | Copied; NamingSystem URI to confirm | Mapped |
| `key_eid` | Condition.identifier.value (+ Condition.id, prefix of all other ids) | Copied | Mapped |
| `leeft` | Patient.birthDate (year only) | incjr − leeft; ±1 year, true birth date unknown | Partial |
| `gesl` | Patient.gender + recordedSexOrGender extension | ConceptMap 1/2/3 to male/female/other; NKR sex is not necessarily sex at birth | Partial |
| `incjr` | Condition diagnosisDate extension; anchor for all dates | Year only; map imputes 1 July unless incdat is present | Partial |
| `vit_stat` | ObservationFollowUpEuCcm vital-status extension; Patient.deceasedDateTime | ConceptMap 0/1 to SNOMED 438949009 Alive / 419099009 Dead | Mapped |
| `vit_stat_int` | Follow-up effectiveDateTime; DeathInfo.date | dx + N days (FHIRPath); accuracy limited by imputed dx | Partial |
| `tumsoort` | Condition.code (2nd coding, NKR local system) | Kept as NKR code; meaning of 501300/502200/503200 inferred, not documented | Partial |
| `diag_basis` | Condition diagnosisDate sub-date choice + Condition.evidence.code | 7/6/3 to BiopsyDate, 5/4/8 to LabReportDate, others to VisitDate; no ECCDM element for basis itself | Partial |
| `topo` | (not used) | Redundant with topo\_sublok | Mapped |
| `topo_sublok` | Condition.bodySite; Procedure.bodySite; BodyStructure includedStructure extension (structure) | ICD-O-3 C504 to C50.4 | Mapped |
| `later` | BodyStructure (EU core profile) includedStructure extension (laterality), linked by core bodySite extension | ConceptMap 1/2/4 to SNOMED Left/Right/Right and left; the profile comes from EU base, which the ECCDM depends on | Mapped |
| `morf` | ObservationHistologyBehaviour.valueCodeableConcept | ICD-O-3 morf/gedrag, e.g. 8500/3 | Mapped |
| `gedrag` | Histology value suffix; Condition.code | Behaviour 3 to SNOMED 254837009, 2 to 189336000 | Mapped |
| `diffgrad` | Condition.stage.type + stage.summary (ECCDM grade pattern) | SNOMED 895467003 Nottingham grade; 1-3 to 1287024003/5/6; 9 omitted | Mapped |
| `ct` | Clinical stage Observation, component T (LOINC 21905-5) | ConceptMap NKR to UICC notation (1C to T1c, IS to Tis, 1M to T1mi) | Mapped |
| `cn` | Clinical stage component N (LOINC 21906-3) | ConceptMap (0I to N0(i+)) | Mapped |
| `cm` | Clinical stage component M (LOINC 21907-1); also intent heuristic | ConceptMap 0/1/X | Mapped |
| `pt` | Pathological stage component T (LOINC 21899-0) | Same T ConceptMap | Mapped |
| `pn` | Pathological stage component N (LOINC 21900-6) | ConceptMap; S suffix to (sn), I to (i+), M to mi | Mapped |
| `pm` | Pathological stage component M (LOINC 21901-4) | Same M ConceptMap | Mapped |
| `stadium` | (not used) | Combined best stage has no ECCDM home; type is Clinical or Pathological only | Gap |
| `cstadium` | Clinical stage Observation.value (code LOINC 21908-9) | ConceptMap 1A to IA etc.; M, X, NVT omitted | Mapped |
| `pstadium` | Pathological stage Observation.value (code LOINC 21902-2) | Same ConceptMap | Mapped |
| `ond_lymf` | Base Observation LOINC 21894-1 (optional) | Integer; 98/99 skipped, meaning to confirm | Outside ECCDM |
| `pos_lymf` | Base Observation LOINC 21893-3 (optional) | Integer; 98/99 skipped | Outside ECCDM |
| `er_stat` | Base Observation LOINC 16112-5 (optional) | 0/1 to SNOMED Negative/Positive; 9 skipped | Outside ECCDM |
| `pr_stat` | Base Observation LOINC 16113-3 (optional) | Same as ER | Outside ECCDM |
| `her2_stat` | Base Observation LOINC 48676-1 (optional) | 0,1 Negative; 2 Equivocal; 3 Positive; 7, 9 skipped; code 4 undocumented | Outside ECCDM |
| `dcis_comp` | (not mapped) | No ECCDM element; could be an Observation or ICD-O-3 coding | Outside ECCDM |
| `multifoc` | (not mapped) | No ECCDM element | Outside ECCDM |
| `tum_afm` | Base Observation LOINC 21889-1, mm (optional) | 0 skipped (probably unknown) | Outside ECCDM |
| `swk` | ProcedureSurgeryEuCcm, SNOMED 396487001 Sentinel lymph node biopsy | 1 only; 8 = not registered in region | Mapped |
| `swk_uitslag` | (not mapped) | Result has no ECCDM element; candidate Observation | Outside ECCDM |
| `mari` | ProcedureSurgeryEuCcm, text only | No SNOMED concept for MARI | Partial |
| `mari_uitslag` | (not mapped) | As swk\_uitslag | Outside ECCDM |
| `okd` | ProcedureSurgeryEuCcm, SNOMED 234262008 Excision of axillary lymph node | 1 only | Mapped |
| `org_chir` | ProcedureSurgeryEuCcm (primary); also pTNM surgery evidence reference | 1 creates the Procedure; date and intent missing | Partial |
| `uitgebr_chir_code` | Surgery Procedure.code (SNOMED + NKR coding) | 13x to 64368001 partial excision, 14x to 1231734007 excision of breast: INFERRED; 190000, 315000 NKR code only | Partial |
| `dir_reconstr` | ProcedureSurgeryEuCcm, SNOMED 33496007 Reconstruction of breast | 1 only | Mapped |
| `chemo` | ProcedureSystemicTreatmentEuCcm, SNOMED 367336001 | 1 pre-op, 2 post-op, 3 two Procedures, 4 no setting; no dates | Partial |
| `target` | ProcedureSystemicTreatmentEuCcm, NKR local code + text | Targeted therapy missing from SystemicTreatmentTypeVS | Partial |
| `horm` | ProcedureSystemicTreatmentEuCcm, SNOMED 169413002 | As chemo | Partial |
| `rt` | ProcedureRadiotherapyEuCcm, SNOMED 1287742003 | As chemo; bodySite = primary site | Partial |
| `meta_rt` | ProcedureRadiotherapyEuCcm, intent palliative | Metastatic site unknown (bodySite 1..\* gets data-absent-reason) | Partial |
| `meta_chir` | ProcedureSurgeryEuCcm | Metastatic site and intent unknown | Partial |

## Terminology

NKR stores mostly ICD-O-3 and its own short codes; the ECCDM expects ICD-O-3 for site and histology and SNOMED CT for most other value sets. SNOMED CT codes below were checked against the international edition of 2026-12-01; LOINC codes follow mCODE usage and were not checked against loinc.org from here.

| Topic | NKR form | FHIR form | Notes |
| --- | --- | --- | --- |
| Topography | `C504` | ICD-O-3 `C50.4`, system `http://terminology.hl7.org/CodeSystem/icd-o-3` | Dot inserted with FHIRPath `substring` |
| Morphology and behaviour | `morf` 8500, `gedrag` 3 | ICD-O-3 `8500/3` | Same system URI as topography, as in the IG examples |
| Condition code | `gedrag` | SNOMED 254837009 Malignant neoplasm of breast, 189336000 Carcinoma in situ of breast | ECCDM leaves Condition.code open; chosen so the Condition is meaningful on its own |
| Grade | `diffgrad` 1-3 | SNOMED 1287024003 / 1287025002 / 1287026001 Nottingham combined grade 1/2/3 | Grading system SNOMED 895467003; the IG example uses generic 277457005 with text "G3" |
| TNM categories | `1C`, `IS`, `1M`, `4D`, `0IS`, `1AS` | UICC notation `T1c`, `Tis`, `T1mi`, `T4d`, `N0(i+)(sn)`, `N1a(sn)` | Placeholder code system `https://iknl.nl/fhir/CodeSystem/tnm-uicc`: UICC TNM has no official FHIR URI, and the SNOMED TNM concepts are AJCC-specific |
| TNM edition | from `incjr` | Observation.method: UICC TNM 7 for 2010-2016, TNM 8 from 2017 | Edition switch date is an assumption to confirm |
| Stage group | `1A`, `3C`, `M` | `IA`, `IIIC`; `M`, `X`, `NVT` produce no value | `M` means TNM not recorded |
| Stage codes | none | LOINC 21908-9 / 21902-2 stage group, 21905-5 / 21906-3 / 21907-1 clinical T/N/M, 21899-0 / 21900-6 / 21901-4 pathological T/N/M | The IG example uses deprecated PhenX LOINC codes (67204-8 etc.) |
| Laterality | `later` 1/2/4 | SNOMED 7771000 Left, 24028007 Right, 51440002 Right and left | 3 (medial), 9, X have no breast meaning and are dropped |
| Vital status | `vit_stat` 0/1 | SNOMED 438949009 Alive, 419099009 Dead | Matches DeadOrAliveVS |
| Treatment setting | 1 / 2 / 3 / 4 | 262068006 Preoperative, 262061000 Postoperative, both, none | Code 4 ("yes, without surgery") is not "Alone"; setting left empty |
| Systemic type | chemo / horm / target | 367336001 Chemotherapy, 169413002 Hormone therapy, local code for targeted | No suitable SNOMED concept found for targeted therapy as a class |
| Surgery | `131C50`, `141C50` | 64368001 Excision of part of breast, 1231734007 Excision of breast | Inferred from the code prefix and the reconstruction rate (higher with 141C50 than with 131C50); confirm with the NKR verrichtingen list |
| Axillary procedures | `swk`, `okd`, `mari` | 396487001 Sentinel lymph node biopsy, 234262008 Excision of axillary lymph node, MARI as text |  |
| Receptors | ER/PR 0/1, HER2 0-3 | SNOMED 260385009 Negative, 10828004 Positive, 42425007 Equivocal | HER2 0 and 1+ both Negative; IHC score is lost unless kept as a second coding |

## Gaps and issues in the ECCDM profiles

These came up while mapping and are worth raising on the branch, independent of NKR.

**Bugs**

- The stage invariant `evidence-reference-matches-clinical-or-pathological` checks extension URLs under `http://hl7.org/fhir/StructureDefinition/`, but the extensions are published under `http://hl7.eu/fhir/cancer-common/StructureDefinition/`. The rule can never fire.
- Typos that leak into every instance and map: profile `ObservationHitsologyBehaviourEuCcm` and extension `CinicalOrPathological`.
- The stage profile requires `focus` but not `subject`; every other ECCDM Observation has a subject.

**Missing elements a registry needs**

- **Basis of diagnosis.** Not in the ECCDM; ENCR treats it as a core registry item. Mapped to Condition.evidence.
- **Combined (best) stage.** `type` is only Clinical or Pathological, so NKR `stadium` has nowhere to go.
- **Biomarkers.** ER, PR and HER2 have no profile; for breast they decide treatment. Mapped to base Observations for now.
- **Nodal counts, tumour size, sentinel and MARI results, multifocality, DCIS component.** No home.
- **Targeted therapy** is named in the SystemicTreatment description but missing from SystemicTreatmentTypeVS.

**Cardinalities that registry data cannot meet**

The profiles assume a clinical source with exact dates. A registry extract (this one or a real NKR one) cannot fully supply the values below. In our tests, only the missing treatment intent failed validation.

| Element | Profile | What NKR has |
| --- | --- | --- |
| performedDateTime 1..1 | ProcedureSurgeryEuCcm | No treatment dates (real NKR has some) |
| performedPeriod.start 1..1 | Systemic treatment, radiotherapy | No dates; only before/after surgery |
| SurgeryIntent / CancerTreatmentIntent 1..1 (required binding) | All Procedures | Not recorded |
| EvidenceOfDisease when alive | ObservationFollowUpEuCcm invariant | Not recorded |
| DeathInfo.cause 1..1 | ObservationFollowUpEuCcm | Not recorded (CBS cause of death is a separate linkage) |
| bodySite 1..\* | Surgery and RT of metastases | Site not in synthetic file |
| Patient.birthDate 1..1 | PatientEuCcm | Age only, birth year ±1 |

The map fills these with the `data-absent-reason` extension (`unknown`). The birth date is the exception: it gets the estimated year. Validator 7.0.10 accepts all of this except for treatment intent, where the required binding demands a code. The fix belongs in the IG: add an “unknown” code to both intent value sets, or relax intent to 0..1.

## Open design choices

Each choice below has a default already built into the draft map; changing it is a local edit.

| Choice | Built-in default | Alternative |
| --- | --- | --- |
| Missing dates | Impute 1 July of `incjr` as diagnosis date; vital status date = that + `vit_stat_int` days; treatment dates absent with data-absent-reason | Year-only dates everywhere (loses the follow-up interval), or put real `incdat` in for non-synthetic extracts (the map already prefers it) |
| Treatment intent | Unknown for cM1 and for surgery of a metastasis: decided on 24 December 2026, to be raised with the ECCDM group. Curative for all other patients: still open | Always unknown; or derive from stage group |
| Sex | NKR `gesl` used as both administrative gender and "sex assigned at birth" | Only `gender`, no recordedSexOrGender, if IKNL confirms gesl comes from the BRP |
| Laterality | EU core BodyStructure + core `bodySite` extension | SNOMED left/right breast as a second bodySite |
| Treatment code 3 (pre- and post-op) | Two Procedures, one per setting | One Procedure with setting absent |
| Treatment code 4 (no surgery) | Setting absent | Map to "Alone" (229803000), which is not quite the same thing |
| TNM value system | Placeholder `tnm-uicc` code system, UICC notation | SNOMED TNM concepts (AJCC-flavoured); or text only |
| Items outside the ECCDM | Base Observations in the same Bundle (group `OutsideEccdm`) | Drop them, or profile them later with mCODE-like EU profiles |
| Pre-processing vs FML | Normalisation in Python, all FHIR logic in FML | Do the "2.0" to "2" cleanup in FML too (harder to read) |
| Identifier systems | `https://iknl.nl/fhir/NamingSystem/nkr-patient-key` and `nkr-episode-key` | Whatever IKNL already uses in its OMOP or FHIR work |

Facts to confirm with the NKR codebook (not in the public catalogue): the meaning of `tumsoort` 501300 / 502200 / 503200 (data suggests invasive, DCIS and another in-situ type), `uitgebr_chir_code` 132C50, 142C50, 190000, 315000, `her2_stat` code 4, and codes 98 / 99 in `ond_lymf` and `pos_lymf`.

## Files and how to run them

The map is in `input/maps/`, the FSH files are in `input/fsh/` and `preprocess.py` is at the top level. The sample rows are in `data-input/sample-rows/`, which is not in git.

| File | What it is |
| --- | --- |
| `NkrBreastSyntheticRow.fsh` | Source logical model, 47 elements, with code meanings in the short descriptions |
| `NkrConceptMaps.fsh` | 13 ConceptMaps as FSH instances |
| `NkrBreastToEccdm.map` | The StructureMap in FML (about 580 lines, 33 groups) |
| `preprocess.py` | xlsx to one JSON instance per row |
| `sample-rows/` | The first 4 rows already converted (not in git) |

To run it, follow `README.md` in the same folder: compile the FSH with SUSHI, then transform and validate each row with the HL7 validator. Compiling does not need the cancer-common package; validating does.

A good row to check is one with a lumpectomy, a sentinel node procedure and post-operative radiotherapy, and with receptors, tumour size and node counts filled in. Expect 1 Patient, 1 BodyStructure, 1 Condition, 3 Observations for diagnosis and stage plus 1 follow-up, 3 Procedures (surgery, sentinel node, RT post-op) and 6 optional Observations.

`preprocess.py` writes the full model URL as the JSON `resourceType`, and the validator accepts that.

## Sources

- [NKR data catalogue, breast (code lists)](https://as-nkr-catalogus-2023-prod.azurewebsites.net/Borst_EN.html)
- [NKR data catalogue, stomach-oesophagus (shared code lists: vital status, basis of diagnosis, grade)](https://as-nkr-catalogus-2023-prod.azurewebsites.net/MaagSlokdarm_EN.html)
- [IKNL synthetic dataset page](https://iknl.nl/nkr/cijfers-op-maat/synthetische-dataset)
- [hl7-eu/cancer-common, branch fhir-profiles-initial](https://github.com/hl7-eu/cancer-common/tree/fhir-profiles-initial), commit 88c1708 (2026-11-20)
- [HL7 Europe Base and Core, laterality value set](https://build.fhir.org/ig/hl7-eu/base/en/ValueSet-siteLaterality-eu.html); mapped against package hl7.fhir.eu.base 2.0.0
