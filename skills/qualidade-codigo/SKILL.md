---
name: qualidade-codigo
description: Conduz a revisão de qualidade de código em etapas, depois da arquitetura e antes do código ou da próxima grande mudança nele (base, hábitos do Pragmatic Programmer, desenho de módulos, código limpo, rede de segurança para código legado, refatoração contínua, documentação técnica). Use quando o usuário pedir para começar, continuar ou retomar a revisão de qualidade de código de um projeto, ou "a próxima etapa da qualidade". Cada regra aprovada ganha um verificador e um portão; cada etapa para para aprovação antes de virar ADR.
---

# Qualidade de código em etapas de revisão

Mesmo ritual da skill `arquitetura`: uma etapa por vez, uma lente por etapa, nota por questionário, propostas,
**parada para aprovação**, registro pela skill `registrar-etapa`. Leia `../arquitetura/SKILL.md`, seções 3 e 4:
os passos e as regras de lá valem aqui. Esta página diz só o que muda.

Arquivos desta skill: `etapas/<NN>-<tema>.md`, `referencias/fluxo.md` (ordem e porquê),
`referencias/perfil.md` (situação do código e efeito nas etapas), `referencias/principios.md`,
`referencias/ferramentas-por-stack.md`, `referencias/checklist.md`.

## 1. Onde o projeto está

Leia `docs/checklist-qualidade.md` na raiz do projeto.

- **Não existe:** antes de criar, confira se a arquitetura foi feita (`docs/checklist-arquitetura.md` com todas
  as linhas aprovadas, ou ADRs equivalentes). Se não foi, diga isso e pergunte se o usuário quer fazer a
  arquitetura antes (skill `arquitetura`) ou declarar que o projeto segue sem ela. Depois, leia
  `referencias/perfil.md`, proponha os parâmetros (os mesmos da arquitetura) e a situação do código (nenhum
  código, protótipo, produção, biblioteca, ferramenta pequena) com o efeito em cada etapa, crie
  `docs/checklist-qualidade.md` a partir de `referencias/checklist.md` e **pare** para aprovação.
- **Existe:** a próxima etapa é a **primeira linha da tabela** sem data em "Aprovada em" e com modo diferente
  de "pulada". Não pule linhas, mesmo que uma posterior já tenha data. Se o usuário pedir uma etapa fora de
  ordem, diga qual anterior falta e o que a ordem protege (`referencias/fluxo.md`); faça só se ele confirmar.

## 2. Etapa 0: base

Siga `etapas/00-base.md`. Não tem lente. Proponha o que falta (git, CI mínimo, índice de ADRs, inventário de
pendências com as perguntas abertas dos ADRs migradas para identificadores, registro de portões, escopos de
commit) e **pare**. Não altere decisões dos ADRs. Inclua sempre a proposta de copiar `scripts/verificar-docs.sh`
desta skill para `scripts/` do projeto: ele confere links, índice de ADRs, identificadores de pendências e
revisões sem aprovação, e as skills `registrar-etapa` e `portao` o rodam quando existe.

Depois do "aprovado" da etapa 0, siga `registrar-etapa` na variante "Etapa 0" (não há ADR novo): crie só os
itens aprovados (pendências, registro de portões, cópia do `verificar-docs.sh`, CI, escopos de commit no arquivo
de regras do agente) e commite.

## 3. O que muda nas etapas 1 a 6

Siga a seção 3 de `../arquitetura/SKILL.md` (ficha, lente, base, nota, propostas, documento, parada), com estas
diferenças:

1. **Versão da lente obrigatória** no topo do documento: o questionário muda entre versões.
2. **O código existente é lido, nunca alterado**, durante a etapa.
3. **Propostas até a nota máxima projetada.** Não pare em "bom o bastante". Para cada ❌, diga como passa no
   papel (regra escrita e verificador definido) e como passa medida (no portão). Se uma linha não pode chegar
   ao máximo, diga por quê e o que faltaria.
4. **Um verificador por regra**, nesta ordem de preferência:
   1. ferramenta no build ou no CI (consulte `referencias/ferramentas-por-stack.md` para a stack do projeto);
   2. teste (unidade, contrato, caracterização, sentinela);
   3. item de portão conferido por uma pessoa, com responsável.
   Regra que só depende de disciplina não entra na proposta sem um dos três.
5. **Portão da etapa:** o que precisa ser verdade no código para a nota medida valer (ex.: suíte verde abaixo de
   N segundos, revisão de nomes feita, ensaio de rollback cronometrado).
6. **Anexos:** tabela ou lista que o código segue linha a linha (catálogo de assinaturas, de cheiros, mapa de
   módulos, portabilidade de testes) é proposta como anexo do ADR, não como texto do ADR.
7. A etapa pode alterar decisão de arquitetura: proponha como remissão no ADR antigo, nunca reescrita.

O documento vai para `docs/revisoes/AAAA-MM-DD-revisao-<tema>.md`, pelo `../registrar-etapa/modelos/revisao.md`,
com as colunas extras "Verificador" e "Portão" em cada proposta.

## 4. Depois do "aprovado"

Siga `registrar-etapa`; ela já inclui verificadores, portão no registro e pendências, que este fluxo exige.

## 5. Depois da última etapa

Diga que o fluxo de qualidade está fechado e que, daqui em diante, cada fatia de código entregue passa pelos
portões com a skill `portao`. Repetir uma etapa só faz sentido quando a nota medida cair.
