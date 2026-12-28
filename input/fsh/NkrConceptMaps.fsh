// Generated ConceptMaps for the NKR -> ECCDM StructureMap. FSH, buildable with SUSHI.
// Target system https://iknl.nl/fhir/CodeSystem/tnm-uicc is a PLACEHOLDER: UICC TNM has no official FHIR code system URI.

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

Instance: nkr-tnm-t-to-uicc
InstanceOf: ConceptMap
Usage: #definition
Title: "NKR TNM T category notation to UICC notation"
* url = "https://iknl.nl/fhir/ConceptMap/nkr-tnm-t-to-uicc"
* name = "NkrTnmTToUicc"
* status = #draft
* group[+].source = "https://iknl.nl/fhir/CodeSystem/nkr-tnm-t"
* group[=].target = "https://iknl.nl/fhir/CodeSystem/tnm-uicc"
* group[=].element[+].code = #0
* group[=].element[=].target[+].code = #T0
* group[=].element[=].target[=].display = "T0"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #IS
* group[=].element[=].target[+].code = #Tis
* group[=].element[=].target[=].display = "Tis"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1
* group[=].element[=].target[+].code = #T1
* group[=].element[=].target[=].display = "T1"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1M
* group[=].element[=].target[+].code = #T1mi
* group[=].element[=].target[=].display = "T1mi"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1A
* group[=].element[=].target[+].code = #T1a
* group[=].element[=].target[=].display = "T1a"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1B
* group[=].element[=].target[+].code = #T1b
* group[=].element[=].target[=].display = "T1b"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1C
* group[=].element[=].target[+].code = #T1c
* group[=].element[=].target[=].display = "T1c"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #2
* group[=].element[=].target[+].code = #T2
* group[=].element[=].target[=].display = "T2"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #3
* group[=].element[=].target[+].code = #T3
* group[=].element[=].target[=].display = "T3"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #4A
* group[=].element[=].target[+].code = #T4a
* group[=].element[=].target[=].display = "T4a"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #4B
* group[=].element[=].target[+].code = #T4b
* group[=].element[=].target[=].display = "T4b"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #4C
* group[=].element[=].target[+].code = #T4c
* group[=].element[=].target[=].display = "T4c"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #4D
* group[=].element[=].target[+].code = #T4d
* group[=].element[=].target[=].display = "T4d"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #X
* group[=].element[=].target[+].code = #TX
* group[=].element[=].target[=].display = "TX"
* group[=].element[=].target[=].equivalence = #equivalent

Instance: nkr-tnm-n-to-uicc
InstanceOf: ConceptMap
Usage: #definition
Title: "NKR TNM N category notation to UICC notation"
* url = "https://iknl.nl/fhir/ConceptMap/nkr-tnm-n-to-uicc"
* name = "NkrTnmNToUicc"
* status = #draft
* group[+].source = "https://iknl.nl/fhir/CodeSystem/nkr-tnm-n"
* group[=].target = "https://iknl.nl/fhir/CodeSystem/tnm-uicc"
* group[=].element[+].code = #0
* group[=].element[=].target[+].code = #N0
* group[=].element[=].target[=].display = "N0"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #0I
* group[=].element[=].target[+].code = #"N0(i+)"
* group[=].element[=].target[=].display = "N0(i+)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #0S
* group[=].element[=].target[+].code = #"N0(sn)"
* group[=].element[=].target[=].display = "N0(sn)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #0IS
* group[=].element[=].target[+].code = #"N0(i+)(sn)"
* group[=].element[=].target[=].display = "N0(i+)(sn)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1
* group[=].element[=].target[+].code = #N1
* group[=].element[=].target[=].display = "N1"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1M
* group[=].element[=].target[+].code = #N1mi
* group[=].element[=].target[=].display = "N1mi"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1MS
* group[=].element[=].target[+].code = #"N1mi(sn)"
* group[=].element[=].target[=].display = "N1mi(sn)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1A
* group[=].element[=].target[+].code = #N1a
* group[=].element[=].target[=].display = "N1a"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1AS
* group[=].element[=].target[+].code = #"N1a(sn)"
* group[=].element[=].target[=].display = "N1a(sn)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1B
* group[=].element[=].target[+].code = #N1b
* group[=].element[=].target[=].display = "N1b"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1BS
* group[=].element[=].target[+].code = #"N1b(sn)"
* group[=].element[=].target[=].display = "N1b(sn)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1C
* group[=].element[=].target[+].code = #N1c
* group[=].element[=].target[=].display = "N1c"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1CS
* group[=].element[=].target[+].code = #"N1c(sn)"
* group[=].element[=].target[=].display = "N1c(sn)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #2
* group[=].element[=].target[+].code = #N2
* group[=].element[=].target[=].display = "N2"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #2A
* group[=].element[=].target[+].code = #N2a
* group[=].element[=].target[=].display = "N2a"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #2AS
* group[=].element[=].target[+].code = #"N2a(sn)"
* group[=].element[=].target[=].display = "N2a(sn)"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #2B
* group[=].element[=].target[+].code = #N2b
* group[=].element[=].target[=].display = "N2b"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #3
* group[=].element[=].target[+].code = #N3
* group[=].element[=].target[=].display = "N3"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #3A
* group[=].element[=].target[+].code = #N3a
* group[=].element[=].target[=].display = "N3a"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #3B
* group[=].element[=].target[+].code = #N3b
* group[=].element[=].target[=].display = "N3b"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #3C
* group[=].element[=].target[+].code = #N3c
* group[=].element[=].target[=].display = "N3c"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #X
* group[=].element[=].target[+].code = #NX
* group[=].element[=].target[=].display = "NX"
* group[=].element[=].target[=].equivalence = #equivalent

