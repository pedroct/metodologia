<!--
Seções que o fluxo de qualidade acrescenta ao arquivo de regras do agente (CLAUDE.md, AGENTS.md ou equivalente).
Uma seção por etapa. Cada regra no imperativo, com a âncora do ADR. O porquê fica no ADR.
-->

## Hábitos do projeto (ADR-00NN)

- Toda mudança começa e termina com o CI verde. ADR-00NN §n
- A primeira entrega é a bala traçante: <fatia>. Nada fora dela antes do portão. ADR-00NN §n
- Cada fato mora num lugar só; aponte para ele em vez de repetir. ADR-00NN §n
- Suposições e perguntas no código: `SUPOSIÇÃO: P-NN` e `PERGUNTA EM ABERTO: P-NN`. ADR-00NN §n

## Desenho de módulos (ADR-00NN)

- Antes de criar um módulo, escreva a frase dele e a decisão que ele esconde no mapa de módulos. ADR-00NN §n
- Comentário de interface antes do corpo. ADR-00NN §n
- <decisões com dono: quem decide nova tentativa, transação, idempotência>. ADR-00NN §n

## Padrões de código (ADR-00NN)

- Funções até <N> linhas; exceções só na lista do ADR. ADR-00NN §n
- Siga o catálogo de assinaturas; mudar uma assinatura atualiza o anexo no mesmo commit. ADR-00NN §n
- <regras de nomes, erros e testes>. ADR-00NN §n

## Rede de segurança (ADR-00NN)

- Antes de mudar código sem teste, escreva o teste de caracterização e veja-o falhar pela asserção. ADR-00NN §n
- Resposta gravada de terceiro só com procedência. ADR-00NN §n

## Refatoração (ADR-00NN)

- Um commit é estrutura (`refactor:`) ou comportamento (`feat:`/`fix:`), nunca os dois. ADR-00NN §n
- Verde, um passo, verde, commit. No vermelho, pare e reverta. ADR-00NN §n
- Rodapé `Cheiro: <nome do catálogo>` em todo `refactor:`. ADR-00NN §n

## Documentação (ADR-00NN)

- Documento novo segue o guia de estilo e entra no índice. ADR-00NN §n
- Nada de "atual", "hoje" ou "ainda" em ADR ou guia; estado vai para `docs/pendencias.md`. ADR-00NN §n
- Rode `<verificador de documentos>` antes do commit. ADR-00NN §n
