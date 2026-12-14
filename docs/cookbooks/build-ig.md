# Cookbook — Build & validação do IG

## Gate rápido (sem Java) — SUSHI
```bash
sushi .
```
- Lê `sushi-config.yaml` + `input/fsh/**`.
- Gera `fsh-generated/resources/*.json`.
- **Aceite:** 0 Errors. Warnings revisados.

## Build completo — IG Publisher (requer Java 11+)
```bash
# 1ª vez (e para atualizar): baixa o IG Publisher para input-cache/ (fora do git)
mkdir -p input-cache
curl -L https://github.com/HL7/fhir-ig-publisher/releases/latest/download/publisher.jar -o input-cache/publisher.jar

# gerar o IG
sushi .
java -jar input-cache/publisher.jar publisher -ig .
```
- Os scripts `_genonce.*` e `_updatePublisher.*` foram removidos do repositório (14/12/2026): o IG
  Publisher passou a recusar scripts versionados na raiz do IG, porque eles rodam na máquina de quem
  gera o IG. Use os comandos acima.
- Saída: `output/index.html` e `output/qa.html` (relatório de QA).
- **Aceite:** 0 erros de QA; links e referências resolvidos.

## Diagnóstico
| Sintoma | Causa provável | Ação |
|---|---|---|
| `sushi` acusa código inválido | code com espaço/acentuação | usar code ASCII; display PT-BR |
| Page não encontrada no QA | página listada em `sushi-config` sem arquivo | criar `input/pagecontent/<page>.md` |
| Dependência não baixa | sem rede / versão errada do pacote | revisar `dependencies:` e cache `~/.fhir` |
| `java` ausente | IG Publisher não roda | instalar Temurin/OpenJDK 11+ (ver Hard-Earned Lessons) |

## CI / GitHub Actions
O workflow [`.github/workflows/build-and-publish.yml`](../../.github/workflows/build-and-publish.yml)
compila o IG na imagem oficial **`hl7fhir/ig-publisher-base`** (Java + Ruby/Jekyll + Node + SUSHI) e
publica o site numa imagem nginx no **ghcr.io**, usada pelo servidor do NUTES:

- **Gatilho:** push na `main` ou execução manual (`workflow_dispatch`).
- **Job `build`:** baixa o `publisher.jar` → `java -jar publisher.jar publisher -ig .` → mostra o
  resumo do QA (erros de QA só geram aviso) → artefato `site` com `output/`.
- **Job `image`:** gera e publica `ghcr.io/brunovitorp/mareia-ig:latest`.

**Publicar no ar:** no servidor 150.161.6.124, `cd /opt/mareia-ig && docker compose pull mareia-ig &&
docker compose up -d mareia-ig`. Site final: `https://mareia.nutes.ufpe.br/ig/`.
O GitHub Pages deixou de ser usado.
