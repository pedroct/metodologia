# metodologia

Skills para o Claude Code e outros agentes que conduzem a arquitetura e a qualidade de código de um projeto em
etapas de revisão.

Cada etapa examina o projeto pela lente de um livro (*Clean Architecture*, *Domain-Driven Design*, *Designing
Data-Intensive Applications*, *Release It!*, *Clean Code*, *Refactoring*…), dá uma nota a partir de um
questionário fixo, propõe ajustes e espera a sua aprovação. Só o que você aprova vira ADR e regra para o agente
de código. O andamento fica gravado nos arquivos do projeto, então dá para parar e retomar em outra sessão.

## Instalar

Como plugin do Claude Code:

```
/plugin marketplace add pedroct/metodologia
/plugin install metodologia@metodologia
```

As skills aparecem com o prefixo do plugin, como `/metodologia:arquitetura` e `/metodologia:qualidade-codigo`, e
por isso não substituem lentes que você já tenha instalado. É a forma recomendada.

Como skills avulsas, para o Claude Code, o Codex e outros agentes que leem `SKILL.md`:

```bash
npx skills add pedroct/metodologia
```

Instale o repositório inteiro, porque as skills se referem umas às outras e uma sozinha não funciona. Nessa forma,
uma lente que você já tenha (a `clean-code` da wondelai, por exemplo) é substituída pela versão congelada deste
pacote.

## Primeiro uso

Abra o agente na pasta do projeto e escreva o que quer com as suas palavras. Frases como estas bastam:

| Você diz | O que acontece |
| --- | --- |
| "Começa a arquitetura deste projeto" | Propõe o perfil (quais etapas, completas ou leves), cria `docs/checklist-arquitetura.md` e para |
| "Aprovado" | Segue para a etapa seguinte, ou registra a etapa aprovada (ADR, índice, regras do agente, commit) |
| "Aprovado os itens 1 a 4; o 5 fica adiado porque ainda não há carga" | Registra só 1 a 4 e marca o 5 como adiado, com o motivo |
| "Próxima etapa" | Lê o checklist e faz a primeira etapa ainda não aprovada |
| "Começa a revisão de qualidade de código" | Segue o mesmo ritual no fluxo de qualidade, que vem depois da arquitetura |
| "A fatia de cadastro está pronta para o portão" | Roda os verificadores, confere os portões e registra o resultado |

Antes do "aprovado", o agente não altera ADR, regras nem código, mesmo que você peça para adiantar. Cada etapa
segue este ritual:

![O ritual de cada etapa: você chama a skill, a skill condutora lê o checklist, aplica a lente e escreve o documento da etapa, para e pede aprovação; com ajustes, volta ao documento; com o aprovado, a skill registrar-etapa cria o ADR só com os itens aprovados e faz os commits](docs/img/fluxo-ritual.svg)

## As etapas

![As etapas dos dois fluxos: arquitetura de 0 a 6, com 3b e 6 condicionais, e depois qualidade de código de 0 a 6, terminando no código medido nos portões](docs/img/fluxo-etapas.svg)

| Fluxo | # | Etapa | Lente |
| --- | --- | --- | --- |
| Arquitetura | 0 | Fundação e DDD estratégico | `domain-driven-design` |
| | 1 | System design | `system-design` |
| | 2 | Clean architecture | `clean-architecture` |
| | 3 | DDD tático | `domain-driven-design` |
| | 3b | Segurança e privacidade (se houver dado sensível) | `lgpd` |
| | 4 | Dados | `ddia-systems` |
| | 5 | Produção | `release-it` |
| | 6 | Cliente web ou mobile (se houver) | `high-perf-browser` |
| Qualidade | 0 | Base (git, CI, índice, pendências, portões) | nenhuma |
| | 1 | Hábitos do projeto | `pragmatic-programmer` |
| | 2 | Desenho de módulos | `software-design-philosophy` |
| | 3 | Código limpo | `clean-code` |
| | 4 | Rede de segurança | `working-with-legacy-code` |
| | 5 | Refatoração contínua | `refactoring-patterns` |
| | 6 | Documentação técnica | `technical-documentation` |

Há duas lentes opcionais: `ux-heuristics`, para produtos com telas próprias, e `critico`, para contestar uma
decisão grande.

## Leia mais

- [Como a metodologia funciona](docs/como-funciona.md): o porquê, as peças e o que fica no seu projeto.
- [Exemplo de ponta a ponta](docs/exemplo.md): um encurtador de URL fictício.
- [Como contribuir](docs/contribuir.md).

## Licença e créditos

O pacote usa a licença MIT ([LICENSE](LICENSE)). As lentes da [wondelai/skills](https://github.com/wondelai/skills)
entram sem edição, sob a licença MIT delas, e a lente `lgpd` deriva da `lgpd-brasil` de Eric Bitencourt de
Santana, também MIT. Os detalhes estão em [NOTICE.md](NOTICE.md).
