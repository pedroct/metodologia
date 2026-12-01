# Etapa 3: DDD tático

**Pergunta:** o modelo protege as próprias regras?

**Referência:** *Domain-Driven Design* (Eric Evans), parte tática: agregados, entidades, objetos de valor,
eventos de domínio, repositórios, fábricas. A parte estratégica (linguagem, subdomínios, contextos) já foi
feita na [etapa 0](00-fundacao.md); aqui ela só é conferida.

**Lente:** `domain-driven-design`

Use a lente na parte tática.

## Questionário de diagnóstico (7 linhas + 3 de profundidade)

As linhas marcadas com (E) foram decididas na etapa 0. Se falharem aqui, alguma etapa intermediária desviou
do glossário ou dos contextos: corrija o desvio, não o glossário.

| # | Pergunta |
| --- | --- |
| 1 | (E) Um especialista do negócio lê os nomes das classes e entende? |
| 2 | (E) As fronteiras dos contextos estão explícitas (pacotes ou módulos verificados por teste)? |
| 3 | Os agregados são pequenos e se referenciam por ID? |
| 4 | Os objetos de domínio têm comportamento (métodos com intenção, não setters ou `transicionar(x)`)? |
| 5 | Eventos de domínio com nome e consumidor ligam os agregados? |
| 6 | Toda integração externa tem camada anticorrupção? |
| 7 | (E) O subdomínio principal foi identificado? |
| P1 | O núcleo é rico onde o negócio se diferencia? |
| P2 | As invariantes moram nos agregados, não nos casos de uso? |
| P3 | A linguagem é a mesma na conversa, no código e nos testes? |

## O que costuma sair (ADR "modelo de domínio")

- Agregados por contexto, com construtor privado, fábrica, `versao` e métodos de intenção.
- Invariantes de cada agregado e onde cada uma é garantida; exceções conscientes registradas.
- Objetos de valor no lugar de `String` solto (identificadores, documentos, dinheiro).
- Eventos no passado, gravados na outbox; "evento novo só com consumidor".
- Variações por integração em uma política (`Politica<Integracao>`), não em `if` no núcleo nem em `enum`.
- Repositório por agregado.
- Ajustes no glossário, se surgirem termos novos (com nova pergunta aos especialistas).

## Armadilhas

- Modelo anêmico: estado com getters e setters e regra no caso de uso.
- Agregado grande "para garantir consistência", que vira gargalo de concorrência na etapa de dados.
