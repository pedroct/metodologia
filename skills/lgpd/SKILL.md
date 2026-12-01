---
name: lgpd
description: "Aplica a LGPD (Lei 13.709/2018, com as alterações até a Lei 15.352/2026) ao desenho e à revisão de sistemas: controlador/operador, direitos do titular, incidentes, transferência internacional e requisitos técnicos."
license: MIT
---

# LGPD aplicada ao desenho de sistemas

Use ao especificar, modelar, implementar ou revisar qualquer funcionalidade que trate dado pessoal, e ao responder dúvidas de LGPD do projeto.

**Fonte de verdade:** o texto compilado da lei no Planalto (link nas Referências), com as alterações das Leis 13.853/2019, 14.010/2020, 14.460/2022 e 15.352/2026. Antes de citar um artigo, confira nele. Regulamentos da ANPD (prazos de incidente, cláusulas-padrão, agentes de pequeno porte, encarregado) não estão na lei: confira o vigente em gov.br/anpd antes de transformar um prazo em requisito.

Baseada na skill `lgpd-brasil` de Eric Bitencourt de Santana (licença MIT, github.com/ericbsantana/llm-skills), com correções.

**Aviso:** apoio à análise e à implementação, não parecer jurídico. Contrato e conformidade formal passam por advogado.

## 0. Situação da lei

- Publicada em 14/08/2018. Vigência (Art. 65): os artigos da ANPD desde 28/12/2018; as sanções (Arts. 52 a 54) desde 01/08/2021; os demais 24 meses após a publicação.
- A **ANPD é a Agência Nacional de Proteção de Dados**, autarquia de natureza especial vinculada ao Ministério da Justiça e Segurança Pública (Art. 55-A, redação da Lei 15.352/2026). Textos antigos que dizem "Autoridade Nacional" se referem ao mesmo órgão.
- Competência exclusiva da ANPD para aplicar as sanções da lei (Art. 55-K). Sanções (Art. 52): advertência; multa de até 2% do faturamento no Brasil, limitada a R$ 50 milhões por infração; multa diária; publicização; bloqueio; eliminação; suspensão do banco ou da atividade; proibição. Boas práticas e governança demonstradas contam a favor (Art. 52, § 1º, VIII e IX).

## 1. Quem é quem no seu sistema (o ponto mais importante)

Decida, para cada tipo de dado, quem é controlador e quem é operador. A resposta muda o produto inteiro.

- **Controlador** decide sobre o tratamento (Art. 5º, VI). Numa plataforma usada por várias organizações clientes (multi-cliente, white label), **cada organização cliente é a controladora** dos dados dos seus contatos e clientes.
- **Operador** trata em nome do controlador (Art. 5º, VII) e **segundo as instruções dele** (Art. 39). A empresa que opera a plataforma é **operadora** dos dados das organizações clientes.
- A empresa que opera a plataforma é **controladora** só dos dados próprios: os seus prospects e clientes e os de uso dos usuários (login, auditoria).
- **Suboperadores:** liste todos (hospedagem, backup, e-mail, borda/CDN, mensageria, observabilidade), com o país ou a região onde tratam o dado. A lista fica documentada e é informada a cada controlador; fornecedor em saída continua na lista enquanto guardar dado.
- **Responsabilidade (Art. 42):** o operador responde solidariamente quando descumpre a lei ou não segue as instruções lícitas do controlador, e aí se equipara ao controlador. Responde também pelo dano de segurança se deixou de adotar as medidas do Art. 46 (Art. 44, parágrafo único).

Consequências para o produto (plataforma multi-cliente):
- quem responde ao titular é o **controlador** (a organização cliente). O sistema dá a ela as ferramentas (pedidos LGPD, exportação, eliminação);
- pedido de titular que chegue ao operador sobre dado de um cliente: o operador informa que não é o controlador e indica quem é (Art. 18, § 4º, I), e repassa ao controlador;
- o operador da plataforma **não lê** dado de cliente sem acesso de suporte registrado e motivado, dentro das instruções do controlador;
- o contrato com cada cliente inclui um acordo de tratamento de dados: instruções, suboperadores, segurança, aviso de incidente, devolução e eliminação ao fim do contrato.

