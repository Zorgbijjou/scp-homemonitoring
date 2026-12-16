Instance: zbj-telemonitoring-ibd-enrollment
InstanceOf: Questionnaire
Usage: #example
* meta.tag = $FHIR-version#4.0.1
* language = #nl-NL
* title = "Vragenlijst voor aanmelding van patienten met IBD voor thuismonitoring"
* url = "https://zorgbijjou.github.io/scp-homemonitoring/Questionnaire-zbj-telemonitoring-ibd-enrollment|0.5"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:6be5d361-c0d9-4fa6-8807-cd7bbde8a012"
* status = #active
* publisher = "Zorg bij jou B.V."
* contact.telecom.system = #url
* contact.telecom.value = "https://zorgbijjou.nl"
* experimental = false
* date = "2026-12-10"
* effectivePeriod.start = "2026-12-10"
* useContext[0].code = $usage-context-type#task
* useContext[=].valueCodeableConcept = $v3-ActCode#OE "order entry task"
* useContext[+].code = $usage-context-type#focus
* useContext[=].valueCodeableConcept = $sct#719858009 "monitoren via telegeneeskunde (regime/therapie)"
* useContext[+].code = $usage-context-type#focus
* useContext[=].valueCodeableConcept = $sct#24526004 "inflammatoire darmziekte (aandoening)"

* item[0].linkId = "2def4508-5a6f-41d8-8de7-f04cbfcb45f5"
* item[=].text = "Zorgpad"
* item[=].code = $sct#64572001 "aandoening"
* item[=].type = #choice
* item[=].readOnly = true
* item[=].answerOption[0].valueCoding = $sct#24526004 "IBD"
* item[=].answerOption[=].initialSelected = true

* item[+].linkId = "3bef495b-f181-45ec-956b-c1553c9af23a"
* item[=].text = "Meetprotocol"
* item[=].code = $sct#243120004 "Protocolvraag (regime/therapie)"
* item[=].type = #choice
* item[=].required = true
* item[=].answerOption[0].valueString = "1.1 Geen medicatie of Mesalazines - Instelfase"
* item[=].answerOption[+].valueString = "1.2 Geen medicatie of Mesalazines - Rustige fase"
* item[=].answerOption[+].valueString = "1.3 Geen medicatie of Mesalazines - Onrustige fase"
* item[=].answerOption[+].valueString = "2.1 Thiopurines - Opstartfase"
* item[=].answerOption[+].valueString = "2.2 Thiopurines - Rustige fase"
* item[=].answerOption[+].valueString = "2.3 Thiopurines - Onrustige fase"
* item[=].answerOption[+].valueString = "3.1 Biologicals - Opstartfase"
* item[=].answerOption[+].valueString = "3.2 Biologicals - Rustige fase"
* item[=].answerOption[+].valueString = "3.3 Biologicals - Onrustige fase"
* item[=].answerOption[+].valueString = "4.1 Thiopurines & Biologicals - Opstartfase"
* item[=].answerOption[+].valueString = "4.2 Thiopurines & Biologicals - Rustige fase"
* item[=].answerOption[+].valueString = "4.3 Thiopurines & Biologicals - Onrustige fase"
* item[=].extension[+].url = "http://hl7.org/fhir/StructureDefinition/entryFormat"
* item[=].extension[=].valueString = "Selecteer protocol"
// Custom rendering because the chosen protocol, shown in a tag beside the input, outruns the field.
* item[=].text.extension[+].url = "http://hl7.org/fhir/StructureDefinition/rendering-xhtml"
* item[=].text.extension[=].valueString = "<style>div:has(> div > div > div > div > #choice-3bef495b-f181-45ec-956b-c1553c9af23a) { &, & > div { white-space: nowrap; } } div:has(> #choice-3bef495b-f181-45ec-956b-c1553c9af23a) > .MuiAutocomplete-tag { overflow: hidden; text-overflow: ellipsis; }</style>Meetprotocol"

