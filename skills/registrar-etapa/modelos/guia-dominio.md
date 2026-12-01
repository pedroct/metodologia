<!--
Modelo do guia de domínio e das integrações. Vira docs/guia/README.md e um arquivo por tema.
Organiza a documentação externa na ordem de uso; não a copia. A cópia bruta das fontes fica em docs/<fonte>/.
-->

# Guia <Projeto>: <domínio ou integração principal>

Documentação interna de <o quê>. Resume e organiza as fontes oficiais pela ordem em que usamos.
Em caso de dúvida, vale a fonte oficial, com cópia local em [docs/<fonte>/](../<fonte>/).

| # | Documento | Para quê |
| --- | --- | --- |
| 1 | [Conceitos](01-conceitos.md) | Entidades e estados do domínio, como a integração os chama |
| 2 | [Acesso](02-acesso.md) | Autenticação, cabeçalhos, erros, contato do suporte |
| 3 | [Fluxos](03-fluxos.md) | Sequência de chamadas de cada caso de uso |
| 4 | [Mensagens](04-mensagens.md) | Referência por operação: o que enviar e de onde vem cada ID |
| 5 | [Schemas e validação](05-schemas.md) | Contratos formais e como validar localmente |
| 6 | [Problemas conhecidos](06-problemas-conhecidos.md) | Erros na documentação oficial e perguntas em aberto |
| 7 | [Regras locais](07-regras-locais.md) | Regras do país ou do setor (impostos, documentos, normas) |
| 8 | [Escopo](08-escopo.md) | O que a integração oferece, limites, prazos |
| — | [exemplos/](exemplos/) | Mensagens prontas para teste manual |

## Status

<O que já foi validado de verdade e o que não. Tudo que não foi testado está marcado como *confirmar*.>

## Fontes

| Fonte | Peso |
| --- | --- |
| <Fonte oficial, data da captura> | Principal |
| <Planilha, coleção de testes> | <...> |
| <Fonte de terceiros> | Só conceitos gerais |

## Como usar os exemplos

<Comando ou script que envia um exemplo, e como substituir variáveis.>