## 2. Conceitos (Art. 5º)

| Termo | Resumo |
|---|---|
| Dado pessoal | informação de pessoa natural identificada ou identificável |
| Dado sensível | origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização religiosa, filosófica ou política, saúde, vida sexual, genético, biométrico |
| Titular | pessoa natural a quem o dado se refere |
| Encarregado | pessoa indicada pelo controlador e operador como canal com titulares e ANPD (Art. 5º, VIII, redação de 2026). O controlador **deve** indicar (Art. 41) |
| Bloqueio | suspensão temporária do tratamento, guardando o dado |
| Eliminação | exclusão do dado, qualquer que seja o procedimento |
| Anonimização | o dado perde a associação a um indivíduo por meios razoáveis; dado anonimizado não é dado pessoal, salvo se reversível com esforço razoável (Art. 12) |
| Pseudonimização | só permite a reassociação com informação guardada à parte (Art. 13, § 4º): continua sendo dado pessoal |
| Perfil comportamental | dado usado para formar perfil de pessoa identificada é dado pessoal (Art. 12, § 2º): pontuação de lead e classificação por IA entram aqui |

## 3. Princípios (Art. 6º) em forma de regra de projeto

- **Finalidade e adequação:** todo campo pessoal tem finalidade declarada no comentário da coluna e no registro de operações.
- **Necessidade:** não coletar o que não tem uso; campo opcional não vira obrigatório sem finalidade.
- **Livre acesso e transparência:** o titular consegue saber o que está guardado (exportação).
- **Qualidade:** dado corrigível pelo controlador e a pedido do titular.
- **Segurança e prevenção:** medidas técnicas e administrativas (Art. 46) **desde a concepção do produto** (Art. 46, § 2º); obrigação que continua após o fim do tratamento (Art. 47); sistemas estruturados para atender segurança e governança (Art. 49).
- **Não discriminação** e **responsabilização:** decisões e configurações auditadas; evidência guardada.

## 4. Bases legais (Arts. 7º a 11)

As mais comuns em sistemas comerciais:
- **execução de contrato ou procedimentos preliminares a pedido do titular** (Art. 7º, V): o interessado pediu orçamento, inscrição, compra;
- **legítimo interesse** (Art. 7º, IX e Art. 10): contato de acompanhamento com quem já é cliente ou contato; só os dados estritamente necessários, com transparência, e a ANPD pode pedir relatório de impacto;
- **consentimento** (Art. 7º, I e Art. 8º): marketing para quem não é cliente. Livre, informado, inequívoco, para finalidade determinada (autorização genérica é nula); em cláusula destacada se escrito; o ônus da prova é do controlador; revogável a qualquer momento, de forma gratuita e facilitada;
- **obrigação legal** (Art. 7º, II): dados fiscais e contábeis da venda.

Regras de produto:
- o sistema registra **base legal e origem** de cada contato, e o **consentimento** com data, canal, texto aceito e finalidade;
- compartilhar com outro controlador dado obtido por consentimento exige consentimento específico (Art. 7º, § 5º): isso vale para enviar dados a fornecedor ou parceiro que seja controlador;
- pedido de descadastro ("PARAR", "SAIR") ou revogação = para a comunicação baseada naquele consentimento ou interesse, com registro;
- mudança de finalidade incompatível exige informar o titular antes (Art. 9º, § 2º);
- **dado sensível** (ex.: condição de saúde, deficiência para acessibilidade) só nas hipóteses do Art. 11 (consentimento específico e destacado, ou as hipóteses sem consentimento). Por padrão, **o núcleo não tem campo sensível**; módulo que precisar declara a base legal e cifra o campo;
- **crianças e adolescentes** (Art. 14): no melhor interesse; dado de criança com consentimento específico e em destaque de um dos pais ou responsável, com esforço razoável para verificar quem consentiu (§ 5º), e informação pública sobre os dados coletados (§ 2º).

