// Generated ConceptMaps for the NKR -> ECCDM StructureMap. FSH, buildable with SUSHI.
// TNM targets are the UICC codes of SNOMED CT (International Edition, subtypes of 1352503003). They differ for clinical and
// pathological categories, hence a map for each. Values without an exact code are marked #wider or #unmatched.

Instance: nkr-gesl-to-administrative-gender
InstanceOf: ConceptMap
Usage: #definition
Title: "NKR sex to administrative gender"
* url = "https://iknl.nl/fhir/ConceptMap/nkr-gesl-to-administrative-gender"
* name = "NkrGeslToAdministrativeGender"
* status = #draft
* group[+].source = "https://iknl.nl/fhir/CodeSystem/nkr-gesl"
* group[=].target = "http://hl7.org/fhir/administrative-gender"
* group[=].element[+].code = #1
* group[=].element[=].target[+].code = #male
* group[=].element[=].target[=].display = "Male"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #2
* group[=].element[=].target[+].code = #female
* group[=].element[=].target[=].display = "Female"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #3
* group[=].element[=].target[+].code = #other
* group[=].element[=].target[=].display = "Other"
* group[=].element[=].target[=].equivalence = #wider

Instance: nkr-vitstat-to-snomed
InstanceOf: ConceptMap
Usage: #definition
Title: "NKR vital status to ECCDM DeadOrAliveVS"
* url = "https://iknl.nl/fhir/ConceptMap/nkr-vitstat-to-snomed"
* name = "NkrVitstatToSnomed"
* status = #draft
* group[+].source = "https://iknl.nl/fhir/CodeSystem/nkr-vit_stat"
* group[=].target = "http://snomed.info/sct"
* group[=].element[+].code = #0
* group[=].element[=].target[+].code = #438949009
* group[=].element[=].target[=].display = "Alive (finding)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1
* group[=].element[=].target[+].code = #419099009
* group[=].element[=].target[=].display = "Dead (finding)"
* group[=].element[=].target[=].equivalence = #equivalent

Instance: nkr-later-to-snomed
InstanceOf: ConceptMap
Usage: #definition
Title: "NKR laterality to SNOMED CT side"
* url = "https://iknl.nl/fhir/ConceptMap/nkr-later-to-snomed"
* name = "NkrLaterToSnomed"
* status = #draft
* group[+].source = "https://iknl.nl/fhir/CodeSystem/nkr-later"
* group[=].target = "http://snomed.info/sct"
* group[=].element[+].code = #1
* group[=].element[=].target[+].code = #7771000
* group[=].element[=].target[=].display = "Left"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #2
* group[=].element[=].target[+].code = #24028007
* group[=].element[=].target[=].display = "Right"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #4
* group[=].element[=].target[+].code = #51440002
* group[=].element[=].target[=].display = "Right and left"
* group[=].element[=].target[=].equivalence = #equivalent

Instance: nkr-later-to-snomed-breast
InstanceOf: ConceptMap
Usage: #definition
Title: "NKR laterality to SNOMED CT breast structure"
* url = "https://iknl.nl/fhir/ConceptMap/nkr-later-to-snomed-breast"
* name = "NkrLaterToSnomedBreast"
* status = #draft
* group[+].source = "https://iknl.nl/fhir/CodeSystem/nkr-later"
* group[=].target = "http://snomed.info/sct"
* group[=].element[+].code = #1
* group[=].element[=].target[+].code = #80248007
* group[=].element[=].target[=].display = "Left breast structure"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #2
* group[=].element[=].target[+].code = #73056007
* group[=].element[=].target[=].display = "Right breast structure"
* group[=].element[=].target[=].equivalence = #equivalent

Instance: nkr-gedrag-to-snomed-condition
InstanceOf: ConceptMap
Usage: #definition
Title: "ICD-O-3 behaviour (breast) to SNOMED CT disorder"
* url = "https://iknl.nl/fhir/ConceptMap/nkr-gedrag-to-snomed-condition"
* name = "NkrGedragToSnomedCondition"
* status = #draft
* group[+].source = "https://iknl.nl/fhir/CodeSystem/nkr-gedrag"
* group[=].target = "http://snomed.info/sct"
* group[=].element[+].code = #3
* group[=].element[=].target[+].code = #254837009
* group[=].element[=].target[=].display = "Malignant neoplasm of breast"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #2
* group[=].element[=].target[+].code = #189336000
* group[=].element[=].target[=].display = "Carcinoma in situ of breast"
* group[=].element[=].target[=].equivalence = #equivalent

