# Etapa 3b: Segurança e privacidade (condicional)

**Quando:** o sistema trata dados pessoais, dados de pagamento, credenciais de terceiros ou tem exigência
regulatória. Sem nada disso, pule para a etapa 4.

**Pergunta:** os dados sensíveis e os segredos estão protegidos por desenho, antes de a camada de dados ser
definida?

**Referências:** a lei de proteção de dados aplicável (LGPD no Brasil, GDPR na Europa), normas do setor
(PCI DSS para cartão, HIPAA para saúde), OWASP ASVS e Top 10, modelagem de ameaças (STRIDE).

**Lente:** `lgpd`

A lente cobre a LGPD. Para outra lei (GDPR, HIPAA) ou norma do setor, use uma skill equivalente, se instalada,
ou só o questionário. Depois do código, `security-review`, se instalada.

## Questionário de diagnóstico

| # | Pergunta |
| --- | --- |
| 1 | Existe um inventário de dados pessoais e sensíveis, com base legal e finalidade de cada um? |
| 2 | Cada dado sensível que pode ficar fora do sistema ficou fora (tokenização, cofre, terceiro certificado)? |
| 3 | O que fica dentro está criptografado em repouso, com chave gerida fora do banco? |
| 4 | Está definido o que nunca vai para log, métrica, trace, fila ou evento? |
| 5 | A retenção e o descarte estão definidos por tipo de dado? |
| 6 | Autenticação, autorização e trilha de auditoria de acesso a dado pessoal estão desenhadas? |
| 7 | Os segredos (chaves de API, credenciais) ficam fora do repositório e têm rotação? |
| 8 | Houve modelagem de ameaças nos pontos de entrada (API, webhooks, painéis)? |

## O que costuma sair (ADR "segurança e privacidade")

- Inventário de dados com classificação, base legal, retenção e onde cada um mora.
- Escopo de conformidade reduzido (ex.: o sistema nunca recebe o número do cartão, só um token).
- Criptografia de campo, busca por HMAC quando for preciso localizar por documento.
- Lista do que é proibido em log, métrica, trace e outbox, com o componente de mascaramento.
- Modelo de autenticação e autorização; auditoria de acesso.
- Gestão de segredos e rotação.
- Direitos do titular (acesso, correção, exclusão) e como cada um é atendido.
- Entradas para a etapa 4: colunas cifradas, tabelas de auditoria, retenção por tabela.

## Armadilhas

- Deixar a privacidade para a etapa de dados e descobrir que as filas e os logs já carregam documentos pessoais.
- Tratar criptografia de disco como criptografia de campo.
