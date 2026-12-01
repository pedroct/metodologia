<!--
Modelo de documento de etapa. Copie para docs/revisoes/AAAA-MM-DD-revisao-<tema>.md.
É análise, não implementação: nenhum código é alterado nesta etapa.
As seções numeradas do meio variam por etapa (ver a ficha em etapas/).
-->

# <Tema> com <Referência> (DD/MM/AAAA)

Registro da etapa em que <o sistema> foi analisado pelos princípios de *<Referência>* (<autor>):
<lista curta dos temas da lente>. É análise, não implementação: <estado do código>.

**Resultado: nota X/Y no estado atual, A/Y projetado no papel e B/Y depois de <medição>.**
<Uma ou duas frases dizendo por que a nota está onde está; se for baixa, que isso não é erro das etapas
anteriores, que tratavam de outra coisa.>

**Status:** em análise | **aprovado por <nome> em DD/MM/AAAA** e registrado no [ADR-000N](../adr/000N-<tema>.md),
com remissões nos ADRs <lista> e linha no índice de ADRs.

## Base da análise

- ADRs lidos: <links>.
- Guias: <links>.
- Revisões anteriores: <links>.
- Fontes externas: <links>, com o que elas não dizem.
- Rascunho de código: <arquivos lidos, ou "não existe">.
- Alvos e carga de referência vindos das etapas anteriores: <...>.

## 1. Nota pelo diagnóstico

| # | Pergunta do diagnóstico | Hoje | Motivo |
| --- | --- | --- | --- |
| 1 | <pergunta da ficha> | ✅ / ✅ no papel / ❌ | <o que está escrito e onde> |
| 2 | <...> | | |

<Profundidade, se a lente tiver: P1 (0/1), P2 (0/1)...>

**Nota atual: N de M linhas = X/Y.** Com as propostas abaixo, as linhas <...> passam no papel: **A/Y projetado**.
As linhas <...> só passam <medindo / executando>: **B/Y**.

## 2. <Primeiro tema da lente>

<Análise, tabelas, diagramas. Cada problema seguido da proposta concreta.>

## 3. <...>

## N-3. O que fica de fora, e quando revisitar

| Fora por ora | Revisitar quando |
| --- | --- |
| <...> | <gatilho mensurável> |

## N-2. Achados no rascunho do código

<Só se houver rascunho. O que contradiz os ADRs, com arquivo e linha. Não corrigir agora.>

## N-1. O que mudaria nos ADRs

<Depois da aprovação: "Registrado no [ADR-000N](...), aceito em DD/MM/AAAA:">

1. <Proposta 1 em uma linha.>
2. <...>

Consequências em ADRs anteriores: <ADR-000X ganha a linha "...">.

## N. Perguntas em aberto

**Para o negócio:**

1. <...>

**Para o fornecedor / integração:**

1. <...>

**Para a operação:**

1. <...>