## 5. Direitos do titular (Arts. 18 a 21)

Direitos (Art. 18): confirmação de tratamento; acesso; correção; anonimização, bloqueio ou eliminação do desnecessário, excessivo ou ilícito; portabilidade; eliminação do tratado com consentimento (salvo Art. 16); informação sobre compartilhamento; informação sobre não consentir; revogação do consentimento. Mais: oposição (§ 2º), petição à ANPD e aos órgãos de defesa do consumidor (§§ 1º e 8º), revisão de decisão automatizada (Art. 20).

Prazos e forma (Art. 19):
- confirmação ou acesso **em formato simplificado, imediatamente**;
- **declaração completa** (origem, inexistência de registro, critérios, finalidade) **em até 15 dias** do requerimento;
- por meio eletrônico seguro ou impresso, a critério do titular;
- com origem em consentimento ou contrato: cópia eletrônica integral em formato reutilizável (§ 3º);
- os dados são armazenados em formato que favoreça o acesso (§ 1º);
- atendimento **sem custo** (Art. 18, § 5º).

No sistema:
- todo pedido tem tipo, data de recebimento, **prazo calculado** e responsável;
- exportação legível e estruturada (JSON), entregue por link temporário;
- eliminação = anonimização em cascata quando há histórico a preservar (números agregados, auditoria), sem guardar o dado em claro;
- correção, eliminação, anonimização ou bloqueio são **repassados aos agentes com quem houve compartilhamento** (Art. 18, § 6º): o sistema registra para quem cada dado foi enviado (integrações, módulos, fornecedores);
- a conservação permitida (Art. 16: obrigação legal, por exemplo nota fiscal) fica registrada no pedido;
- "marca de eliminação" com hash com chave para reconhecer quem pediu eliminação se voltar a escrever;
- dado de quem exerceu um direito não pode ser usado contra ele (Art. 21).

## 6. Término do tratamento e retenção (Arts. 15 e 16)

- O tratamento termina quando a finalidade foi alcançada, no fim do período, por comunicação do titular ou por determinação da ANPD; depois, o dado é eliminado, salvo as conservações do Art. 16.
- Cada tipo de dado tem prazo de retenção definido pelo controlador (anexos e mídias, conversas antigas, contatos sem atividade).
- Fim do contrato com uma organização cliente: devolução (exportação) e eliminação dos dados dela, inclusive nos backups no ciclo de expiração, com atestado. O Marco Civil da Internet também garante a exclusão definitiva ao fim da relação, ressalvada a guarda obrigatória de registros (Lei 12.965/2014, Art. 7º, X, incluído pelo Art. 60 da LGPD).

## 7. Incidente de segurança (Art. 48)

- O **controlador** comunica à ANPD e ao titular o incidente que possa causar risco ou dano relevante, em prazo razoável definido pela ANPD (Art. 48, § 1º). Pelo regulamento da ANPD em vigor em 2026 (Resolução CD/ANPD nº 15/2024): até 3 dias úteis da ciência de que o incidente afetou dados pessoais, com complementação em até 20 dias úteis. Confira se o regulamento mudou.
- A comunicação tem, no mínimo: natureza dos dados afetados; titulares envolvidos; medidas de segurança usadas; riscos; motivo da demora, se houver; medidas para reverter ou mitigar (Art. 48, § 1º).
- Dado cifrado e ininteligível para quem o acessou indevidamente pesa a favor no juízo de gravidade (Art. 48, § 3º): cifrar backup e campos sensíveis é também redução de risco jurídico.
- Como **operador**, avise o controlador **sem demora e dentro de prazo contratual curto** (defina no contrato), com o que já se sabe, para ele cumprir o próprio prazo.
- Técnico: alarmes e trilha de auditoria suficientes para responder "o quê, de quem, quando e quantos titulares"; runbook de incidente com o modelo da comunicação e os itens do Art. 48, § 1º.