Instance: nkr-tnm-m-to-uicc
InstanceOf: ConceptMap
Usage: #definition
Title: "NKR TNM M category notation to UICC notation"
* url = "https://iknl.nl/fhir/ConceptMap/nkr-tnm-m-to-uicc"
* name = "NkrTnmMToUicc"
* status = #draft
* group[+].source = "https://iknl.nl/fhir/CodeSystem/nkr-tnm-m"
* group[=].target = "https://iknl.nl/fhir/CodeSystem/tnm-uicc"
* group[=].element[+].code = #0
* group[=].element[=].target[+].code = #M0
* group[=].element[=].target[=].display = "M0"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1
* group[=].element[=].target[+].code = #M1
* group[=].element[=].target[=].display = "M1"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #X
* group[=].element[=].target[+].code = #MX
* group[=].element[=].target[=].display = "MX"
* group[=].element[=].target[=].equivalence = #equivalent

Instance: nkr-tnm-stage-to-uicc
InstanceOf: ConceptMap
Usage: #definition
Title: "NKR TNM stage group notation to UICC notation"
* url = "https://iknl.nl/fhir/ConceptMap/nkr-tnm-stage-to-uicc"
* name = "NkrTnmStageToUicc"
* status = #draft
* group[+].source = "https://iknl.nl/fhir/CodeSystem/nkr-tnm-stage"
* group[=].target = "https://iknl.nl/fhir/CodeSystem/tnm-uicc"
* group[=].element[+].code = #0
* group[=].element[=].target[+].code = #0
* group[=].element[=].target[=].display = "0"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1
* group[=].element[=].target[+].code = #I
* group[=].element[=].target[=].display = "I"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1A
* group[=].element[=].target[+].code = #IA
* group[=].element[=].target[=].display = "IA"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #1B
* group[=].element[=].target[+].code = #IB
* group[=].element[=].target[=].display = "IB"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #2A
* group[=].element[=].target[+].code = #IIA
* group[=].element[=].target[=].display = "IIA"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #2B
* group[=].element[=].target[+].code = #IIB
* group[=].element[=].target[=].display = "IIB"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #3A
* group[=].element[=].target[+].code = #IIIA
* group[=].element[=].target[=].display = "IIIA"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #3B
* group[=].element[=].target[+].code = #IIIB
* group[=].element[=].target[=].display = "IIIB"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #3C
* group[=].element[=].target[+].code = #IIIC
* group[=].element[=].target[=].display = "IIIC"
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #4
* group[=].element[=].target[+].code = #IV
* group[=].element[=].target[=].display = "IV"
* group[=].element[=].target[=].equivalence = #equivalent
