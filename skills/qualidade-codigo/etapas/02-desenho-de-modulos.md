# Etapa 2: Desenho de módulos (A Philosophy of Software Design)

**Pergunta:** os módulos são profundos, escondem decisões e têm interfaces mais simples que a implementação?

**Referência:** *A Philosophy of Software Design* (John Ousterhout, 2ª edição): complexidade e suas causas,
módulos profundos e rasos, ocultação e vazamento de informação, interfaces "um pouco gerais", comentários como
desenho, programação estratégica.

**Lente:** `software-design-philosophy`

## Questionário de diagnóstico

| # | Pergunta |
| --- | --- |
| 1 | Cada módulo cabe numa frase? |
| 2 | As interfaces são mais simples que as implementações? |
| 3 | Dá para mudar uma implementação sem mexer em quem chama? |
| 4 | Os comentários de interface descrevem a abstração (e são verificados)? |
| 5 | A discussão de desenho faz parte da revisão de código? |
| 6 | Cada módulo esconde uma decisão importante (e toda decisão importante tem dono)? |
| 7 | Uma pessoa nova entende as fronteiras sem ler as implementações? |
| 8 | Há tempo reservado (10% a 20%) para melhorar o desenho? |

## O que costuma sair (ADR "desenho de módulos")

- Lista de achados de vazamento e decomposição temporal (a mesma decisão espalhada por vários passos ou camadas).
- Módulos novos ou fundidos para dar dono a decisões sem dono (protocolos, idempotência, transação, nova tentativa).
- Interfaces revistas; módulos que só repassam eliminados ou com responsabilidade real.
- Comentários de interface escritos antes do código, com verificador.
- **Mapa de módulos** (anexo): frase, decisão escondida, interface.
- **Revisão de profundidade no portão** (anexo com as perguntas).

## Armadilhas

- Confundir profundidade com tamanho: o limite de linhas é das funções (etapa 3), não dos módulos.
- Generalizar demais: a interface é "um pouco geral", não um framework.