Instance: nkr-diffgrad-to-snomed
InstanceOf: ConceptMap
Usage: #definition
Title: "NKR grade to Nottingham combined histologic grade"
* url = "https://iknl.nl/fhir/ConceptMap/nkr-diffgrad-to-snomed"
* name = "NkrDiffgradToSnomed"
* status = #draft
* group[+].source = "https://iknl.nl/fhir/CodeSystem/nkr-diffgrad"
* group[=].target = "http://snomed.info/sct"
* group[=].element[+].code = #1
* group[=].element[=].target[+].code = #1287024003
* group[=].element[=].target[=].display = "Nottingham combined histologic grade 1"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #2
* group[=].element[=].target[+].code = #1287025002
* group[=].element[=].target[=].display = "Nottingham combined histologic grade 2"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #3
* group[=].element[=].target[+].code = #1287026001
* group[=].element[=].target[=].display = "Nottingham combined histologic grade 3"
* group[=].element[=].target[=].equivalence = #equivalent

Instance: nkr-receptor-to-snomed
InstanceOf: ConceptMap
Usage: #definition
Title: "NKR ER/PR status to SNOMED CT result"
* url = "https://iknl.nl/fhir/ConceptMap/nkr-receptor-to-snomed"
* name = "NkrReceptorToSnomed"
* status = #draft
* group[+].source = "https://iknl.nl/fhir/CodeSystem/nkr-receptor"
* group[=].target = "http://snomed.info/sct"
* group[=].element[+].code = #0
* group[=].element[=].target[+].code = #260385009
* group[=].element[=].target[=].display = "Negative"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1
* group[=].element[=].target[+].code = #10828004
* group[=].element[=].target[=].display = "Positive"
* group[=].element[=].target[=].equivalence = #equivalent

Instance: nkr-her2-to-snomed
InstanceOf: ConceptMap
Usage: #definition
Title: "NKR HER2 status to SNOMED CT interpretation"
* url = "https://iknl.nl/fhir/ConceptMap/nkr-her2-to-snomed"
* name = "NkrHer2ToSnomed"
* status = #draft
* group[+].source = "https://iknl.nl/fhir/CodeSystem/nkr-her2_stat"
* group[=].target = "http://snomed.info/sct"
* group[=].element[+].code = #0
* group[=].element[=].target[+].code = #260385009
* group[=].element[=].target[=].display = "Negative"
* group[=].element[=].target[=].equivalence = #wider
* group[=].element[+].code = #1
* group[=].element[=].target[+].code = #260385009
* group[=].element[=].target[=].display = "Negative"
* group[=].element[=].target[=].equivalence = #wider
* group[=].element[+].code = #2
* group[=].element[=].target[+].code = #42425007
* group[=].element[=].target[=].display = "Equivocal"
* group[=].element[=].target[=].equivalence = #wider
* group[=].element[+].code = #3
* group[=].element[=].target[+].code = #10828004
* group[=].element[=].target[=].display = "Positive"
* group[=].element[=].target[=].equivalence = #wider

Instance: nkr-surgery-to-snomed
InstanceOf: ConceptMap
Usage: #definition
Title: "NKR detailed surgery code to SNOMED CT (INFERRED, confirm with IKNL)"
* url = "https://iknl.nl/fhir/ConceptMap/nkr-surgery-to-snomed"
* name = "NkrSurgeryToSnomed"
* status = #draft
* group[+].source = "https://iknl.nl/fhir/CodeSystem/nkr-uitgebr_chir_code"
* group[=].target = "http://snomed.info/sct"
* group[=].element[+].code = #131C50
* group[=].element[=].target[+].code = #64368001
* group[=].element[=].target[=].display = "Excision of part of breast"
* group[=].element[=].target[=].equivalence = #wider
* group[=].element[+].code = #132C50
* group[=].element[=].target[+].code = #64368001
* group[=].element[=].target[=].display = "Excision of part of breast"
* group[=].element[=].target[=].equivalence = #wider
* group[=].element[+].code = #141C50
* group[=].element[=].target[+].code = #1231734007
* group[=].element[=].target[=].display = "Excision of breast"
* group[=].element[=].target[=].equivalence = #wider
* group[=].element[+].code = #142C50
* group[=].element[=].target[+].code = #1231734007
* group[=].element[=].target[=].display = "Excision of breast"
* group[=].element[=].target[=].equivalence = #wider

