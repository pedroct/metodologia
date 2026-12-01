# Etapa 4: Dados (DDIA)

**Pergunta:** os dados aguentam concorrência, falha e evolução?

**Referência:** *Designing Data-Intensive Applications* (Martin Kleppmann): modelo, transações, isolamento,
filas, dados derivados, falhas.

**Lente:** `ddia-systems`

## Questionário de diagnóstico

| # | Pergunta |
| --- | --- |
| 1 | Dá para explicar por que este banco? |
| 2 | Sabemos o nível de isolamento padrão e as anomalias que ele permite nas nossas regras? |
| 3 | Durabilidade, backup, RPO e RTO foram escolhidos? |
| 4 | O sistema aguenta disputa na mesma linha ou chave (vários escritores)? |
| 5 | Está escrito o que é registro (fonte de verdade) e o que é derivado ou réplica? |
| 6 | Tempos limite e novas tentativas estão ajustados por chamada? |
| 7 | A recuperação foi ensaiada? |

As linhas 6 e 7 normalmente só passam medindo.

## O que costuma sair (ADR "camada de dados")

- Fonte de verdade de cada dado; sincronização e tratamento de divergência das réplicas.
- Tabelas e restrições (únicos, índices parciais) que implementam as invariantes do DDD.
- Isolamento escolhido e uma regra de trava simples (ex.: "o agregado raiz é a trava": travar a linha da raiz
  no início de toda transação dele).
- Publicação confiável de eventos (ex.: outbox na mesma transação), consumidores idempotentes.
- Jobs de reconciliação para operações órfãs.
- Tempos limite por chamada; escrita externa sem nova tentativa automática.
- Durabilidade da escrita, backup com recuperação a um ponto no tempo, RPO e RTO, ensaio de restauração.
- Evolução: dados opacos com campo de formato, eventos versionados, migrações em expandir e contrair.
- Retenção por tabela e privacidade (dados pessoais fora de filas e logs).
- Tabela "fora por ora / revisitar quando".

## Armadilhas

- *Serializable* em tudo para não pensar; ou *read committed* sem listar as anomalias.
- Tratar a própria cópia como verdade quando o fornecedor é a fonte.
