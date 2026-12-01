# Princípios de trabalho

## Idioma

O idioma é um parâmetro do projeto ([04-adaptacao.md](perfil.md)). O padrão:

- **Português brasileiro** em documentos, ADRs, respostas, descrição dos commits, mensagens de erro e **nomes de domínio**
  (classes, métodos, estados, eventos): `<Entidade>`, `<verboDoNegocio>`, `Status<Entidade>.<ESTADO>`,
  `<Fato>Registrado`.
- **Termos técnicos seguem o padrão de cada tecnologia:** `Service`, `Repository`, `Controller`, `Config`,
  `Port`/`Adapter`, `Exception`, `Test`, propriedades do framework no formato dele, nomes de elementos de
  protocolos externos exatamente como na especificação.
- Mistura esperada: `<Entidade>Repository.buscarPor<Campo>()`, `<Entidade>Controller`.
- Termo do negócio que os usuários falam em outra língua vira palavra do idioma do projeto no código e fica
  registrado no glossário com o termo original.

## Decisão antes de código

- Nenhum esqueleto de código antes das etapas principais (1 a 5). Se já existir um rascunho, ele é **lido**
  nas revisões, mas **não é ajustado**: os achados vão para o documento e para as consequências do ADR.
- Pré-requisitos bloqueantes (credenciais, schemas, contratos) entram nas consequências do ADR-0001.

## Aprovação explícita

- Análise não é decisão. Só o "aprovado" da pessoa responsável transforma proposta em ADR.
- Registrar no documento quem aprovou e quando.
- Um item pode ser aprovado em parte; o restante fica como "recusado" ou "adiado", com motivo.

## Nota honesta

- A nota mede o que está escrito, não a intenção.
- Separar três estados: falha, "passa no papel", "passa medido".
- Nota baixa no início de uma lente nova é normal; o documento diz isso para não parecer retrocesso.

## ADRs

- Um assunto por ADR, numerado em sequência, nunca renumerado.
- ADR aceito não é reescrito: ganha consequências novas ou é substituído.
- O índice de ADRs (`docs/adr/README.md`) é a porta de entrada das decisões. O ADR-0001 guarda a fundação e
  recebe só remissões de uma linha, como qualquer outro ADR.
- Toda decisão aponta para o documento da etapa que a justificou.

## Simplicidade com gatilho

- Começar com o mínimo que atende aos requisitos (ex.: um deploy só, um banco, nenhum componente sem motivo
  concreto).
- Cada coisa deixada de fora ganha um **gatilho mensurável** para revisitar. "Talvez depois" não vale.

## Suposições e perguntas

- Toda suposição aparece marcada como suposição, com o que a confirmaria.
- Perguntas em aberto ficam no fim de cada documento, separadas por destinatário (negócio, fornecedor,
  operação), e são copiadas para o checklist do projeto.
- No código: `SUPOSIÇÃO:` e `PERGUNTA EM ABERTO:` nos comentários.

## Código gerado por LLM

Quando o código for escrito por agente, isso pesa nas escolhas:

- preferir stack com compilador rígido e feedback rápido (tipos fortes, testes rápidos);
- regras de arquitetura verificadas por teste no CI, com a ferramenta da stack (ex.: ArchUnit ou Konsist na
  JVM, NetArchTest no .NET, import-linter no Python, dependency-cruiser no JavaScript), não só por convenção;
- regras críticas (operações irreversíveis, dados sensíveis, idempotência) escritas no arquivo de regras do
  agente em forma de proibição clara;
- testes de contrato com exemplos reais das integrações;
- experimentos de falha e testes de carga são planejados pelo agente e executados por uma pessoa.

## Controle de versão e mensagens de commit

- Documentos e código no mesmo repositório git desde a etapa 0. O estado anterior é commitado antes de editar
  um ADR.
- Mensagens no padrão **Conventional Commits** (`<tipo>(<escopo>): <descrição>`): o tipo segue a especificação
  (`feat`, `fix`, `refactor`, `docs`...); a descrição e o corpo ficam no idioma do projeto; o corpo diz o porquê
  e cita o ADR. Quebra de contrato público leva `!` e o rodapé `BREAKING CHANGE:`.
- A lista de escopos (módulos e tipos de documento) é decidida na etapa 0 e fica no ADR de padrões do projeto.
- Ex.: `docs(adr): cria o ADR-0002 de <tema>`; `refactor(core): extrai <função> de <caso de uso>`.

## Um documento por etapa

Ao fim de cada etapa, um documento autocontido que alguém consiga ler sem a conversa. Ele é o registro;
a conversa não é.