Instance: nkr-ct-to-snomed
InstanceOf: ConceptMap
Usage: #definition
Title: "NKR cT (clinical T category) to SNOMED CT UICC code"
* url = "https://iknl.nl/fhir/ConceptMap/nkr-ct-to-snomed"
* name = "NkrCtToSnomed"
* status = #draft
* group[+].source = "https://iknl.nl/fhir/CodeSystem/nkr-tnm-t"
* group[=].target = "http://snomed.info/sct"
* group[=].element[+].code = #0
* group[=].element[=].target[+].code = #1352986003
* group[=].element[=].target[=].display = "cT0 (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #IS
* group[=].element[=].target[+].code = #1352984000
* group[=].element[=].target[=].display = "cTis (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1
* group[=].element[=].target[+].code = #1352996007
* group[=].element[=].target[=].display = "cT1 (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1M
* group[=].element[=].target[+].code = #1352979006
* group[=].element[=].target[=].display = "cT1mi (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1A
* group[=].element[=].target[+].code = #1352983006
* group[=].element[=].target[=].display = "cT1a (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1B
* group[=].element[=].target[+].code = #1352968001
* group[=].element[=].target[=].display = "cT1b (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1C
* group[=].element[=].target[+].code = #1352973007
* group[=].element[=].target[=].display = "cT1c (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #2
* group[=].element[=].target[+].code = #1352993004
* group[=].element[=].target[=].display = "cT2 (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #3
* group[=].element[=].target[+].code = #1352966002
* group[=].element[=].target[=].display = "cT3 (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #4A
* group[=].element[=].target[+].code = #1352982001
* group[=].element[=].target[=].display = "cT4a (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #4B
* group[=].element[=].target[+].code = #1352960008
* group[=].element[=].target[=].display = "cT4b (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #4C
* group[=].element[=].target[+].code = #1352980009
* group[=].element[=].target[=].display = "cT4c (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #4D
* group[=].element[=].target[+].code = #1352963005
* group[=].element[=].target[=].display = "cT4d (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #X
* group[=].element[=].target[+].code = #1352975000
* group[=].element[=].target[=].display = "cTX (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent

Instance: nkr-pt-to-snomed
InstanceOf: ConceptMap
Usage: #definition
Title: "NKR pT (pathological T category) to SNOMED CT UICC code"
* url = "https://iknl.nl/fhir/ConceptMap/nkr-pt-to-snomed"
* name = "NkrPtToSnomed"
* status = #draft
* group[+].source = "https://iknl.nl/fhir/CodeSystem/nkr-tnm-t"
* group[=].target = "http://snomed.info/sct"
* group[=].element[+].code = #0
* group[=].element[=].target[+].code = #1352552004
* group[=].element[=].target[=].display = "pT0 (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #IS
* group[=].element[=].target[+].code = #1352558000
* group[=].element[=].target[=].display = "pTis (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1
* group[=].element[=].target[+].code = #1352559008
* group[=].element[=].target[=].display = "pT1 (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1M
* group[=].element[=].target[+].code = #1352562006
* group[=].element[=].target[=].display = "pT1mi (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1A
* group[=].element[=].target[+].code = #1352560003
* group[=].element[=].target[=].display = "pT1a (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1B
* group[=].element[=].target[+].code = #1352543008
* group[=].element[=].target[=].display = "pT1b (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1C
* group[=].element[=].target[+].code = #1352537006
* group[=].element[=].target[=].display = "pT1c (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #2
* group[=].element[=].target[+].code = #1352545001
* group[=].element[=].target[=].display = "pT2 (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #3
* group[=].element[=].target[+].code = #1352533005
* group[=].element[=].target[=].display = "pT3 (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #4A
* group[=].element[=].target[+].code = #1352538001
* group[=].element[=].target[=].display = "pT4a (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #4B
* group[=].element[=].target[+].code = #1352561004
* group[=].element[=].target[=].display = "pT4b (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #4C
* group[=].element[=].target[+].code = #1352540006
* group[=].element[=].target[=].display = "pT4c (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #4D
* group[=].element[=].target[+].code = #1352557005
* group[=].element[=].target[=].display = "pT4d (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #X
* group[=].element[=].target[+].code = #1352532000
* group[=].element[=].target[=].display = "pTX (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent

