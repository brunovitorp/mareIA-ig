Instance: agrosus-transacao-visita-exemplo
InstanceOf: AgroSUSTransacaoVisita
Usage: #example
Title: "Exemplo de Transação da Visita do ACS"
Description: "Registro atômico e idempotente do paciente, visita, anamnese e proveniência pelo aplicativo do ACS, com POST condicional (ifNoneExist): o paciente é buscado pelo CPF e mantido se já existir; a visita e a anamnese, pelos seus identificadores."

* identifier.system = "https://mareia.nutes.ufpe.br/fhir/sid/agrosus-transacao-visita"
* identifier.value = "TRANSACAO-VISITA-2026-000001"
* type = #transaction
* timestamp = "2026-07-20T09:32:00-03:00"

* entry[paciente].fullUrl = "urn:uuid:6f1c2a4e-0b7d-4c55-9a3e-2d8f7b1c0a01"
* entry[paciente].resource = agrosus-patient-example
* entry[paciente].request.method = #POST
* entry[paciente].request.url = "Patient"
* entry[paciente].request.ifNoneExist = "identifier=https://rnds.saude.gov.br/fhir/r4/NamingSystem/cpf|12345678901"

* entry[visita].fullUrl = "urn:uuid:6f1c2a4e-0b7d-4c55-9a3e-2d8f7b1c0a02"
* entry[visita].resource = agrosus-visita-acs-exemplo
* entry[visita].request.method = #POST
* entry[visita].request.url = "Encounter"
* entry[visita].request.ifNoneExist = "identifier=https://mareia.nutes.ufpe.br/fhir/sid/agrosus-visita|VISITA-2026-000001"

* entry[anamnese].fullUrl = "urn:uuid:6f1c2a4e-0b7d-4c55-9a3e-2d8f7b1c0a03"
* entry[anamnese].resource = agrosus-anamnese-response-example
* entry[anamnese].request.method = #POST
* entry[anamnese].request.url = "QuestionnaireResponse"
* entry[anamnese].request.ifNoneExist = "identifier=https://mareia.nutes.ufpe.br/fhir/sid/agrosus-anamnese|ANAMNESE-2026-000001"

* entry[proveniencia].fullUrl = "https://mareia.nutes.ufpe.br/fhir/Provenance/agrosus-provenance-anamnese-exemplo"
* entry[proveniencia].resource = agrosus-provenance-anamnese-exemplo
* entry[proveniencia].request.method = #PUT
* entry[proveniencia].request.url = "Provenance/agrosus-provenance-anamnese-exemplo"
