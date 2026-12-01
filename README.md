# metodologia

Arquitetura e qualidade de código em etapas de revisão, como skills para o Claude Code e outros agentes.

Cada etapa olha o seu projeto por uma lente (*Clean Architecture*, *Domain-Driven Design*, *Designing
Data-Intensive Applications*, *Release It!*, *Clean Code*, *Refactoring*…), dá uma nota por um questionário
fixo, propõe ajustes e **para para você aprovar**. Só o que você aprova vira ADR e regra para o agente de código.
O estado fica nos arquivos do projeto, então dá para parar e retomar em outra sessão.

## Instalar

**Como plugin do Claude Code** (recomendado):

```
/plugin marketplace add pedroct/metodologia
/plugin install metodologia@metodologia
```

As skills aparecem como `/metodologia:arquitetura`, `/metodologia:qualidade-codigo` e assim por diante.

**Como skills avulsas** (Claude Code, Codex e outros agentes que leem `SKILL.md`):

```bash
npx skills add pedroct/metodologia
```

Instale o repositório inteiro: as skills se referem umas às outras, e instalar uma só não funciona. Se você já
tem alguma das lentes instalada (por exemplo, `clean-code` da wondelai), ela é substituída pela versão congelada
deste pacote.

## Primeiro uso

Abra o agente na pasta do projeto e diga o que quer, com as suas palavras. Bastam frases como:

| Você diz | O que acontece |
| --- | --- |
| "Começa a arquitetura deste projeto" | Propõe o perfil (quais etapas, completas ou leves), cria `docs/checklist-arquitetura.md` e para |
| "Aprovado" | Segue para a etapa seguinte, ou registra a etapa aprovada (ADR, índice, regras do agente, commit) |
| "Aprovado os itens 1 a 4; o 5 fica adiado porque ainda não há carga" | Registra só 1 a 4 e marca o 5 como adiado, com o motivo |
| "Próxima etapa" | Lê o checklist e faz a primeira etapa ainda não aprovada |
| "Começa a revisão de qualidade de código" | Mesmo ritual, depois da arquitetura |
| "A fatia de cadastro está pronta para o portão" | Roda os verificadores, confere os portões e registra o resultado |

Antes do "aprovado", o agente não altera ADR, regras nem código, mesmo que você peça para adiantar.

## As etapas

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
| Qualidade | 0 | Base (git, CI, índice, pendências, portões) | — |
| | 1 | Hábitos do projeto | `pragmatic-programmer` |
| | 2 | Desenho de módulos | `software-design-philosophy` |
| | 3 | Código limpo | `clean-code` |
| | 4 | Rede de segurança | `working-with-legacy-code` |
| | 5 | Refatoração contínua | `refactoring-patterns` |
| | 6 | Documentação técnica | `technical-documentation` |

Opcionais: `ux-heuristics` (produto com telas próprias) e `critico` (contestar uma decisão grande).

## Leia mais

- [Como a metodologia funciona](docs/como-funciona.md): o porquê, as peças e o que fica no seu projeto.
- [Exemplo de ponta a ponta](docs/exemplo.md): um encurtador de URL fictício.
- [Como contribuir](docs/contribuir.md).

## Licença e créditos

MIT ([LICENSE](LICENSE)). As lentes da [wondelai/skills](https://github.com/wondelai/skills) entram sem edição,
sob a licença MIT delas; a lente `lgpd` deriva da `lgpd-brasil` de Eric Bitencourt de Santana (MIT). Detalhes em
[NOTICE.md](NOTICE.md).
