# O fluxo: etapas, ordem e porquê

```mermaid
flowchart LR
    A[Arquitetura aprovada] --> E0[0. Base<br/>git, CI, índice de ADRs]
    E0 --> E1[1. Hábitos do projeto<br/>Pragmatic Programmer]
    E1 --> E2[2. Desenho de módulos<br/>Philosophy of Software Design]
    E2 --> E3[3. Código limpo<br/>Clean Code]
    E3 --> E4[4. Rede de segurança<br/>Legacy Code]
    E4 --> E5[5. Refatoração contínua<br/>Refactoring]
    E5 --> E6[6. Documentação técnica]
    E6 --> C[Código, medido nos portões]
```

| # | Etapa | Pergunta que ela responde | Referência | Skill | Saída típica |
| --- | --- | --- | --- | --- | --- |
| 0 | Base | Onde o código e as regras vão morar e como serão verificados? | — | — | Repositório, CI mínimo, índice de ADRs, inventário de pendências, registro de portões |
| 1 | Hábitos do projeto | O projeto tem controle de versão, uma fatia de ponta a ponta, fonte única do conhecimento e decisões reversíveis? | *The Pragmatic Programmer* (Hunt e Thomas) | `pragmatic-programmer` | ADR de práticas pragmáticas, portão da primeira fatia |
| 2 | Desenho de módulos | Os módulos são profundos, escondem decisões e têm interfaces simples? | *A Philosophy of Software Design* (Ousterhout) | `software-design-philosophy` | ADR de desenho de módulos, mapa de módulos |
| 3 | Código limpo | Nomes, funções, erros e testes deixam o código legível sem ler o corpo? | *Clean Code* (Robert C. Martin) | `clean-code` | ADR de padrões de código, catálogo de assinaturas, verificação automática |
| 4 | Rede de segurança | Dá para mudar o código sabendo o que a mudança afeta? | *Working Effectively with Legacy Code* (Feathers) | `working-with-legacy-code` | ADR de testes de caracterização, costuras e integrações externas |
| 5 | Refatoração contínua | Como o código muda sem degradar? | *Refactoring* (Fowler) | `refactoring-patterns` | ADR de refatoração: catálogo de cheiros, ciclo, commits |
| 6 | Documentação técnica | Quem chega acha o que precisa e sabe qual documento vale? | *Google Developer Documentation Style Guide* | `technical-documentation` | ADR de documentação, guia de estilo, verificador de documentos |

Fichas detalhadas em [etapas/](../etapas/).

## Por que esta ordem

A regra é a mesma da arquitetura: **cada etapa decide algo que a seguinte toma como dado**, e o mais largo vem
antes do mais fino. A ordem praticada no projeto de onde a metodologia saiu foi outra (Clean Code, Pragmatic,
Refactoring, Philosophy, Legacy, Documentação), e três etapas tiveram de corrigir decisões das anteriores. A ordem
acima evita esse retrabalho.

1. **Base primeiro.** Sem repositório, CI e um lugar para pendências e portões, as regras das etapas não têm onde
   morar nem quem as verifique. É pouco trabalho e destrava todo o resto.
2. **Hábitos do projeto (Pragmatic) antes de olhar código.** Controle de versão, bala traçante (uma fatia fina de
   ponta a ponta), fonte única do conhecimento, reversibilidade e estimativa são condições para medir qualquer nota
   das etapas seguintes. Quando esta etapa vem depois, ela descobre que não havia nem histórico para reverter.
3. **Desenho de módulos antes de código limpo.** A profundidade dos módulos e a forma das interfaces decidem quais
   funções existem. Revisar nomes e tamanho de funções antes disso é revisar assinaturas que vão mudar. (Na prática,
   a revisão de profundidade feita depois do Clean Code reescreveu o catálogo de assinaturas e precisou separar "limite
   de linhas vale para funções; profundidade vale para módulos".)
4. **Código limpo depois do desenho.** Com módulos e interfaces fixados, os nomes, o tamanho das funções, o
   tratamento de erros e os testes ganham regras e verificadores estáveis. O catálogo de assinaturas do primeiro
   fluxo sai aqui.
5. **Rede de segurança antes de refatorar.** Refatorar exige testes que percebam a mudança. Esta etapa prende o
   comportamento de que alguém depende (código existente, protótipo, integrações externas) com testes de
   caracterização, golden masters e costuras. Quando vem depois da refatoração, ela encontra a ponte de testes
   incompleta e com contagens erradas.
6. **Refatoração contínua depois da rede.** Com a rede no lugar, o ciclo verde, um passo, verde, commit é seguro:
   catálogo de cheiros, dois chapéus (estrutura ou comportamento, nunca os dois no mesmo commit), quando refatorar e
   quando não.
7. **Documentação técnica por último, com uma base no início.** A revisão completa olha o conjunto que as etapas
   produziram (porta de entrada, tipos de documento, fonte única, estilo). Mas o índice de ADRs, o inventário de
   pendências e a regra de atemporalidade entram já na etapa 0, porque cada etapa cria documentos.

## Ligação com a arquitetura

- Os ADRs continuam a numeração da arquitetura (se ela terminou no ADR-0007, a primeira etapa de qualidade gera o
  ADR-0008).
- Uma etapa de qualidade pode alterar uma decisão de arquitetura. Ela não reescreve o ADR antigo: deixa uma remissão
  nas consequências dele ("Alterado pelo ADR-00NN §n: ...").
- O arquivo de regras do agente ganha uma seção por etapa, como na arquitetura.
