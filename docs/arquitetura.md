# O ritual de cada etapa

Toda etapa segue os mesmos oito passos. Os passos 1 a 4 são análise; o passo 5 é a decisão da pessoa
responsável; os passos 6 a 8 são registro.

```mermaid
flowchart TB
    A[1. Ler a base] --> B[2. Diagnóstico e nota atual]
    B --> C[3. Propostas e nota projetada]
    C --> D[4. Documento da etapa]
    D --> E{5. Aprovação}
    E -- ajustes --> C
    E -- aprovado --> F[6. ADR novo]
    F --> G[7. Remissões e índice de ADRs]
    G --> H[8. CLAUDE.md]
```

## 1. Ler a base

Ler de verdade, não supor: todos os ADRs aceitos, o guia de domínio, os documentos das etapas anteriores e,
se existir, o rascunho de código. Fontes externas (documentação de fornecedor, normas) entram quando a lente
pede. A seção "Base da análise" do documento lista o que foi lido.

## 2. Diagnóstico e nota atual

Aplicar o questionário da ficha da etapa (em [etapas/](../skills/arquitetura/etapas/)), linha por linha, com ✅ ou ❌ e o motivo.
Onde a skill tiver pontos de profundidade, somar também. A nota é **"linhas que passam / total"** (ou
convertida para /10).

- Avaliar o que está **escrito** nos ADRs e no código, não o que "estava implícito".
- "✅ no papel" vale quando o ADR decide, mas nada foi medido ou executado.
- Nota baixa não é erro: a etapa anterior tratava de outra coisa. Diga isso no documento.

## 3. Propostas e nota projetada

Para cada linha que falha, uma proposta concreta (nomes, parâmetros, onde fica no código). Depois, a nota
projetada em dois níveis:

- **projetada no papel:** se as propostas forem aceitas;
- **projetada medida:** o que só passa executando (teste de carga, ensaio de restauração, p99 real).

Registrar também **o que fica de fora e quando revisitar**, com um gatilho mensurável (ex.: "fila dedicada
quando passar de 100 eventos por segundo").

## 4. Documento da etapa

Salvar em `docs/revisoes/AAAA-MM-DD-revisao-<tema>.md` com o [modelo](../skills/registrar-etapa/modelos/revisao.md). O documento é
análise, não implementação: nenhum código é alterado nesta etapa, nem o rascunho.

Termina sempre com duas seções: **"O que mudaria nos ADRs"** (lista numerada, vira o ADR) e **"Perguntas em
aberto"** (separadas por quem responde: negócio, fornecedor, operação).

## 5. Aprovação

A pessoa responsável lê e aprova, pede ajustes ou recusa itens. Só depois do "aprovado" algo vira decisão.
Itens recusados ficam no documento, marcados como recusados e com o motivo. A data e o nome de quem aprovou
entram no topo do documento.

## 6. ADR novo

Um ADR numerado por etapa (`000N-<tema>.md`, [modelo](../skills/registrar-etapa/modelos/adr.md)), status **Aceito**, com:

- contexto que cita a nota e as linhas que falharam, com link para o documento da etapa;
- decisão em itens numerados, um por proposta aprovada;
- alternativas consideradas e rejeitadas;
- perguntas em aberto pelos identificadores de `docs/pendencias.md`;
- consequências, inclusive o que o rascunho de código precisará ajustar.

Se a etapa só ajustar decisões existentes (comum no system design), ela pode não gerar ADR novo: os ajustes
vão como remissões nos ADRs que eles alteram (ex.: o ADR-0001), e decisões grandes e isoladas ganham ADR próprio.

## 7. Remissões e índice de ADRs

- **ADRs anteriores afetados (inclusive o ADR-0001):** nunca reescrever a decisão antiga. Acrescentar uma linha
  nas "Consequências", "Alterado pelo ADR-00NN §n: <o quê>" ([modelo](../skills/registrar-etapa/modelos/remissao.md)). Se a decisão
  antiga caiu, mudar o status para "Substituído por ADR-000N".
- **Índice de ADRs** (`docs/adr/README.md`, [modelo](../skills/registrar-etapa/modelos/indice-adrs.md)): acrescentar a linha do ADR novo e
  atualizar a coluna "Alterado por". O índice é a porta de entrada das decisões; o ADR-0001 não cresce a cada
  etapa (uma seção de revisão por etapa transforma o ADR-0001 num registro de mudanças que ninguém consegue ler).

## 8. CLAUDE.md

Traduzir as decisões em regras curtas e verificáveis para o agente de código, numa seção com o nome da etapa
e o número do ADR (ex.: "Camada de dados (ADR-0005)"). Uma regra por linha, no imperativo, com o nome real da
classe, do pacote ou da propriedade. O `CLAUDE.md` não explica o porquê: o ADR explica.

## Fechamento da etapa

- [ ] Documento da etapa salvo, com a aprovação registrada no topo
- [ ] ADR novo com status Aceito (ou justificativa para não ter)
- [ ] Remissões nos ADRs afetados (inclusive o ADR-0001)
- [ ] Linha no índice de ADRs
- [ ] Seção no `CLAUDE.md`
- [ ] Commit em Conventional Commits (`docs(adr): cria o ADR-000N de <tema>`), com o estado anterior commitado
  antes ([princípios](../skills/arquitetura/referencias/principios.md))
- [ ] Perguntas em aberto e itens adiados em `docs/pendencias.md`, com identificador
- [ ] Linha marcada no checklist
