# Checklist de arquitetura: <projeto>

Copie para `docs/checklist-arquitetura.md` do projeto novo.

## Parâmetros e perfil (`referencias/perfil.md` da skill `arquitetura`)

- Idioma: <...>
- Arquivo de regras do agente: <CLAUDE.md | AGENTS.md | ...>
- Quem aprova: <...>
- Tipo de projeto: <...>
- Características marcadas: <...>

## Etapas

Coluna "Modo": completa, leve ou pulada (com motivo).

| # | Etapa | Modo | Nota atual | Projetada | Documento | ADR | Aprovada em |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 0 | Fundação + DDD estratégico | | — | — | `docs/guia/` | 0001 | |
| 1 | System design | | | | | | |
| 2 | Clean architecture | | | | | | |
| 3 | DDD tático | | | | | | |
| 3b | Segurança e privacidade (se houver dado sensível) | | | | | | |
| 4 | Dados | | | | | | |
| 5 | Produção | | | | | | |
| 6 | Cliente web ou mobile (se houver) | | | | | | |
| — | Opcionais: <...> | | | | | | |

## Fechamento de cada etapa

- [ ] Documento salvo, com aprovação registrada no topo
- [ ] ADR novo Aceito (ou motivo para não ter)
- [ ] Remissões nos ADRs afetados (inclusive o ADR-0001)
- [ ] Linha no índice de ADRs
- [ ] Seção no arquivo de regras do agente
- [ ] Commit `docs(adr): cria o ADR-000N de <tema>` (Conventional Commits), com o estado anterior commitado antes
- [ ] Perguntas em aberto e itens adiados em `docs/pendencias.md`, com identificador

## Medições pendentes (nota "projetada medida")

| O que medir | Etapa | Depende de | Feito em |
| --- | --- | --- | --- |
| | | | |

## Pré-requisitos bloqueantes

- [ ] <credencial, schema, contrato>