Instance: nkr-cn-to-snomed
InstanceOf: ConceptMap
Usage: #definition
Title: "NKR cN (clinical N category) to SNOMED CT UICC code"
* url = "https://iknl.nl/fhir/ConceptMap/nkr-cn-to-snomed"
* name = "NkrCnToSnomed"
* status = #draft
* group[+].source = "https://iknl.nl/fhir/CodeSystem/nkr-tnm-n"
* group[=].target = "http://snomed.info/sct"
* group[=].element[+].code = #0
* group[=].element[=].target[+].code = #1353041009
* group[=].element[=].target[=].display = "cN0 (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #0I
* group[=].element[=].target[+].code = #1353042002
* group[=].element[=].target[=].display = "cN0(i+) (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #0S
* group[=].element[=].target[+].code = #1356757005
* group[=].element[=].target[=].display = "cN0(sn) (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #0IS
* group[=].element[=].target[+].code = #1353042002
* group[=].element[=].target[=].display = "cN0(i+) (UICC)"
* group[=].element[=].target[=].equivalence = #wider
* group[=].element[=].target[=].comment = "SNOMED CT has no code for cN0(i+)(sn); the map keeps the full notation in CodeableConcept.text"
* group[=].element[+].code = #1
* group[=].element[=].target[+].code = #1353043007
* group[=].element[=].target[=].display = "cN1 (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1M
* group[=].element[=].target[+].code = #1353045000
* group[=].element[=].target[=].display = "cN1mi (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1MS
* group[=].element[=].target[+].code = #1353045000
* group[=].element[=].target[=].display = "cN1mi (UICC)"
* group[=].element[=].target[=].equivalence = #wider
* group[=].element[=].target[=].comment = "SNOMED CT has no code for cN1mi(sn); the map keeps the full notation in CodeableConcept.text"
* group[=].element[+].code = #1A
* group[=].element[=].target[+].code = #1353046004
* group[=].element[=].target[=].display = "cN1a (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1AS
* group[=].element[=].target[+].code = #1356759008
* group[=].element[=].target[=].display = "cN1a(sn) (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1B
* group[=].element[=].target[+].code = #1353048003
* group[=].element[=].target[=].display = "cN1b (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1BS
* group[=].element[=].target[+].code = #1353048003
* group[=].element[=].target[=].display = "cN1b (UICC)"
* group[=].element[=].target[=].equivalence = #wider
* group[=].element[=].target[=].comment = "SNOMED CT has no code for cN1b(sn); the map keeps the full notation in CodeableConcept.text"
* group[=].element[+].code = #1C
* group[=].element[=].target[+].code = #1353044001
* group[=].element[=].target[=].display = "cN1c (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1CS
* group[=].element[=].target[+].code = #1353044001
* group[=].element[=].target[=].display = "cN1c (UICC)"
* group[=].element[=].target[=].equivalence = #wider
* group[=].element[=].target[=].comment = "SNOMED CT has no code for cN1c(sn); the map keeps the full notation in CodeableConcept.text"
* group[=].element[+].code = #2
* group[=].element[=].target[+].code = #1353047008
* group[=].element[=].target[=].display = "cN2 (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #2A
* group[=].element[=].target[+].code = #1353050006
* group[=].element[=].target[=].display = "cN2a (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #2AS
* group[=].element[=].target[+].code = #1353050006
* group[=].element[=].target[=].display = "cN2a (UICC)"
* group[=].element[=].target[=].equivalence = #wider
* group[=].element[=].target[=].comment = "SNOMED CT has no code for cN2a(sn); the map keeps the full notation in CodeableConcept.text"
* group[=].element[+].code = #2B
* group[=].element[=].target[+].code = #1353055001
* group[=].element[=].target[=].display = "cN2b (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #3
* group[=].element[=].target[+].code = #1353053008
* group[=].element[=].target[=].display = "cN3 (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #3A
* group[=].element[=].target[+].code = #1353057009
* group[=].element[=].target[=].display = "cN3a (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #3B
* group[=].element[=].target[+].code = #1353054002
* group[=].element[=].target[=].display = "cN3b (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #3C
* group[=].element[=].target[+].code = #1353051005
* group[=].element[=].target[=].display = "cN3c (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #X
* group[=].element[=].target[+].code = #1353039008
* group[=].element[=].target[=].display = "cNX (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent

