# Etapa 3: Código limpo (Clean Code)

**Pergunta:** dá para entender o código pelos nomes e pelas assinaturas, e ele falha de forma clara?

**Referência:** *Clean Code* (Robert C. Martin): nomes, funções, comentários, formatação, tratamento de erros,
testes, cheiros de código.

**Lente:** `clean-code`

## Questionário de diagnóstico

| # | Pergunta |
| --- | --- |
| 1 | Dá para entender cada função sem ler o corpo? |
| 2 | As funções têm menos de 20 linhas (com lista de exceções justificadas)? |
| 3 | Não há código comentado? |
| 4 | O tratamento de erro está separado da lógica, e nenhum detalhe interno vaza para o cliente? |
| 5 | Cada classe tem uma só responsabilidade? |
| 6 | Há teste para todo método público e todo ramo de falha? |
| 7 | Os nomes dos testes descrevem comportamento? |
| 8 | Há menos de três cópias da mesma lógica? |
| 9 | Números e textos mágicos têm nome? |
| 10 | A suíte de unidade roda em poucos segundos? |

## O que costuma sair (ADR "padrões de código")

- Regras de nomes (verbos por intenção, um verbo por conceito), de funções, de comentários e de erros.
- Hierarquia de erros e tradução nas fronteiras; mensagens seguras para o cliente.
- Regras de testes: nomes de comportamento, tempo limite por teste, unidade separada de integração, metas de
  cobertura.
- **Verificação automática:** formatador, linter com limites, detector de duplicação, cobertura, validação de API
  pública, avisos como erro.
- **Catálogo de assinaturas do primeiro fluxo** (anexo): nomes e assinaturas decididos e revisados antes do corpo,
  sobre os módulos da etapa 2.
- **Portão de aceite:** build verde, suíte dentro do tempo, revisão de nomes registrada.

## Armadilhas

- Fixar nomes antes da etapa 2 e reescrever o catálogo depois.
- Regras de estilo sem formatador automático.
