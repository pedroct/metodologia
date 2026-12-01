# Princípios de trabalho

Valem os [princípios da arquitetura](../../arquitetura/referencias/principios.md) (idioma, aprovação explícita,
nota honesta, ADRs, controle de versão e Conventional Commits). Este fluxo acrescenta os seguintes.

## Verificação antes de disciplina

- Regra que depende só de memória não sobrevive a sessões de agente nem a troca de pessoas. Toda regra tem
  verificador ([ritual](../SKILL.md), seção 2).
- Os verificadores entram no CI desde o primeiro commit de código, com a configuração mais rígida que o código novo
  aguenta (avisos como erro, por exemplo). Afrouxar depois é decisão registrada.

## Papel e medida

- "Passa no papel" significa regra aprovada com verificador definido. "Passa medido" significa código real
  aprovado no portão.
- Nota projetada no papel é promessa; só a medida conta como entregue.

## Código existente é lido, não ajustado

- Durante as etapas, o protótipo ou o código existente é **lido** para achar exemplos e lições, mas não é alterado.
  Os achados viram propostas e tarefas.
- Decidir entre reescrever e refatorar é explícito, com motivo (ver as etapas [4](../etapas/04-rede-de-seguranca.md) e
  [5](../etapas/05-refatoracao.md)). Código com usuário ou em produção se refatora; protótipo sem usuário pode ser
  reescrito uma vez, levando o conhecimento dele em testes.

## Dois chapéus

- Um commit muda estrutura (refatoração) ou comportamento (funcionalidade, correção), nunca os dois.
- O tipo do Conventional Commit mostra o chapéu: `refactor:` para estrutura; `feat:` e `fix:` para comportamento.

## Integrações externas são legado

- Todo sistema de terceiros tem comportamento de que dependemos e que ninguém escreveu para nós. Ele é tratado como
  código legado: caracterizado, com respostas gravadas com procedência e aviso de deriva.

## Fonte única do conhecimento

- Cada fato (regra, número, prazo, estado) mora em um só lugar; os outros apontam para ele.
- Perguntas e suposições abertas moram no [inventário de pendências](../../registrar-etapa/modelos/pendencias.md), com identificador; os
  ADRs citam o identificador.
- Documentos normativos são atemporais: nada de "atual", "hoje" ou "ainda" num ADR ou guia. Estado que muda fica no
  inventário, com data.

## Profundidade e tamanho são coisas diferentes

- Limite de linhas vale para funções; profundidade vale para módulos. Um módulo profundo pode ter muitas funções
  pequenas atrás de uma interface simples.