// The eight protocols that monitor a treatment already under way.
* item[+].linkId = "866c7454-3151-4d2c-86d0-2f6bfdc09b87"
* item[=].text = "Datum laatste controle"
* item[=].code = $sct#390840006 "afspraakdatum (waarneembare entiteit)"
* item[=].type = #date
* item[=].required = true
* item[=].enableBehavior = #any
* item[=].enableWhen[0].question = "3bef495b-f181-45ec-956b-c1553c9af23a"
* item[=].enableWhen[=].operator = #=
* item[=].enableWhen[=].answerString = "1.2 Geen medicatie of Mesalazines - Rustige fase"
* item[=].enableWhen[+].question = "3bef495b-f181-45ec-956b-c1553c9af23a"
* item[=].enableWhen[=].operator = #=
* item[=].enableWhen[=].answerString = "1.3 Geen medicatie of Mesalazines - Onrustige fase"
* item[=].enableWhen[+].question = "3bef495b-f181-45ec-956b-c1553c9af23a"
* item[=].enableWhen[=].operator = #=
* item[=].enableWhen[=].answerString = "2.2 Thiopurines - Rustige fase"
* item[=].enableWhen[+].question = "3bef495b-f181-45ec-956b-c1553c9af23a"
* item[=].enableWhen[=].operator = #=
* item[=].enableWhen[=].answerString = "2.3 Thiopurines - Onrustige fase"
* item[=].enableWhen[+].question = "3bef495b-f181-45ec-956b-c1553c9af23a"
* item[=].enableWhen[=].operator = #=
* item[=].enableWhen[=].answerString = "3.2 Biologicals - Rustige fase"
* item[=].enableWhen[+].question = "3bef495b-f181-45ec-956b-c1553c9af23a"
* item[=].enableWhen[=].operator = #=
* item[=].enableWhen[=].answerString = "3.3 Biologicals - Onrustige fase"
* item[=].enableWhen[+].question = "3bef495b-f181-45ec-956b-c1553c9af23a"
* item[=].enableWhen[=].operator = #=
* item[=].enableWhen[=].answerString = "4.2 Thiopurines & Biologicals - Rustige fase"
* item[=].enableWhen[+].question = "3bef495b-f181-45ec-956b-c1553c9af23a"
* item[=].enableWhen[=].operator = #=
* item[=].enableWhen[=].answerString = "4.3 Thiopurines & Biologicals - Onrustige fase"

* item[+].linkId = "7f63b520-bc92-4d5f-815e-1d1312416dbf"
* item[=].text = "Verwachte startdatum Biologicals in overleg met de patiënt"
* item[=].code = $sct#416608005 "toedienen van geneesmiddel (verrichting)"
* item[=].type = #date
* item[=].required = true
* item[=].enableWhen.question = "3bef495b-f181-45ec-956b-c1553c9af23a"
* item[=].enableWhen.operator = #=
* item[=].enableWhen.answerString = "3.1 Biologicals - Opstartfase"

// Ticking "al gestart" swaps the field for a read-only one, so the question stays put.
* item[+].linkId = "ae470321-c5ed-4794-8010-0d487545b206"
* item[=].text = "Verwachte startdatum Biologicals in overleg met de patiënt"
* item[=].code = $sct#416608005 "toedienen van geneesmiddel (verrichting)"
* item[=].type = #date
* item[=].required = true
* item[=].enableBehavior = #all
* item[=].enableWhen[0].question = "3bef495b-f181-45ec-956b-c1553c9af23a"
* item[=].enableWhen[=].operator = #=
* item[=].enableWhen[=].answerString = "4.1 Thiopurines & Biologicals - Opstartfase"
* item[=].enableWhen[+].question = "bebefd49-e003-4a13-bdce-a730c57ec078"
* item[=].enableWhen[=].operator = #exists
* item[=].enableWhen[=].answerBoolean = false

