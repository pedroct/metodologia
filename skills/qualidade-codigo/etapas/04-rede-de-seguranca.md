# Etapa 4: Rede de segurança (Working Effectively with Legacy Code)

**Pergunta:** dá para mudar o código sabendo o que a mudança afeta?

**Referência:** *Working Effectively with Legacy Code* (Michael C. Feathers): algoritmo de mudança, costuras e
pontos de habilitação, testes de caracterização, golden master, broto e embrulho, quebra de dependência, esboço de
efeitos e pontos de estrangulamento. Código legado é código sem teste, inclusive o que ainda vai ser escrito.

**Lente:** `working-with-legacy-code`

**Quando:** sempre. Com código em produção, é a etapa mais importante. Sem código ainda, fica leve e se concentra
nas integrações externas e em "o código novo não virar legado".

## Questionário de diagnóstico

| # | Pergunta |
| --- | --- |
| 1 | Há testes cobrindo o ponto de mudança antes de editar? |
| 2 | Dá para construir cada classe num harness de teste sem cirurgia? |
| 3 | O teste consegue perceber o efeito da mudança (inclusive o que sai para terceiros)? |
| 4 | Cada commit é só de comportamento ou só de estrutura? |
| 5 | Sabemos tudo o que a mudança pode afetar (pontos de estrangulamento declarados)? |
| 6 | As asserções afirmam comportamento observado, não suposto? |
| 7 | A costura escolhida é a mais barata? |
| 8 | O código fica mais coberto depois de cada mudança (cobertura de asserção, não só de linha)? |

## O que costuma sair (ADR "código legado e integrações externas")

- Decisão "reescrever uma vez ou refatorar", com motivo, e a ponte de conhecimento do código antigo para testes
  (anexo de portabilidade: o que tem teste, o que não tem e que decisão cada comportamento recebeu).
- **Integrações como legado:** suíte de caracterização, respostas gravadas com procedência (quem, quando, onde),
  aviso de deriva quando o terceiro muda.
- Pontos de estrangulamento com golden master.
- Costuras declaradas e protegidas por teste de arquitetura.
- "Vermelho por asserção": todo teste novo é visto falhar pelo motivo certo; teste de mutação onde couber.
- Regras para o código novo não virar legado.
- **Portão:** relatório de portabilidade e caracterização revisado.

## Armadilhas

- Asserções copiadas da documentação do terceiro, nunca observadas.
- Contar a ponte de testes uma vez e não conferir de novo antes da reescrita.
