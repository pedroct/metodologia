# O ritual de cada etapa

O ritual é o mesmo da arquitetura ([arquitetura.md](arquitetura.md)):
ler a base, dar a nota, propor com nota projetada, escrever o documento, aprovar, criar o ADR, deixar remissões nos
ADRs afetados, atualizar o arquivo de regras do agente e commitar. Este fluxo acrescenta cinco coisas.

```mermaid
flowchart TB
    A[1. Ler a base<br/>ADRs, código, regras do agente] --> B[2. Nota atual]
    B --> C[3. Propostas até a nota máxima<br/>cada uma com verificador]
    C --> D[4. Documento da etapa]
    D --> E{5. Aprovação}
    E -- ajustes --> C
    E -- aprovado --> F[6. ADR + anexos]
    F --> G[7. Remissões nos ADRs afetados e no índice]
    G --> H[8. Regras do agente + verificadores no CI]
    H --> I[9. Portão definido no registro]
```

## 1. Propostas até a nota máxima projetada

A etapa não para em "boa o bastante". Para cada linha que falha, a proposta diz como ela passa **no papel** (regra
escrita e verificador definido) e como ela passa **medida** (no portão). Se uma linha não pode chegar ao máximo, o
documento diz por quê e o que faltaria. Linha que não se aplica ao projeto fica "n/a", com motivo, e sai do total.

## 2. Um verificador por regra

Cada regra aprovada tem um destes donos, nesta ordem de preferência:

1. **ferramenta automática** no build ou no CI (linter, formatador, detector de duplicação, cobertura, teste de
   arquitetura, validação de API pública, verificador de mensagens de commit, script próprio);
2. **teste** (de unidade, de contrato, de caracterização, sentinela);
3. **item de portão** conferido por uma pessoa e registrado com data e responsável.

Regra que só depende de disciplina não entra no ADR sem um dos três.

## 3. Portão da etapa

Cada etapa define o seu portão: o que precisa ser verdade no código para a nota medida valer (ex.: suíte verde e
abaixo de um tempo, revisão de nomes feita, relatório de refatorações revisado, ensaio de rollback cronometrado).
Os portões ficam no ADR e os resultados vão para o [registro de portões](../skills/registrar-etapa/modelos/registro-portoes.md). O código só é
dado como pronto quando passa em todos os portões aprovados.

## 4. Anexos para o que o código segue

Tabelas e listas que o código segue linha a linha (catálogo de assinaturas, catálogo de cheiros, mapa de módulos,
portabilidade de testes) moram em anexos do ADR (`000N-anexo-<tema>.md`) e são corrigidas no mesmo commit da
mudança de código. O ADR diz o porquê; o anexo diz o que vale.

## 5. Remissões, não reescritas

Quando a etapa altera uma decisão anterior (inclusive de arquitetura), o ADR antigo ganha uma linha nas
consequências, "Alterado pelo ADR-00NN §n: <o quê>", e o [índice de ADRs](../skills/registrar-etapa/modelos/indice-adrs.md) atualiza a coluna
"Alterado por". O documento da revisão fica congelado depois de aprovado.

## Fechamento da etapa

- [ ] Documento da etapa salvo, com a versão da skill e a aprovação registradas no topo
- [ ] Toda linha que falhava tem proposta, verificador e portão (ou motivo para não chegar ao máximo)
- [ ] ADR novo Aceito, com anexos quando houver tabela que o código segue
- [ ] Remissões nos ADRs afetados e índice de ADRs atualizado
- [ ] Seção no arquivo de regras do agente, com a âncora `ADR-00NN §n` em cada regra
- [ ] Verificadores novos no CI (ou tarefa com identificador no inventário de pendências, se o código ainda não existe)
- [ ] Portão da etapa no registro de portões
- [ ] Perguntas em aberto no inventário de pendências, com identificador
- [ ] Commits em Conventional Commits: `docs(revisao): registra a revisão de <tema>` e `docs(adr): cria o ADR-00NN de <tema>`
