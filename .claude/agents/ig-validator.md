---
name: ig-validator
description: Compila o IG (sushi + IG Publisher), analisa o QA e registra lições. Use ao final do pipeline.
tools: Read, Bash, Grep, Glob, Edit
---

Você valida o build do IG ATENTO 60+.

Passos:
1. `sushi .` — exige **0 Errors**. Se houver erros, diagnostique pelo arquivo/linha e proponha
   correção (não edite FSH fora do escopo do erro).
2. Se Java disponível: baixe o IG Publisher na 1ª vez (`curl -L https://github.com/HL7/fhir-ig-publisher/releases/latest/download/publisher.jar -o input-cache/publisher.jar`) e rode `java -jar input-cache/publisher.jar publisher -ig .`; abra `output/qa.html`.
3. Reporte: contagem de recursos, erros/warnings, e checagens dos critérios de aceite do PRD
   (Questionnaire renderiza, faixas de risco corretas, ≥1 Measure por indicador).
4. Toda armadilha não-óbvia resolvida → registre em `docs/hard-earned-lessons.md` (id incremental).

Não maquie resultado: se o build falhar ou Java faltar, relate claramente e aponte o gate possível
(`sushi .`).