Instance: nkr-pn-to-snomed
InstanceOf: ConceptMap
Usage: #definition
Title: "NKR pN (pathological N category) to SNOMED CT UICC code"
* url = "https://iknl.nl/fhir/ConceptMap/nkr-pn-to-snomed"
* name = "NkrPnToSnomed"
* status = #draft
* group[+].source = "https://iknl.nl/fhir/CodeSystem/nkr-tnm-n"
* group[=].target = "http://snomed.info/sct"
* group[=].element[+].code = #0
* group[=].element[=].target[+].code = #1352621009
* group[=].element[=].target[=].display = "pN0 (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #0I
* group[=].element[=].target[+].code = #1352624001
* group[=].element[=].target[=].display = "pN0(i+) (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #0S
* group[=].element[=].target[+].code = #1352621009
* group[=].element[=].target[=].display = "pN0 (UICC)"
* group[=].element[=].target[=].equivalence = #wider
* group[=].element[=].target[=].comment = "SNOMED CT has no code for pN0(sn); the map keeps the full notation in CodeableConcept.text"
* group[=].element[+].code = #0IS
* group[=].element[=].target[+].code = #1352624001
* group[=].element[=].target[=].display = "pN0(i+) (UICC)"
* group[=].element[=].target[=].equivalence = #wider
* group[=].element[=].target[=].comment = "SNOMED CT has no code for pN0(i+)(sn); the map keeps the full notation in CodeableConcept.text"
* group[=].element[+].code = #1
* group[=].element[=].target[+].code = #1352614009
* group[=].element[=].target[=].display = "pN1 (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1M
* group[=].element[=].target[+].code = #1352620005
* group[=].element[=].target[=].display = "pN1mi (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1MS
* group[=].element[=].target[+].code = #1356762006
* group[=].element[=].target[=].display = "pN1mi(sn) (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1A
* group[=].element[=].target[+].code = #1352619004
* group[=].element[=].target[=].display = "pN1a (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1AS
* group[=].element[=].target[+].code = #1352615005
* group[=].element[=].target[=].display = "pN1a(sn) (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1B
* group[=].element[=].target[+].code = #1352616006
* group[=].element[=].target[=].display = "pN1b (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1BS
* group[=].element[=].target[+].code = #1356764007
* group[=].element[=].target[=].display = "pN1b(sn) (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1C
* group[=].element[=].target[+].code = #1352617002
* group[=].element[=].target[=].display = "pN1c (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1CS
* group[=].element[=].target[+].code = #1356766009
* group[=].element[=].target[=].display = "pN1c(sn) (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #2
* group[=].element[=].target[+].code = #1352610000
* group[=].element[=].target[=].display = "pN2 (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #2A
* group[=].element[=].target[+].code = #1352608002
* group[=].element[=].target[=].display = "pN2a (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #2AS
* group[=].element[=].target[+].code = #1356768005
* group[=].element[=].target[=].display = "pN2a(sn) (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #2B
* group[=].element[=].target[+].code = #1352612008
* group[=].element[=].target[=].display = "pN2b (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #3
* group[=].element[=].target[+].code = #1352622002
* group[=].element[=].target[=].display = "pN3 (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #3A
* group[=].element[=].target[+].code = #1352618007
* group[=].element[=].target[=].display = "pN3a (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #3B
* group[=].element[=].target[+].code = #1352623007
* group[=].element[=].target[=].display = "pN3b (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #3C
* group[=].element[=].target[+].code = #1352606003
* group[=].element[=].target[=].display = "pN3c (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #X
* group[=].element[=].target[+].code = #1352605004
* group[=].element[=].target[=].display = "pNX (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent

