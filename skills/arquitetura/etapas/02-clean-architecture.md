# Etapa 2: Clean architecture

**Pergunta:** as dependências apontam para dentro e as fronteiras estão no lugar certo?

**Referência:** *Clean Architecture* (Robert C. Martin): regra da dependência, portas e adaptadores, SOLID.

**Lente:** `clean-architecture`

## Questionário de diagnóstico

| # | Pergunta |
| --- | --- |
| 1 | O núcleo compila sem framework, sem banco e sem tipos das integrações? |
| 2 | Toda dependência aponta para o núcleo? |
| 3 | As portas são definidas pelo núcleo e divididas por papel (não uma interface única gigante)? |
| 4 | Há um caso de uso por operação, com nome do negócio? |
| 5 | Tipos, IDs e formatos externos ficam dentro do adaptador? |
| 6 | Só o ponto de composição (ex.: `main`, contêiner de injeção) monta os adaptadores, por uma fábrica pública mínima? |
| 7 | A regra da dependência é verificada por teste automático no CI? |

## O que costuma sair (ADR "portas e casos de uso")

- Portas por papel; o adaptador implementa só o que a integração suporta, sem "não suportado".
- Operações em dois passos quando há cotação (cotar e confirmar, cotação guardada no servidor).
- Porta de transação no núcleo; proibição de transação do framework em volta de chamada externa.
- Módulos (exemplo em portas e adaptadores; os nomes seguem a convenção da stack): núcleo, um adaptador por
  integração, um adaptador de persistência, utilidades comuns aos adaptadores e a aplicação que compõe tudo.
- Visibilidade mínima nos adaptadores; teste de arquitetura no CI com a ferramenta da stack (ArchUnit,
  Konsist, NetArchTest, import-linter, dependency-cruiser).
- Suíte de contrato por porta, que todo adaptador roda.

## Armadilhas

- Cerimônia sem ganho: Interactor, Presenter e portas de entrada para um controller que só chama o caso de uso.
- Uma porta única por integração que obriga cada adaptador novo a fingir que suporta tudo.
