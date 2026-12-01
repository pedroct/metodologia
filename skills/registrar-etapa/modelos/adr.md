<!--
Modelo de ADR. Copie para docs/adr/000N-<tema-em-kebab-case>.md.
Um assunto por ADR. Número em sequência, nunca renumerar. ADR aceito não é reescrito:
ganha consequências novas ou é substituído (Status: "Substituído por ADR-000M").
Para o ADR-0001, inclua também as seções marcadas com [só ADR-0001].
-->

# ADR-000N: <Decisão em uma frase, com o porquê se couber>

## Status

Proposto | Aceito | Substituído por [ADR-000M](000M-<tema>.md)

## Data

AAAA-MM-DD

## Contexto

<!-- ADR de etapa: cite a nota e o documento da etapa. -->
Uma análise pelos princípios de *<Referência>* ([documento da etapa](../revisoes/AAAA-MM-DD-revisao-<tema>.md))
deu nota X/Y a <o quê>. As linhas que falharam:

- **<Linha 1 em poucas palavras>.** <O que está escrito hoje e por que não basta.>
- **<Linha 2>.** <...>

<!-- [só ADR-0001] Problema, quem usa, integrações e as restrições que moldam a decisão:
- **<Restrição>.** <De onde vem e o que ela obriga.>
- **Quem escreve o código** (ex.: agente LLM com revisão humana) e o que isso favorece.
- **Dados sensíveis** e normas aplicáveis.
- **O que não é gargalo** (para não otimizar à toa).
-->

## Decisão

<!-- [só ADR-0001] ### Arquitetura (com diagrama mermaid) e ### Stack (tabela Camada | Escolha) -->

### 1. <Primeira decisão>

<O que fica decidido, com nomes concretos: classes, pacotes, parâmetros, tabelas.>

### 2. <Segunda decisão>

<...>

<!-- [só ADR-0001]
### Regras obrigatórias desde o primeiro dia
- **<Regra>.** <Proibição clara, como vai para o CLAUDE.md.>
-->

### O que fica de fora (por ora)

| Fora | Revisitar quando |
| --- | --- |
| <Componente ou prática> | <Gatilho mensurável> |

## Alternativas consideradas

### <Alternativa A>
- Prós: <...>
- Contras: <...>
- Rejeitada: <motivo em uma frase>.

## Perguntas em aberto

Listadas na seção <N> do [documento da etapa](../revisoes/AAAA-MM-DD-revisao-<tema>.md). As que podem mudar
esta decisão: <...>.

## Consequências

- <O que fica mais fácil ou mais difícil.>
- <Pré-requisitos bloqueantes.>
- <O que o rascunho de código, se existir, precisará ajustar.>
- <Efeito sobre ADRs anteriores (e a linha correspondente acrescentada neles).>
- O `CLAUDE.md` ganha a seção "<Tema> (ADR-000N)".

<!-- [só ADR-0001]
- Ordem de implementação sugerida:
  1. <...>
-->

<!-- Remissões de ADRs posteriores entram aqui, uma linha cada (ver remissao.md). -->
