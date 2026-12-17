Instance: zbj-bundle-questionnaires
InstanceOf: Bundle
Usage: #example
Title: "Zorg bij jou - Bundle - Questionnaires"
Description: "Bundle containing Questionnaire instances"
* type = #batch
* insert BundleEntry(zbj-telemonitoring-heartfailure-enrollment, #PUT, Questionnaire?identifier=urn:uuid:ca893f5c-2868-4349-bc0f-66f67d4ab3a2)
* insert BundleEntry(zbj-telemonitoring-asthma-enrollment, #PUT, Questionnaire?identifier=urn:uuid:503d6f64-27af-4480-ad99-e357cea2decb)
* insert BundleEntry(zbj-telemonitoring-copd-enrollment, #PUT, Questionnaire?identifier=urn:uuid:a2b92428-4afb-4ba8-9a7f-7165bc46f24c)
* insert BundleEntry(zbj-telemonitoring-postdarm-enrollment, #PUT, Questionnaire?identifier=urn:uuid:7d3e5a4b-2c8f-4e9d-b1a6-3f7c2e0d8b5a)
* insert BundleEntry(zbj-telemonitoring-postcva-enrollment, #PUT, Questionnaire?identifier=urn:uuid:2184eeee-e528-4534-ab7c-369c119653c1)
* insert BundleEntry(zbj-telemonitoring-dmg-enrollment, #PUT, Questionnaire?identifier=urn:uuid:c55ca8ee-8b29-4788-9f6a-26155659e9f5)
* insert BundleEntry(zbj-telemonitoring-atrial-fibrilation-enrollment, #PUT, Questionnaire?identifier=urn:uuid:c55ca8ee-8b29-4788-9f6a-26155659e9f5)
* insert BundleEntry(zbj-telemonitoring-ibd-enrollment, #PUT, Questionnaire?identifier=urn:uuid:6be5d361-c0d9-4fa6-8807-cd7bbde8a012)


Instance: YesNo
InstanceOf: ValueSet
Usage: #inline
* name = "YesNo"
* title = "Yes/No"
* status = #draft
* description = "Concepts for Yes and No"
* expansion.timestamp = "2023-09-01T11:16:50+10:00"
* expansion.contains[0].system = $sct
* expansion.contains[=].code = #373066001
* expansion.contains[=].display = "Ja"
* expansion.contains[+].system = $sct
* expansion.contains[=].code = #373067005
* expansion.contains[=].display = "Nee"