Profile: AgroSUSTransacaoVisita
Parent: Bundle
Id: agrosus-transacao-visita
Title: "Transação da Visita do ACS AgroSUS"
Description: "Bundle transacional e idempotente enviado pelo aplicativo do ACS à Plataforma mareIA (via fhir-adapter) para registrar o paciente, a visita, a resposta da anamnese e sua proveniência em uma única operação atômica, podendo incluir o resultado de colinesterase, o plano de acompanhamento e o alerta gerados na mesma visita. Segue o padrão de gravação da plataforma: criação com POST condicional (ifNoneExist), de modo que o reenvio pela fila offline não duplique registros e o cadastro do paciente, compartilhado entre os cenários, nunca seja sobrescrito. Atualizações de recursos existentes não usam esta transação: são feitas com PUT e If-Match."

* type = #transaction
* identifier 1..1 MS
* identifier.system 1..1 MS
* identifier.value 1..1 MS
* timestamp 1..1 MS
* total 0..0
* link 0..0

* entry 4..* MS
* entry ^slicing.discriminator.type = #type
* entry ^slicing.discriminator.path = "resource"
* entry ^slicing.rules = #open
* entry ^slicing.description = "Paciente, visita, anamnese e proveniência são obrigatórios; colinesterase, plano de acompanhamento e alerta entram quando gerados na visita."
* entry contains
    paciente 1..1 MS and
    visita 1..1 MS and
    anamnese 1..1 MS and
    proveniencia 1..1 MS and
    colinesterase 0..* MS and
    plano 0..1 MS and
    alerta 0..* MS

* entry.fullUrl 1..1 MS
* entry.resource 1..1 MS
* entry.search 0..0
* entry.request 1..1 MS
* entry.request.method = #POST
* entry.request.url 1..1 MS
* entry.request.ifNoneExist MS
* entry.response 0..0

* entry[paciente].resource only AgroSUSPatient
* entry[paciente].request.ifNoneExist 1..1
* entry[paciente].request.ifNoneExist ^short = "Busca do paciente pelo CPF (identifier=<sistema do CPF>|<cpf>): o cadastro existente é mantido."

* entry[visita].resource only AgroSUSVisitaACS
* entry[visita].request.ifNoneExist 1..1
* entry[visita].request.ifNoneExist ^short = "Busca pelo identificador da visita: o reenvio não duplica."

* entry[anamnese].resource only AgroSUSAnamneseResponse
* entry[anamnese].request.ifNoneExist 1..1
* entry[anamnese].request.ifNoneExist ^short = "Busca pelo identificador da anamnese: o reenvio não duplica."

* entry[proveniencia].resource only AgroSUSProvenance
* entry[proveniencia].request.ifNoneExist ^short = "Opcional: Provenance não tem identifier no FHIR R4."

* entry[colinesterase].resource only AgroSUSResultadoLaboratorial
* entry[colinesterase].request.ifNoneExist 1..1

* entry[plano].resource only AgroSUSPlanoAcompanhamento
* entry[plano].request.ifNoneExist 1..1

* entry[alerta].resource only Flag
* entry[alerta].request.ifNoneExist 1..1

* signature MS