## 8. Transferência internacional (Arts. 33 a 36)

- Suboperador fora do Brasil configura transferência internacional (Art. 5º, XV), inclusive CDN e mensageria que tratam o dado em trânsito. Marque na lista de suboperadores quem está fora do Brasil e com que garantia.
- Fornecedor ou região de nuvem no Brasil não configura transferência internacional. Serviço novo em região fora do Brasil muda isso e passa por esta seção.
- **Preferir fornecedor ou região no Brasil** quando o custo for comparável: elimina a transferência em vez de justificá-la.
- Só é permitida nas hipóteses do Art. 33. Para fornecedor privado, as usuais: país com proteção adequada reconhecida pela ANPD (I) ou garantias do controlador na forma de cláusulas contratuais específicas, **cláusulas-padrão contratuais** da ANPD, normas corporativas globais ou selos (II); e, em casos pontuais, o necessário à execução de contrato (IX, remetendo ao Art. 7º, V).
- Minimizar o que sai: backup cifrado no cliente (a chave não sai do Brasil); e-mail e mensageria só com o dado necessário à mensagem.
- A lista de suboperadores e países entra no acordo com cada organização cliente, porque a garantia é oferecida pelo controlador (Art. 33, II).

## 9. Governança (Arts. 37, 38, 41, 50)

- **Registro das operações de tratamento** (Art. 37): obrigação do controlador **e do operador**, especialmente no legítimo interesse. Por funcionalidade: dados, finalidade, base legal, retenção, compartilhamento e suboperadores. Fica no repositório e é atualizado a cada funcionalidade nova.
- **Relatório de impacto** (Art. 38, conteúdo mínimo no parágrafo único): quando a ANPD determinar, e como boa prática em legítimo interesse em larga escala, dado sensível ou decisão automatizada (inclusive agentes de IA).
- **Encarregado** (Art. 41): o controlador indica; a identidade e o contato são públicos (§ 1º). Plataforma multi-cliente guarda o encarregado de cada organização e o mostra no aviso de privacidade. O operador indica o próprio, como operador e como controlador dos seus dados.
- **Programa de governança** (Art. 50): políticas, avaliação de riscos, plano de resposta a incidentes, monitoramento contínuo. Pesa na dosimetria das sanções (Art. 52, § 1º).
- **Decisão automatizada** (Art. 20): quando agentes de IA tomarem decisões que afetem o titular (perfil, qualificação, recusa), garantir revisão e explicação dos critérios.

## 10. Checklist para cada funcionalidade nova

- [ ] Quais dados pessoais a funcionalidade coleta, usa ou envia? Algum é sensível, de criança ou forma perfil?
- [ ] Finalidade e base legal documentadas no registro de operações e no comentário das colunas.
- [ ] Só o necessário é coletado.
- [ ] O dado entra na exportação, na correção e na eliminação/anonimização do titular, e no repasse aos agentes com quem foi compartilhado.
- [ ] Retenção definida.
- [ ] Nenhum dado pessoal em log, URL ou mensagem de erro; mascarado onde não precisa aparecer inteiro.
- [ ] Isolamento por organização provado em teste (duas organizações), se o sistema for multi-cliente.
- [ ] Algum suboperador novo ou envio para fora do Brasil? Atualizar a lista e o acordo.
- [ ] Consentimento, quando for a base, registrado com prova e revogável.
- [ ] Decisão automatizada que afete o titular tem revisão humana possível e critérios explicáveis.
- [ ] Trilha de auditoria suficiente para investigar e comunicar um incidente.

## Referências

- Lei 13.709/2018 compilada (Planalto): https://www.planalto.gov.br/ccivil_03/_ato2015-2018/2018/lei/l13709compilado.htm
- ANPD (regulamentos, guias, perguntas frequentes): https://www.gov.br/anpd/pt-br