* item[+].linkId = "1d742c60-2bf7-436c-a21b-b190b4667dd4"
* item[=].text = "Verwachte startdatum Biologicals in overleg met de patiënt"
// Only the field is switched off; the question it asks is not.
* item[=].text.extension[+].url = "http://hl7.org/fhir/StructureDefinition/rendering-xhtml"
* item[=].text.extension[=].valueString = "<style>[data-test=\"q-item-date-box\"][data-label=\"Verwachte startdatum Biologicals in overleg met de patiënt\"] label { color: rgba(0, 0, 0, 0.87); }</style>Verwachte startdatum Biologicals in overleg met de patiënt"
* item[=].code = $sct#416608005 "toedienen van geneesmiddel (verrichting)"
* item[=].type = #date
* item[=].readOnly = true
* item[=].enableBehavior = #all
* item[=].enableWhen[0].question = "3bef495b-f181-45ec-956b-c1553c9af23a"
* item[=].enableWhen[=].operator = #=
* item[=].enableWhen[=].answerString = "4.1 Thiopurines & Biologicals - Opstartfase"
* item[=].enableWhen[+].question = "bebefd49-e003-4a13-bdce-a730c57ec078"
* item[=].enableWhen[=].operator = #exists
* item[=].enableWhen[=].answerBoolean = true

* item[+].linkId = "bebefd49-e003-4a13-bdce-a730c57ec078"
* item[=].type = #choice
* item[=].answerOption.valueString = "Patiënt is al gestart met Biologicals"
* item[=].enableWhen.question = "3bef495b-f181-45ec-956b-c1553c9af23a"
* item[=].enableWhen.operator = #=
* item[=].enableWhen.answerString = "4.1 Thiopurines & Biologicals - Opstartfase"
* item[=].extension[+].url = "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl"
* item[=].extension[=].valueCodeableConcept = $questionnaire-item-control#check-box
// The question is named for the ticket; on screen the date above it already says it.
* item[=].text = "Verwachte startdatum Biologicals in overleg met de patiënt"
* item[=].text.extension[+].url = "http://hl7.org/fhir/StructureDefinition/rendering-xhtml"
* item[=].text.extension[=].valueString = "<style>[data-test=\"q-item-choice-checkbox-answer-option-box\"][data-label=\"Verwachte startdatum Biologicals in overleg met de patiënt\"] > div > div:first-child { visibility: hidden; }</style>Verwachte startdatum Biologicals in overleg met de patiënt"

* item[+].linkId = "ac8a1162-8d40-4eb4-be69-0a92165ea6ae"
* item[=].text = "Verwachte startdatum Thiopurines in overleg met de patiënt"
* item[=].code = $sct#416608005 "toedienen van geneesmiddel (verrichting)"
* item[=].type = #date
* item[=].required = true
* item[=].enableWhen.question = "3bef495b-f181-45ec-956b-c1553c9af23a"
* item[=].enableWhen.operator = #=
* item[=].enableWhen.answerString = "2.1 Thiopurines - Opstartfase"

* item[+].linkId = "60e687d2-2e28-4ed0-8f19-1118b0ff72b9"
* item[=].text = "Verwachte startdatum Thiopurines in overleg met de patiënt"
* item[=].code = $sct#416608005 "toedienen van geneesmiddel (verrichting)"
* item[=].type = #date
* item[=].required = true
* item[=].enableBehavior = #all
* item[=].enableWhen[0].question = "3bef495b-f181-45ec-956b-c1553c9af23a"
* item[=].enableWhen[=].operator = #=
* item[=].enableWhen[=].answerString = "4.1 Thiopurines & Biologicals - Opstartfase"
* item[=].enableWhen[+].question = "13fefdbd-5838-4680-b3d7-96a6051db744"
* item[=].enableWhen[=].operator = #exists
* item[=].enableWhen[=].answerBoolean = false

* item[+].linkId = "dbfaf88f-fd30-45a9-a767-dc893609195d"
* item[=].text = "Verwachte startdatum Thiopurines in overleg met de patiënt"
// Only the field is switched off; the question it asks is not.
* item[=].text.extension[+].url = "http://hl7.org/fhir/StructureDefinition/rendering-xhtml"
* item[=].text.extension[=].valueString = "<style>[data-test=\"q-item-date-box\"][data-label=\"Verwachte startdatum Thiopurines in overleg met de patiënt\"] label { color: rgba(0, 0, 0, 0.87); }</style>Verwachte startdatum Thiopurines in overleg met de patiënt"
* item[=].code = $sct#416608005 "toedienen van geneesmiddel (verrichting)"
* item[=].type = #date
* item[=].readOnly = true
* item[=].enableBehavior = #all
* item[=].enableWhen[0].question = "3bef495b-f181-45ec-956b-c1553c9af23a"
* item[=].enableWhen[=].operator = #=
* item[=].enableWhen[=].answerString = "4.1 Thiopurines & Biologicals - Opstartfase"
* item[=].enableWhen[+].question = "13fefdbd-5838-4680-b3d7-96a6051db744"
* item[=].enableWhen[=].operator = #exists
* item[=].enableWhen[=].answerBoolean = true

