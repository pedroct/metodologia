# Adaptação a cada projeto

A metodologia serve para qualquer projeto de software. O que muda de um projeto para outro é **quais etapas
se aplicam** e **com que profundidade**. Essa escolha é feita no início da etapa 0 e registrada no ADR-0001 e
no [checklist](checklist.md).

## Parâmetros do projeto

Defina antes de começar:

| Parâmetro | Padrão | Exemplos de variação |
| --- | --- | --- |
| Idioma dos documentos e do domínio | Português brasileiro; termos técnicos no padrão de cada tecnologia | Inglês em tudo (equipe internacional), domínio em português e código em inglês |
| Arquivo de regras do agente | `CLAUDE.md` | `AGENTS.md`, `.cursorrules`, `CONTRIBUTING.md` (sem agente) |
| Quem escreve o código | Agente LLM com revisão humana | Equipe humana; misto |
| Quem aprova as etapas | A pessoa responsável pela arquitetura | Comitê, cliente, líder técnico |
| Formato das mensagens de commit | Conventional Commits, tipo no padrão e descrição no idioma do projeto | Formato da equipe ou da empresa, desde que verificável |
| Onde ficam os documentos | `docs/adr`, `docs/guia`, `docs/revisoes` | Wiki, repositório separado de documentação |

## Perfil do projeto

Marque o que vale para o projeto. Cada marca liga ou reforça etapas.

| Característica | Efeito |
| --- | --- |
| Regras de negócio ricas (estados, prazos, invariantes) | DDD completo (0 e 3) |
| Domínio simples, quase só cadastro e consulta | DDD estratégico leve (glossário e contextos); DDD tático pode ser pulado |
| Dados pessoais, de pagamento, de saúde ou outra exigência regulatória | Etapa 3b obrigatória |
| Integrações externas (APIs de terceiros, filas, webhooks) | System design, clean architecture e produção com peso maior |
| Estado persistente próprio (banco, arquivos, eventos) | Etapa 4 completa |
| Sem estado próprio (proxy, função sem banco) | Etapa 4 leve: só tempos limite, novas tentativas e fonte de verdade |
| Vai rodar como serviço em produção | Etapa 5 completa |
| Biblioteca, SDK ou CLI (não roda como serviço) | Etapa 5 trocada por compatibilidade, versionamento e tratamento de erro |
| Interface web, PWA ou tempo real | Etapa 6 |
| App mobile | Etapa 6 com foco em rede móvel, consumo de bateria e modo offline |
| Grande volume de dados ou processamento em lote | Etapa 4 com peso maior; avaliar separar uma etapa de pipeline de dados |

## Perfis comuns

| Tipo de projeto | 0 | 1 | 2 | 3 | 3b | 4 | 5 | 6 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| API ou serviço transacional | ● | ● | ● | ● | ◐ | ● | ● | — |
| Produto web com front e back | ● | ● | ● | ● | ◐ | ● | ● | ● |
| App mobile com back próprio | ● | ● | ● | ● | ◐ | ● | ● | ● |
| Pipeline ou plataforma de dados | ● | ● | ◐ | ◐ | ◐ | ● | ● | — |
| Integração entre sistemas (ETL, barramento) | ● | ● | ● | ◐ | ◐ | ● | ● | — |
| Biblioteca ou SDK | ◐ | ◐ | ● | ◐ | — | — | ◐ | — |
| Ferramenta interna simples (CRUD) | ◐ | ◐ | ◐ | — | ◐ | ◐ | ◐ | ◐ |

● completa · ◐ leve ou condicional · — pular

## Etapa leve

Uma etapa leve segue o mesmo [ritual](../SKILL.md), mais curto:

- aplica só o questionário e registra a nota no documento da etapa, numa página;
- se todas as linhas passam ou não se aplicam, não cria ADR novo: basta a seção de revisão no ADR-0001;
- se alguma linha falha, a etapa vira completa para aquela linha.

Linha que não se aplica ao projeto fica marcada como "n/a" com o motivo e sai do total da nota.

## Ajustar as etapas

- **Trocar a referência:** se outro livro ou norma servir melhor à lente (ex.: *Building Microservices* para
  um sistema distribuído, *Fundamentals of Data Engineering* para um pipeline), troque na ficha da etapa e
  mantenha o ritual.
- **Acrescentar etapas:** crie uma ficha nova em [etapas/](../etapas/) com pergunta, questionário, saídas e
  armadilhas, e encaixe-a pela regra da ordem: ela vem depois das etapas que decidem o que ela precisa e
  antes das que dependem dela.
- **Trocar as skills:** as skills citadas são as que existem hoje na conta. Use equivalentes quando elas
  mudarem. Se a descrição de uma skill citar outro projeto, diga no prompt qual é o contexto.
