<!-- Modelo do índice de ADRs. Vira docs/adr/README.md. Atualize no mesmo commit de todo ADR novo ou remissão. -->

# Índice de ADRs

Os registros de decisão (ADRs) de <sistema>. Esta página é para quem precisa saber o que foi decidido, onde e por
quê, e para quem vai registrar uma decisão nova.

## Como ler

- **O ADR diz o porquê.** O que vale é o ADR mais as remissões de uma linha nas "Consequências" dele ("Alterado pelo
  ADR-00NN §n: ...").
- **O anexo diz o que vale.** Tabelas e listas que o código segue moram em anexos e são corrigidas no mesmo commit da
  mudança.
- **O arquivo de regras do agente resume em regra**, no imperativo, com a âncora `ADR-00NN §n`.
- **A revisão diz como se chegou lá.** Fica em `docs/revisoes/`, congelada depois de aprovada.

## ADRs

| ADR | Status | Data | Origem | Anexos | Alterado por | Pendências abertas |
| --- | --- | --- | --- | --- | --- | --- |
| [0001: <tema>](0001-<tema>.md) | Aceito | AAAA-MM-DD | Fundação | — | — | — |
| [000N: <tema>](000N-<tema>.md) | Aceito | AAAA-MM-DD | [Revisão de <tema>](../revisoes/AAAA-MM-DD-revisao-<tema>.md) | [<anexo>](000N-anexo-<tema>.md) | 00MM | P-NN |

## Como registrar uma decisão nova

1. Copie o [modelo de ADR](<caminho do modelo adr.md>) para `000N-<tema>.md`, com o próximo número livre.
2. Se a decisão altera outra, acrescente a remissão nas consequências do ADR alterado.
3. Acrescente a linha nesta tabela e atualize a coluna "Alterado por" dos ADRs afetados.
4. Commit: `docs(adr): cria o ADR-000N de <tema>`.
