# Etapa 5: Refatoração contínua (Refactoring)

**Pergunta:** como o código muda sem degradar?

**Referência:** *Refactoring* (Martin Fowler, 2ª edição): cheiros de código como gatilho, composição de métodos,
mover responsabilidades, organizar dados, simplificar condicionais, fluxo seguro de refatoração.

**Lente:** `refactoring-patterns`

## Questionário de diagnóstico

| # | Pergunta |
| --- | --- |
| 1 | Os testes passam antes de começar? |
| 2 | Dá para nomear o cheiro que se está corrigindo? |
| 3 | Cada método tem até cerca de 10 linhas no núcleo (com exceções listadas)? |
| 4 | Cada classe tem um só motivo para mudar? |
| 5 | Não há blocos duplicados? |
| 6 | As condicionais usam polimorfismo ou tabela onde cabe? |
| 7 | Há commit depois de cada passo? |
| 8 | O código ficou mais fácil de ler depois da mudança, e alguém conferiu? |

## O que costuma sair (ADR "refatoração contínua")

- **Catálogo de cheiros do projeto** (anexo): cheiro, como aparece aqui, refatoração indicada, verificador.
- **Ciclo:** verde, um passo, verde, commit; "não melhorou, reverte".
- **Dois chapéus** em commits com tipo (`refactor:` só estrutura), com o cheiro no rodapé do commit
  (ex.: `Cheiro: Função longa`), e verificador de commits.
- Regras para sessões de agente (passos pequenos, um cheiro por commit, parar no vermelho).
- Quando refatorar (preparatória, de compreensão, catador de lixo) e quando não.
- Mudanças grandes sem reescrever (ramificação por abstração, estrangulamento).
- Refatoração e desempenho: medir antes de otimizar.
- **Portão:** relatório de refatorações da fatia revisado.

## Armadilhas

- Refatorar sem a rede da etapa 4.
- Misturar refatoração e funcionalidade no mesmo commit "porque era pequeno".
