# Como a metodologia funciona

A metodologia tem dois fluxos, um depois do outro:

1. **Arquitetura:** define **o que** o sistema é, antes de escrever código. Fundação e DDD estratégico, system
   design, clean architecture, DDD tático, segurança e privacidade, dados, produção e cliente web.
2. **Qualidade de código:** define **como o código é escrito, mudado, testado e documentado**, antes de o código
   existir ou antes da próxima grande mudança nele. Hábitos do projeto, desenho de módulos, código limpo, rede
   de segurança, refatoração e documentação técnica.

Cada etapa olha o mesmo projeto por uma lente diferente (um livro ou framework de referência), dá uma nota,
propõe ajustes e, depois da aprovação, registra as decisões em ADRs. No fim, o arquivo de regras do agente
(`CLAUDE.md`, `AGENTS.md`…) concentra as regras que o agente de código vai seguir, cada uma apontando para o ADR
que a justifica.

Serve para qualquer projeto de software: API, produto web, app mobile, pipeline de dados, integração,
biblioteca. O perfil do projeto decide quais etapas se aplicam e com que profundidade.

## Por que funciona

- **Decisão antes do código.** Mudar um ADR custa minutos; mudar código gerado custa horas e cria dívida.
- **Uma lente por vez.** Cada etapa responde a uma pergunta só (o sistema atende os requisitos? as dependências
  apontam para dentro? o modelo fala a língua do negócio? os dados aguentam concorrência e falha? o sistema
  sobrevive à produção?). Misturar lentes produz revisões rasas.
- **Nota com diagnóstico fixo.** Cada etapa usa um questionário com linhas que passam ou falham. A nota atual e
  a projetada tornam o progresso visível e mostram o que só se resolve medindo.
- **Nada muda sem aprovação.** A análise vira documento; a decisão só vira ADR depois do "aprovado".
- **Regra sem verificador não sobrevive.** Uma sessão de agente não lembra da anterior, e uma equipe esquece.
  No fluxo de qualidade, cada regra aprovada ganha um verificador (lint, teste, script, CI) ou um item de portão
  com responsável.
- **Portões, não promessas.** O código só é dado como pronto quando passa nos portões, registrados com data e
  responsável.
- **O agente de código herda tudo.** As regras aprovadas acabam no arquivo de regras do agente, com link para o
  ADR que as justifica.

## O fluxo

As duas faixas abaixo são os dois fluxos, na ordem em que rodam. Etapas tracejadas são condicionais.

![As etapas dos dois fluxos: arquitetura de 0 a 6, com 3b e 6 condicionais, e depois qualidade de código de 0 a 6, terminando no código medido nos portões](img/fluxo-etapas.svg)

Cada etapa, nos dois fluxos, segue o mesmo ritual:

![O ritual de cada etapa: você chama a skill, a skill condutora lê o checklist, aplica a lente e escreve o documento da etapa, para e pede aprovação; com ajustes, volta ao documento; com o aprovado, a skill registrar-etapa cria o ADR só com os itens aprovados e faz os commits](img/fluxo-ritual.svg)

## As peças do pacote

| Skill | Papel |
| --- | --- |
| `arquitetura` | Conduz o fluxo de arquitetura: descobre a etapa pelo checklist do projeto, analisa com a lente, para para aprovação |
| `qualidade-codigo` | Conduz o fluxo de qualidade com o mesmo ritual, mais verificador por regra e portão por etapa |
| `registrar-etapa` | Depois do "aprovado": ADR, remissões, índice, regras do agente, pendências, checklist e commits |
| `portao` | Confere uma fatia de código contra os portões aprovados e registra o resultado |
| Lentes | Uma skill por livro ou referência, usada pelas etapas (lista no [README](../README.md)) |

## O que fica no seu projeto

```
<projeto>/
  CLAUDE.md                       (ou AGENTS.md) regras para o agente, uma seção por etapa
  docs/
    checklist-arquitetura.md      andamento do fluxo de arquitetura
    checklist-qualidade.md        andamento do fluxo de qualidade
    adr/README.md                 índice de ADRs: a porta de entrada das decisões
    adr/0001-arquitetura-e-stack.md, 0002-..., anexos
    guia/                         guia de domínio e das integrações
    revisoes/AAAA-MM-DD-revisao-<tema>.md   um documento por etapa, congelado depois de aprovado
    pendencias.md                 perguntas e suposições com identificador (P-nn, S-nn)
    registro-portoes.md           portões definidos e cada execução
```

## Os fluxos em detalhe

- [O ritual de cada etapa](arquitetura.md): os oito passos, da leitura ao arquivo de regras do agente.
- [O que o fluxo de qualidade acrescenta](qualidade-codigo.md): propostas até a nota máxima, verificador por
  regra, portão e anexos.
- A ordem das etapas e o porquê de cada uma estão nas referências de cada skill:
  [arquitetura](../skills/arquitetura/referencias/fluxo.md) e
  [qualidade de código](../skills/qualidade-codigo/referencias/fluxo.md).
- Quais etapas aplicar no seu projeto: [perfil da arquitetura](../skills/arquitetura/referencias/perfil.md) e
  [perfil da qualidade](../skills/qualidade-codigo/referencias/perfil.md).
- Um caso completo, de ponta a ponta: [exemplo](exemplo.md).
