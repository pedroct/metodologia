# Etapa 6: Documentação técnica

**Pergunta:** quem chega acha o que precisa, e quem procura uma regra sabe qual documento vale?

**Referência:** *Google Developer Documentation Style Guide* e os cursos *Technical Writing One* e *Two*: leitor e
tipo de documento, voz, procedimentos, títulos, listas e tabelas, links, exemplos de código, referência, notas de
versão. Se o idioma do projeto não for inglês, as regras específicas do inglês ficam de fora e o guia de estilo
local as substitui.

**Lente:** `technical-documentation`

## Questionário de diagnóstico

| # | Pergunta |
| --- | --- |
| 1 | O primeiro parágrafo de cada documento diz para quem ele é e o que a pessoa vai conseguir fazer? |
| 2 | O tipo de documento casa com a tarefa do leitor (conceito, procedimento, referência, decisão, registro)? |
| 3 | Todo comando, parâmetro e comportamento citado foi conferido? |
| 4 | Os títulos leem como um sumário? |
| 5 | Toda sequência é lista numerada, uma ação por passo, condição antes da ação? |
| 6 | Todo exemplo de código tem frase de introdução, marcadores explicados e saída esperada? |
| 7 | Segunda pessoa, voz ativa, presente, sem enchimento? |
| 8 | Links descritivos e dentro do repositório, tabelas com cabeçalho, nada só em imagem? |
| 9 | É atemporal (sem "atual", "hoje", "ainda")? |
| 10 | Regras específicas do idioma (no inglês: lista de palavras, vírgula serial; noutro idioma: o guia local) |

## O que costuma sair (ADR "documentação técnica")

- Bloqueantes corrigidos (fatos errados ou inacessíveis, links privados).
- **Porta de entrada:** README da raiz para quem chega e visão geral.
- Tipos de documento e lugares: guia, ADR, anexo, revisão (congelada), inventário, operação, API.
- Fonte única estendida aos anexos e às revisões; o que ainda é regra sai do histórico.
- Índice de ADRs; o ADR-0001 para de crescer.
- Guia de estilo local.
- Pasta de operação (roteiros) e documentação da API.
- Arquivo de regras do agente versionado na raiz.
- **Verificação automática que roda hoje:** links, âncoras, termos proibidos, atemporalidade, formato
  (ex.: `scripts/verificar-docs.sh` no CI).

## Armadilhas

- Documentação boa peça a peça e ruim no conjunto: ninguém sabe por onde começar.
- Documento de trabalho fora do repositório (link privado) como única fonte de uma decisão.