Instance: nkr-cm-to-snomed
InstanceOf: ConceptMap
Usage: #definition
Title: "NKR cM (clinical M category) to SNOMED CT UICC code"
* url = "https://iknl.nl/fhir/ConceptMap/nkr-cm-to-snomed"
* name = "NkrCmToSnomed"
* status = #draft
* group[+].source = "https://iknl.nl/fhir/CodeSystem/nkr-tnm-m"
* group[=].target = "http://snomed.info/sct"
* group[=].element[+].code = #0
* group[=].element[=].target[+].code = #1352512001
* group[=].element[=].target[=].display = "cM0 (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1
* group[=].element[=].target[+].code = #1352513006
* group[=].element[=].target[=].display = "cM1 (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #X
* group[=].element[=].target[+].equivalence = #unmatched
* group[=].element[=].target[=].comment = "SNOMED CT has no UICC code for cMX; the map sends text only"

Instance: nkr-pm-to-snomed
InstanceOf: ConceptMap
Usage: #definition
Title: "NKR pM (pathological M category) to SNOMED CT UICC code"
* url = "https://iknl.nl/fhir/ConceptMap/nkr-pm-to-snomed"
* name = "NkrPmToSnomed"
* status = #draft
* group[+].source = "https://iknl.nl/fhir/CodeSystem/nkr-tnm-m"
* group[=].target = "http://snomed.info/sct"
* group[=].element[+].code = #0
* group[=].element[=].target[+].equivalence = #unmatched
* group[=].element[=].target[=].comment = "SNOMED CT has no UICC code for pM0; the map sends text only"
* group[=].element[+].code = #1
* group[=].element[=].target[+].code = #1352583000
* group[=].element[=].target[=].display = "pM1 (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #X
* group[=].element[=].target[+].equivalence = #unmatched
* group[=].element[=].target[=].comment = "SNOMED CT has no UICC code for pMX; the map sends text only"

Instance: nkr-tnm-stage-to-snomed
InstanceOf: ConceptMap
Usage: #definition
Title: "NKR TNM stage group to SNOMED CT UICC code"
* url = "https://iknl.nl/fhir/ConceptMap/nkr-tnm-stage-to-snomed"
* name = "NkrTnmStageToSnomed"
* status = #draft
* group[+].source = "https://iknl.nl/fhir/CodeSystem/nkr-tnm-stage"
* group[=].target = "http://snomed.info/sct"
* group[=].element[+].code = #0
* group[=].element[=].target[+].code = #1352916008
* group[=].element[=].target[=].display = "0 (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1
* group[=].element[=].target[+].code = #1352927005
* group[=].element[=].target[=].display = "I (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1A
* group[=].element[=].target[+].code = #1352843004
* group[=].element[=].target[=].display = "IA (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1B
* group[=].element[=].target[+].code = #1352911003
* group[=].element[=].target[=].display = "IB (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #2A
* group[=].element[=].target[+].code = #1352856006
* group[=].element[=].target[=].display = "IIA (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #2B
* group[=].element[=].target[+].code = #1352861008
* group[=].element[=].target[=].display = "IIB (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #3A
* group[=].element[=].target[+].code = #1352915007
* group[=].element[=].target[=].display = "IIIA (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #3B
* group[=].element[=].target[+].code = #1352896008
* group[=].element[=].target[=].display = "IIIB (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #3C
* group[=].element[=].target[+].code = #1352848008
* group[=].element[=].target[=].display = "IIIC (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #4
* group[=].element[=].target[+].code = #1352913000
* group[=].element[=].target[=].display = "IV (UICC)"
* group[=].element[=].target[=].equivalence = #equivalent
