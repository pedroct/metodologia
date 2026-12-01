# Etapa 5: Produção (Release It!)

**Pergunta:** o sistema sobrevive a dependências lentas, deploys e incidentes?

**Referência:** *Release It!* (Michael T. Nygard): pontos de integração, anti-padrões de estabilidade,
tempos limite, disjuntores, bulkheads, deploy, observabilidade.

**Lente:** `release-it`

## Questionário de diagnóstico

| # | Pergunta |
| --- | --- |
| 1 | Toda chamada de saída tem tempo limite (conexão, leitura, pool, prazo total)? |
| 2 | Há disjuntores nas dependências críticas? |
| 3 | Os recursos estão isolados por dependência (bulkheads, pools, cotas)? |
| 4 | Dá para publicar sem parada e sem quebrar operações em andamento? |
| 5 | Os health checks separam vivo, pronto e dependências? |
| 6 | Logs, métricas e traces estão correlacionados, inclusive através de filas e jobs? |
| 7 | Houve teste de carga além do pico? |
| 8 | Há experimentos de falha? |

As linhas 7 e 8 só passam executando, em ambiente descartável e pelo operador.

## O que costuma sair (ADR "estabilidade e operação")

- Tabela de pontos de integração com o anti-padrão que cada um permite e a proteção.
- Um cliente HTTP por classe de chamada, com tempos próprios; prazo total por requisição.
- Disjuntores por dependência e classe; o que conta como falha; parâmetros iniciais.
- Falhar rápido antes de iniciar operações irreversíveis; "na dúvida, indeterminado".
- Orçamento de novas tentativas, só em leitura; renovação de credenciais em segundo plano.
- Bulkheads e cota reservada para o fluxo mais crítico para o negócio.
- Desligamento ordenado, trava por job, migração como passo separado, chaves de release (inclusive de emergência).
- Health checks em três níveis; a dependência externa nunca derruba a prontidão.
- Campos de log padrão, propagação de trace pela outbox, métricas, SLOs e alertas por sintoma.
- Plano de teste de carga contra simulador e lista de experimentos de falha.
- Achados no rascunho de código, se houver.

## Armadilhas

- Um tempo limite único para tudo.
- Health check que derruba o sistema quando um fornecedor cai.
- Teste de carga contra o ambiente do fornecedor.
