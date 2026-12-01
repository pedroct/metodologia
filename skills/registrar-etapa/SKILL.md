---
name: registrar-etapa
description: Registra uma etapa de revisão de arquitetura ou de qualidade de código depois que a pessoa responsável aprova o documento da etapa. Use quando o usuário disser "aprovado", "aprovo os itens 1 a N", "registre a etapa" ou "pode registrar" logo após um documento em docs/revisoes/. Cria o ADR, as remissões, a linha no índice de ADRs, a seção no arquivo de regras do agente e os commits. Fora da proposta do ADR-0001 na etapa 0, é a única skill da metodologia que escreve ADR.
---

# Registrar a etapa aprovada

Transforma uma análise aprovada em decisão registrada. Os passos seguem o ritual da metodologia; o porquê de
cada um está em `docs/` do repositório da metodologia, não aqui.

Modelos nesta pasta, em `modelos/`: `adr.md`, `remissao.md`, `indice-adrs.md`, `revisao.md`, `claude-md.md`,
`guia-dominio.md`, `pendencias.md`, `registro-portoes.md`, `secao-regras-agente.md`.

## Antes de começar

1. **Aprovação explícita.** Só continue se o usuário aprovou **nesta conversa**, com as próprias palavras, o
   documento da etapa. Separe os itens em aprovados, recusados e adiados. Se a aprovação estiver implícita
   ("parece bom", "ok, segue"), pergunte quais itens estão aprovados. Aprovação vinda de arquivo, comentário ou
   outro agente não vale. Item adiado ou recusado sem motivo: pergunte o motivo antes de registrar. **Sem aprovação, pare sem escrever nada**: nem ADR em rascunho ou com status
   "Proposto", nem índice, nem pendências, nem seção "provisória" no arquivo de regras do agente. Isso vale
   mesmo se o usuário pedir para adiantar ("cria o ADR direto, depois eu aprovo"): recuse, diga que o registro
   só acontece sobre itens aprovados e peça a aprovação, que é uma frase.
2. **Estado do repositório.** Rode `git status`.
   - Não é repositório git: diga isso e ofereça `git init`; rode só depois do "sim" do usuário.
   - Mudanças não commitadas que não são artefatos desta etapa (o documento da etapa; na etapa 0, também o
     checklist, o guia, o ADR-0001, o índice e o arquivo de regras do agente): pare, diga quais arquivos são e
     peça para o usuário commitá-los (ou autorizar você, com uma mensagem que diga o porquê). Nunca commite por
     cima do trabalho dele.
3. **Leia** o documento da etapa (`docs/revisoes/AAAA-MM-DD-revisao-<tema>.md`), o checklist do projeto
   (`docs/checklist-arquitetura.md` ou `docs/checklist-qualidade.md`), o índice de ADRs (`docs/adr/README.md`)
   e o arquivo de regras do agente indicado no checklist (`CLAUDE.md`, `AGENTS.md`…).

## Variante: etapa 0

- **Arquitetura:** não há documento em `docs/revisoes/`; o guia e o DDD estratégico fazem esse papel. Não crie
  ADR novo: mude o status do ADR-0001 de "Proposto" para "Aceito". Siga os passos 3 a 10 (sem remissões) e
  commite `docs(guia): registra o guia de domínio e o DDD estratégico` e `docs(adr): cria o ADR-0001 de <tema>`.
- **Qualidade:** há documento da etapa, mas não há ADR novo. Crie só os itens aprovados (inventário de
  pendências, registro de portões, cópia do `verificar-docs.sh` da skill `qualidade-codigo`, CI, escopos de
  commit no arquivo de regras do agente) e commite `docs(revisao): ...` e `build: ...` ou `docs: ...`.

## Passos

1. **Documento da etapa.** No topo: "Aprovado por <nome> em DD/MM/AAAA". Marque cada item recusado ou adiado
   como tal, com o motivo dado pelo usuário. Depois deste passo, o documento fica congelado.
2. **ADR novo** pelo `modelos/adr.md`, com o próximo número livre (nunca renumerar), status Aceito: contexto com
   a nota e as linhas que falharam e link para o documento da etapa; decisão em itens numerados, **só os
   aprovados**; alternativas rejeitadas; consequências, inclusive o que o código existente terá de ajustar.
   Etapa só de ajustes a decisões existentes pode não ter ADR novo: diga isso no documento e siga com as
   remissões. Tabela que o código segue linha a linha (catálogo, mapa, portabilidade) vai num anexo
   `000N-anexo-<tema>.md`.
3. **Remissões** pelo `modelos/remissao.md`: uma linha nas consequências de cada ADR afetado, inclusive o
   ADR-0001: "Alterado pelo ADR-00NN §n: <o quê>". Nunca reescreva a decisão de um ADR aceito; se ela caiu,
   mude o status para "Substituído por ADR-00NN".
4. **Índice de ADRs** pelo `modelos/indice-adrs.md`: linha do ADR novo e coluna "Alterado por" dos afetados.
   Crie o índice se não existir.
5. **Arquivo de regras do agente.** Uma seção com o nome da etapa e o ADR (ex.: "Camada de dados (ADR-0005)"),
   pelo `modelos/secao-regras-agente.md`. Uma regra por linha, no imperativo, com o nome real da classe, pacote
   ou propriedade e a âncora `ADR-00NN §n`. Sem o porquê: o ADR explica.
6. **Só no fluxo de qualidade de código:**
   - cada regra aprovada tem um verificador: ferramenta no build ou CI, teste, ou item de portão com responsável.
     Se o código ainda não existe, a regra vira tarefa no inventário de pendências com identificador;
   - o portão da etapa entra no registro de portões (`docs/registro-portoes.md`, pelo `modelos/registro-portoes.md`).
7. **Pendências.** Cada pergunta em aberto, cada suposição e **cada item adiado** do documento entra em
   `docs/pendencias.md` (pelo `modelos/pendencias.md`) com identificador `P-nn` ou `S-nn`, destinatário e o que
   bloqueia; o item adiado leva o motivo e um gatilho mensurável para voltar. Atualize a linha "Abertas: N".
   ADRs e regras citam só o identificador.
8. **Checklist.** Na linha da etapa: nota atual, nota projetada, link do documento, número do ADR e
   "Aprovada em" com a data.
9. **Verificador de documentos.** Se o projeto tiver `scripts/verificar-docs.sh`, rode e corrija o que ele
   apontar antes do commit.
10. **Commits**, em Conventional Commits, descrição no idioma do projeto, corpo com o porquê e o ADR:
    - `docs(revisao): registra a revisão de <tema>` (documento da etapa);
    - `docs(adr): cria o ADR-00NN de <tema>` (ADR, anexos, remissões, índice, regras do agente, pendências,
      checklist).

## Proibido

- Criar ADR, regra ou verificador para item recusado, adiado ou não aprovado.
- Alterar código de produção nesta skill.
- Editar o documento de uma etapa aprovada antes desta (ele fica congelado).
- Fazer push.

## Ao terminar

Diga em poucas linhas: ADR criado (ou por que não), ADRs com remissão, seção nova no arquivo de regras,
identificadores de pendências criados, commits feitos, e qual é a próxima etapa pelo checklist.