* item[+].linkId = "13fefdbd-5838-4680-b3d7-96a6051db744"
* item[=].type = #choice
* item[=].answerOption.valueString = "Patiënt is al gestart met Thiopurines"
* item[=].enableWhen.question = "3bef495b-f181-45ec-956b-c1553c9af23a"
* item[=].enableWhen.operator = #=
* item[=].enableWhen.answerString = "4.1 Thiopurines & Biologicals - Opstartfase"
* item[=].extension[+].url = "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl"
* item[=].extension[=].valueCodeableConcept = $questionnaire-item-control#check-box
// The question is named for the ticket; on screen the date above it already says it.
* item[=].text = "Verwachte startdatum Thiopurines in overleg met de patiënt"
* item[=].text.extension[+].url = "http://hl7.org/fhir/StructureDefinition/rendering-xhtml"
* item[=].text.extension[=].valueString = "<style>[data-test=\"q-item-choice-checkbox-answer-option-box\"][data-label=\"Verwachte startdatum Thiopurines in overleg met de patiënt\"] > div > div:first-child { visibility: hidden; }</style>Verwachte startdatum Thiopurines in overleg met de patiënt"

* item[+].linkId = "08220bae-0ed9-4e1e-acfb-cd512841e7b8"
* item[=].text = "Afwijkende calprotectine-referentiewaarde (optioneel)"
* item[=].code = $sct#611000181102 "massaconcentratie van calprotectine in feces (waarneembare entiteit)"
* item[=].type = #decimal
* item[=].required = false
* item[=].extension[+].url = "http://hl7.org/fhir/StructureDefinition/questionnaire-unit"
* item[=].extension[=].valueCoding = $unitsofmeasure#ug/g "µg/g"
* item[=].extension[+].url = "http://hl7.org/fhir/StructureDefinition/entryFormat"
* item[=].extension[=].valueString = "Vul waarde in"
* item[=].item[+].linkId = "1ad169fb-c576-4247-a883-76af76979a29"
* item[=].item[=].text = "Alleen wanneer er afgeweken moet worden van standaard drempelwaardes (200 µg/g)"
* item[=].item[=].type = #display
* item[=].item[=].extension[+].url = "http://hl7.org/fhir/StructureDefinition/questionnaire-displayCategory"
* item[=].item[=].extension[=].valueCodeableConcept = $questionnaire-display-category#instructions

* item[+].linkId = "c6d0f21a-8a63-4f3e-9f1c-0b5b4a0d7e62"
* item[=].text = "Notitie (optioneel)"
* item[=].code = $sct#11221000146107 "notitie (gegevensobject)"
* item[=].type = #text
* item[=].repeats = false
* item[=].extension.url = "http://hl7.org/fhir/StructureDefinition/entryFormat"
* item[=].extension.valueString = "Notitie (optioneel)"
* item[=].item[+].linkId = "f0a2c4e6-1d38-4b9a-9c27-6e8d3f5a0b14"
* item[=].item[=].text = "Voorbeelden: patiënt is slechthorend, patiënt wordt geholpen door mantelzorger."
* item[=].item[=].type = #display
* item[=].item[=].extension[+].url = "http://hl7.org/fhir/StructureDefinition/questionnaire-displayCategory"
* item[=].item[=].extension[=].valueCodeableConcept = $questionnaire-display-category#instructions

* item[+].linkId = "9b7e1c05-4a2d-4e86-bb3f-2c9a7d41f508"
* item[=].text = "Begeleiding"
* item[=].code = $sct#761731000000100 "moeite met gebruiken van personal computer"
* item[=].type = #choice
* item[=].repeats = true
* item[=].answerOption.valueCoding = $sct#373066001 "Ja, de patiënt heeft hulp nodig bij het downloaden en de eerste keer inloggen in de apps"
* item[=].extension[+].url = "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl"
* item[=].extension[=].valueCodeableConcept = $questionnaire-item-control#check-box
