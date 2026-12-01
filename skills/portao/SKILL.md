---
name: portao
description: Confere se uma fatia de código está pronta, rodando os verificadores e os portões aprovados nos ADRs do projeto e anotando o resultado no registro de portões. Use quando o usuário disser que uma fatia, versão ou entrega "está pronta", pedir para "passar no portão", "rodar os portões" ou conferir o registro de portões de um projeto que segue a metodologia de qualidade de código.
---

# Portão de uma fatia

O código de uma fatia só é dado como pronto quando passa em todos os portões aprovados. Esta skill confere e
registra; ela **não corrige** nada.

## Antes de começar

1. Leia `docs/registro-portoes.md` do projeto. A tabela "Portões definidos" diz cada portão, o ADR de origem, o
   que precisa ser verdade e como se confere. Se o registro não existir, diga que o projeto ainda não passou pela
   etapa 0 do fluxo de qualidade (skill `qualidade-codigo`) e pare.
2. Confirme com o usuário qual é a fatia ou versão (nome e commit, `git rev-parse --short HEAD`).
3. Rode `git status`. Se houver mudanças não commitadas, diga que o portão vai conferir a árvore com essas
   mudanças e anote "árvore com mudanças não commitadas" na evidência de cada portão.

## Passos

1. **Verificadores automáticos.** Rode os comandos que o registro e o arquivo de regras do agente indicam
   (build, testes, linters, teste de arquitetura, `scripts/verificar-docs.sh`, verificador de commits). Guarde a
   saída longa num arquivo e leia o fim; anote o comando e a linha de resultado.
2. **Portões de revisão.** Para cada portão conferido por uma pessoa (revisão de nomes, de profundidade,
   relatório de refatorações, ensaio cronometrado), faça a parte que dá para fazer lendo o código e os
   relatórios, e diga o que só a pessoa responsável pode atestar. Não marque como aprovado o que você não
   conferiu.
3. **Registro.** Acrescente uma linha por portão em "Execuções": data, fatia ou versão, portão, Aprovado ou
   Reprovado, responsável (quem conferiu; você só quando foi verificação automática que você rodou) e evidência
   (comando e resultado, commit, link).
4. **Commit só do registro**, pelo caminho, sem levar outras mudanças:
   `git commit -m "docs(portoes): registra os portões da fatia <nome>" -- docs/registro-portoes.md`.

## Proibido

- Corrigir código, teste ou configuração para fazer um portão passar.
- Afrouxar, pular ou reescrever um portão aprovado. Mudar um portão é decisão nova: passa pela etapa e pelo
  `registrar-etapa`.
- Marcar Aprovado sem evidência.

## Ao terminar

Diga quais portões passaram e quais reprovaram, com o motivo de cada reprovação em uma linha e o que precisaria
mudar. Se tudo passou, diga que a fatia está pronta pelos portões aprovados.
