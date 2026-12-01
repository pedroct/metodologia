# Etapa 0: Base

**Objetivo:** dar às regras das próximas etapas um lugar para morar e um jeito de serem verificadas.

## Saídas

1. **Repositório git** com documentos e código juntos, e o arquivo de regras do agente versionado na raiz.
2. **CI mínimo** que roda em todo push: build, testes e o verificador de mensagens de commit (mesmo que ainda não
   haja código, o CI já valida os documentos).
3. **Índice de ADRs** em `docs/adr/README.md`, se a arquitetura ainda não o criou ([modelo](../../registrar-etapa/modelos/indice-adrs.md)). O ADR-0001 não cresce a cada etapa.
4. **Inventário de pendências** em `docs/pendencias.md` ([modelo](../../registrar-etapa/modelos/pendencias.md)), com as perguntas em
   aberto dos ADRs de arquitetura migradas para identificadores.
5. **Registro de portões** em `docs/registro-portoes.md` ([modelo](../../registrar-etapa/modelos/registro-portoes.md)).
6. **Escopos dos commits** decididos (módulos e tipos de documento).

## Questionário

| # | Pergunta |
| --- | --- |
| 1 | Todo documento e todo código estão em controle de versão? |
| 2 | O CI roda em todo push e falha quando deve? |
| 3 | Existe um índice de decisões que diz o que vale e onde? |
| 4 | Toda pergunta aberta tem identificador e um só lugar? |
| 5 | Existe onde registrar o resultado de um portão? |

## Armadilhas

- Começar as etapas sem git e descobrir que não dá para reverter nem um ADR.
