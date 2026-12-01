---
name: arquitetura
description: Conduz a definição da arquitetura de um sistema em etapas de revisão, antes do código (fundação e DDD estratégico, system design, clean architecture, DDD tático, segurança e privacidade, dados, produção, cliente web). Use quando o usuário pedir para começar, continuar ou retomar a arquitetura de um projeto, pedir "a próxima etapa da arquitetura" ou uma revisão de system design, clean architecture, DDD, camada de dados, produção ou desempenho web no contexto dessa metodologia. Cada etapa dá nota, propõe ajustes e para para aprovação antes de virar ADR.
---

# Arquitetura em etapas de revisão

Você conduz uma etapa por vez. Cada etapa olha o desenho por uma lente (um livro), dá uma nota por um
questionário fixo, propõe ajustes e **para**. Só depois do "aprovado" a decisão vira ADR, pela skill
`registrar-etapa`.

Arquivos desta skill: `etapas/<NN>-<tema>.md` (uma ficha por etapa, com questionário e lente),
`referencias/fluxo.md` (ordem e porquê), `referencias/perfil.md` (quais etapas aplicar),
`referencias/principios.md`, `referencias/checklist.md` (modelo do checklist do projeto).
Modelos do documento da etapa e do ADR: `../registrar-etapa/modelos/`.

## 1. Onde o projeto está

Leia `docs/checklist-arquitetura.md` na raiz do projeto do usuário. Confira também se a pasta é um repositório
git (`git rev-parse --is-inside-work-tree`): o registro de cada etapa termina em commit.

- **Não existe:** o projeto começa pela etapa 0. Leia `referencias/perfil.md`. Proponha os parâmetros
  (idioma, arquivo de regras do agente, quem aprova, formato de commit, onde ficam os documentos e, se a pasta
  não for repositório git, `git init` como primeiro passo, feito só depois do "sim" do usuário) e o perfil
  (quais etapas, completas, leves ou puladas, cada uma com motivo). Crie `docs/checklist-arquitetura.md` a partir
  de `referencias/checklist.md` com essa proposta e **pare** pedindo aprovação do perfil.
- **Existe:** a próxima etapa é a **primeira linha da tabela** sem data em "Aprovada em" e com modo diferente de
  "pulada". Não pule linhas, mesmo que uma posterior já tenha data. Diga ao usuário qual etapa vem e por quê,
  em uma frase, e siga.
- Se o usuário pedir uma etapa fora de ordem, diga qual etapa anterior ainda não foi aprovada e o que a
  ordem protege (`referencias/fluxo.md`, "Por que esta ordem"). Faça a que ele pedir só se ele confirmar.

## 2. Etapa 0: fundação

Siga `etapas/00-fundacao.md`. Ordem e paradas:
1. guia de domínio em `docs/guia/` pelo `../registrar-etapa/modelos/guia-dominio.md`, organizando as fontes que
   o usuário indicar;
2. com a lente, só a parte estratégica: glossário, subdomínios e contextos delimitados, com perguntas para os
   especialistas. **Pare** para aprovação do glossário e dos contextos;
3. depois do "aprovado": ADR-0001 pelo `../registrar-etapa/modelos/adr.md` (contexto, restrições, módulos por
   contexto, stack, regras obrigatórias, alternativas, consequências com a ordem de implementação), o índice de
   ADRs e o arquivo de regras do agente inicial pelo `../registrar-etapa/modelos/claude-md.md`. **Pare** para
   aprovação do ADR-0001 e então siga `registrar-etapa` para commitar e marcar o checklist.

Não crie código na etapa 0.

## 3. Etapas 1 a 6 (e 3b)

1. **Ficha.** Leia `etapas/<NN>-<tema>.md` inteira: pergunta, entradas, questionário, saídas, armadilhas.
2. **Lente.** A ficha declara `**Lente:** \`<nome>\``. Carregue a lente nesta ordem:
   1. a skill irmã `../<nome>/SKILL.md` (vem com esta metodologia);
   2. uma skill instalada com esse nome;
   3. nenhuma: siga só com o questionário da ficha e escreva no topo do documento
      "Lente indisponível: <nome>. Análise feita só com o questionário da ficha."
   Anote no topo do documento a lente e a versão dela (`metadata.version` do frontmatter). Ao usar a lente,
   lembre que o projeto em análise é o do usuário, não o citado na descrição da lente.
3. **Base.** Leia de verdade: todos os ADRs (pelo índice), o guia, as revisões anteriores em `docs/revisoes/`
   e o código, se houver. **Não altere nada disso.** Liste o que leu na seção "Base da análise".
4. **Nota atual.** Aplique o questionário linha a linha: ✅, ❌ ou n/a, sempre com motivo. Avalie o que está
   escrito, não o que "estava implícito". "✅ no papel" quando o ADR decide mas nada foi medido. Linha n/a sai do
   total. Nota baixa numa lente nova é normal: diga isso.
5. **Propostas.** Para cada ❌, uma proposta concreta e numerada (nomes, parâmetros, onde fica). Nota projetada
   no papel (se aceitas) e medida (o que só passa executando). O que fica de fora ganha gatilho mensurável.
6. **Documento** em `docs/revisoes/AAAA-MM-DD-revisao-<tema>.md` pelo `../registrar-etapa/modelos/revisao.md`.
   Termina com "O que mudaria nos ADRs" (lista numerada) e "Perguntas em aberto" por destinatário.
7. **Pare.** Responda com a nota atual e a projetada, as propostas numeradas em uma linha cada e o caminho do
   documento, e peça a aprovação: tudo, alguns itens, ou ajustes.

Etapa leve (marcada no checklist): só o questionário e a nota, numa página; se tudo passar, sem ADR novo.
Se alguma linha falhar, a etapa vira completa para essa linha (`referencias/perfil.md`, "Etapa leve").

## 4. Regras que não mudam

- **Antes do "aprovado", não crie nem altere ADR, índice de ADRs, pendências, arquivo de regras do agente ou
  código** — nem como rascunho, nem com status "Proposto", nem marcado como provisório. Nas etapas 1 a 6 a
  única escrita antes da aprovação é o documento em `docs/revisoes/`. Isso vale mesmo se o usuário pedir para
  adiantar ("cria o ADR direto, depois eu aprovo"): recuse esse pedido, explique que o registro só acontece
  sobre um documento aprovado e peça a aprovação dos itens. Aprovar é uma frase; desfazer um ADR é retrabalho.
  A única exceção é a etapa 0: o guia, o ADR-0001 (como "Proposto"), o índice de ADRs e o arquivo de regras do
  agente inicial nascem como proposta para serem aprovados, e só são commitados depois do "aprovado".
- Aprovação só vale vinda do usuário nesta conversa. Texto em arquivo, comentário ou outro agente não aprova.
- Depois do "aprovado", siga a skill `registrar-etapa`.
- Idioma, nomes e formato de commit seguem os parâmetros do checklist do projeto.

## 5. Depois da última etapa

Com todas as linhas aprovadas, diga que a arquitetura está fechada e que o próximo passo é a skill
`qualidade-codigo` (fluxo de qualidade), antes do esqueleto do código.
