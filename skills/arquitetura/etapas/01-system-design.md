# Etapa 1: System design

**Pergunta:** o desenho atende aos requisitos, à carga e aos riscos principais?

**Lente:** `system-design`

## Entradas

ADR-0001, guia de domínio, documentação das integrações e, se existir, o rascunho de código.

## Questionário de diagnóstico

| # | Pergunta |
| --- | --- |
| 1 | Os requisitos funcionais e não funcionais têm alvos numéricos (disponibilidade, latência, carga)? |
| 2 | Existe uma estimativa de carga, mesmo marcada como suposição? |
| 3 | O requisito que manda no desenho está escrito? |
| 4 | Dados sensíveis estão fora do sistema quando isso é possível (tokenização, cofre, terceiros)? |
| 5 | Operações críticas (irreversíveis ou caras) são idempotentes e têm estado para "não sei o resultado"? |
| 6 | O trabalho assíncrono e os eventos que chegam de fora têm caminho definido (fila, agendador, inbox)? |
| 7 | Cada componente de infraestrutura (cache, fila, réplica) tem um motivo concreto para existir agora? |
| 8 | Os trade-offs têm gatilho para revisitar? |

## O que costuma sair

- Tabela de requisitos e alvos; estimativa de carga.
- Diagrama de visão geral.
- Ajustes que mudam o desenho inteiro: tirar um dado sensível do sistema, operações críticas idempotentes e
  com estados explícitos, remover infraestrutura sem motivo, caminho único para eventos externos.
- Decisões grandes e isoladas viram ADR próprio (ex.: "dado X via fornecedor Y"); o resto vira remissão no
  ADR-0001.
- Comparação de fornecedores quando houver compra (com recomendação e segunda opção).

## Armadilhas

- Desenhar para escala que não existe. Uma instância e um banco básico costumam bastar no início.
- Esquecer o limite que chega primeiro, que muitas vezes é a cota de um fornecedor, não a CPU.
