// ============================================================================================
// Source logical model: one row of the NKR synthetic breast cancer dataset
// (NKR_IKNL_breast_syntheticdata, sheet "in", 46 columns, one row per patient/tumour episode)
//
// Code meanings are taken from the NKR data catalogue (Borst / Breast) at
// https://as-nkr-catalogus-2023-prod.azurewebsites.net/Borst_EN.html, except where marked
// "INFERRED" (not documented in the public catalogue; to be confirmed by IKNL).
//
// Pre-processing contract (xlsx -> one JSON instance of this model per row):
//   * "NA"/blank cells are omitted (element absent), never sent as a string.
//   * Numeric-looking text is normalised: "2.0" -> "2", "0.0" -> "0" (codes stay strings).
//   * Counts and sizes become integers; 98/99 special codes in ond_lymf / pos_lymf are kept.
//   * incdat is NOT in the synthetic file. Leave it absent; the map then imputes 1 July of incjr.
//     For a real NKR extract, fill incdat with the true incidence date.
// ============================================================================================

Alias: $nkr = https://iknl.nl/fhir/StructureDefinition

Logical: NkrBreastSyntheticRow
Id: NkrBreastSyntheticRow
Title: "NKR synthetic breast cancer row"
Description: "One row of the IKNL Netherlands Cancer Registry (NKR) synthetic breast cancer dataset."
* ^url = "https://iknl.nl/fhir/StructureDefinition/NkrBreastSyntheticRow"
* ^status = #draft

* key_nkr 1..1 string "Patient key (NKR)"
* key_eid 1..1 string "Episode / tumour key"
* leeft 1..1 integer "Age at incidence (years)"
* gesl 1..1 code "Sex: 1 male, 2 female, 3 intersex"
* incjr 1..1 integer "Incidence year"
* incdat 0..1 date "Incidence date (absent in synthetic data; real NKR only)"
* vit_stat 1..1 code "Vital status: 0 alive, 1 deceased"
* vit_stat_int 1..1 integer "Days between incidence date and vital status date"
* tumsoort 1..1 code "NKR tumour type (501300, 502200, 503200 in this file) INFERRED meaning"
* diag_basis 1..1 code "Basis of diagnosis: 0 DCO,1 clinical,2 clinical exam,3 surgery/autopsy,4 tumour markers,5 cytology,6 histology of metastasis,7 histology primary,8 cytogenetic/molecular,9 unknown"
* topo 1..1 code "ICD-O-3 topography 3 chars (C50)"
* topo_sublok 1..1 code "ICD-O-3 topography 4 chars without dot (C504)"
* later 0..1 code "Laterality: 1 left, 2 right, 3 medial, 4 bilateral, 9 n.a., X unknown"
* morf 1..1 code "ICD-O-3 morphology (4 digits)"
* gedrag 1..1 code "ICD-O-3 behaviour: 2 in situ, 3 malignant"
* diffgrad 0..1 code "Grade: 1,2,3,4, 9 unknown"
* ct 0..1 code "cT (NKR notation, e.g. 1C, IS, 1M, 4D)"
* cn 0..1 code "cN (NKR notation)"
* cm 0..1 code "cM (0, 1, X)"
* pt 0..1 code "pT (NKR notation)"
* pn 0..1 code "pN (NKR notation; suffix S = sentinel only, I = ITC, M = micrometastasis)"
* pm 0..1 code "pM (0, 1, X)"
* stadium 0..1 code "Combined TNM stage group (M = TNM not recorded, NVT = not applicable)"
* cstadium 0..1 code "Clinical stage group"
* pstadium 0..1 code "Pathological stage group"
* ond_lymf 0..1 integer "Regional lymph nodes examined (98/99 special codes, meaning to confirm)"
* pos_lymf 0..1 integer "Regional lymph nodes positive (98/99 special codes, meaning to confirm)"
* er_stat 0..1 code "ER: 0 neg, 1 pos, 9 unknown"
* pr_stat 0..1 code "PR: 0 neg, 1 pos, 9 unknown"
* her2_stat 0..1 code "HER2: 0 '0 neg', 1 '1+ neg', 2 '2+ equivocal', 3 '3+ pos', 7 not done, 9 unknown; 4 = undocumented"
* dcis_comp 0..1 code "DCIS component: 0 no, 1 yes"
* multifoc 0..1 code "Multifocality: 0 no, 1 yes, 9 unknown"
* tum_afm 0..1 integer "Pathological tumour size (mm)"
* swk 0..1 code "Sentinel node procedure: 0 no, 1 yes, 8 not registered in region"
* swk_uitslag 0..1 code "Sentinel result: 1 neg, 2 ITC, 3 micromet, 4 pos, 5 not found, 9 unknown"
* mari 0..1 code "MARI procedure: 0 no, 1 yes"
* mari_uitslag 0..1 code "MARI result: 1 neg, 2 ITC, 3 micromet, 4 pos, 5 not removed, 9 unknown"
* okd 0..1 code "Axillary lymph node dissection: 0 no, 1 yes"
* org_chir 0..1 code "Surgery of primary tumour: 0 no, 1 yes"
* uitgebr_chir_code 0..1 code "Detailed surgery code (131C50, 132C50, 141C50, 142C50, 190000, 315000) INFERRED meaning"
* dir_reconstr 0..1 code "Immediate reconstruction: 0 no, 1 yes"
* chemo 0..1 code "Chemotherapy: 0 no, 1 pre-op only, 2 post-op only, 3 pre- and post-op, 4 yes without surgery"
* target 0..1 code "Targeted therapy incl. immunotherapy: same codes as chemo"
* horm 0..1 code "Hormonal therapy: same codes as chemo"
* rt 0..1 code "Radiotherapy to primary: same codes as chemo"
* meta_rt 0..1 code "Radiotherapy to metastases: 0 no, 1 yes"
* meta_chir 0..1 code "Surgery of metastases: 0 no, 1 yes"
