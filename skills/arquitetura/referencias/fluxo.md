# O fluxo: etapas, ordem e porquê

```mermaid
flowchart LR
    E0[0. Fundação<br/>guia + DDD estratégico + ADR-0001] --> E1[1. System design]
    E1 --> E2[2. Clean architecture]
    E2 --> E3[3. DDD tático]
    E3 --> E3b[3b. Segurança e privacidade<br/>se houver dado sensível]
    E3b --> E4[4. Dados - DDIA]
    E3 -.sem dado sensível.-> E4
    E4 --> E5[5. Produção - Release It!]
    E5 --> E6[6. Cliente web ou mobile<br/>se houver interface]
    E6 --> Q[Fluxo de qualidade de código]
    Q --> C[Esqueleto do código]
    E5 -.sem interface.-> Q
```

| # | Etapa | Pergunta que ela responde | Referência | Lente | Saída típica |
| --- | --- | --- | --- | --- | --- |
| 0 | Fundação + DDD estratégico | O que vamos construir, em que língua, com que fronteiras de negócio e com que stack? | *Domain-Driven Design* (parte estratégica) | `domain-driven-design` (estratégico); `engineering:architecture` opcional, se instalada | Guia de domínio, glossário, subdomínios, mapa de contextos, ADR-0001, `CLAUDE.md` inicial |
| 1 | System design | O desenho atende aos requisitos, à carga e aos riscos? | Frameworks de system design | `system-design` | Requisitos com alvos, ajustes no ADR-0001, ADRs de decisões pontuais |
| 2 | Clean architecture | As dependências apontam para dentro e as fronteiras estão certas? | *Clean Architecture* (Robert C. Martin) | `clean-architecture` | ADR de portas, casos de uso e teste de arquitetura |
| 3 | DDD tático | O modelo protege as próprias regras? | *Domain-Driven Design* (parte tática) | `domain-driven-design` | ADR do modelo de domínio: agregados, invariantes, eventos |
| 3b | Segurança e privacidade (condicional) | Dados pessoais, de pagamento e segredos estão protegidos por desenho? | Lei de proteção de dados aplicável (LGPD, GDPR), normas do setor (PCI DSS, HIPAA), OWASP, modelagem de ameaças | `lgpd` (ou equivalente para outra lei) | ADR de segurança e privacidade |
| 4 | Dados | Os dados aguentam concorrência, falha e evolução? | *Designing Data-Intensive Applications* (Martin Kleppmann) | `ddia-systems` | ADR da camada de dados |
| 5 | Produção | O sistema sobrevive a dependências lentas, deploys e incidentes? | *Release It!* (Michael T. Nygard) | `release-it` | ADR de estabilidade e operação |
| 6 | Cliente web ou mobile (condicional) | O cliente carrega rápido e o tempo real é eficiente? | *High Performance Browser Networking* (Ilya Grigorik) | `high-perf-browser` | ADR de desempenho web |

Fichas detalhadas em [etapas/](../etapas/). Nem todo projeto precisa de todas as etapas, nem de todas completas:
veja o [perfil do projeto](perfil.md).

## Por que esta ordem

A regra geral: **cada etapa decide algo que a seguinte precisa tomar como dado**. Revisar fora de ordem obriga
a refazer etapas.

1. **Fundação com DDD estratégico primeiro.** Sem um ADR-0001 concreto e um guia do domínio, as revisões opinam
   sobre o vazio. E a linguagem ubíqua, os subdomínios e os contextos delimitados definem os **módulos** do
   sistema: se ficarem para depois, o system design e a clean architecture desenham pacotes por camada técnica
   que terão de ser refeitos. (Na prática, deixar o DDD inteiro para depois costuma obrigar a reorganizar
   pacotes, renomear conceitos centrais e acrescentar consequências a ADRs já aceitos.)
2. **System design em seguida.** É a lente mais larga: requisitos, alvos, carga, riscos e grandes blocos, agora
   já alinhados aos contextos. Aqui aparecem as decisões que mudam o desenho inteiro (tirar um dado sensível do
   sistema, tornar operações críticas idempotentes, dispensar um componente de infraestrutura). Se o front for o produto, os alvos de desempenho do cliente
   (LCP, tempo até o primeiro resultado, tempo real) entram aqui como requisitos.
3. **Clean architecture depois do desenho.** Com os blocos e os contextos definidos, decide-se como eles dependem
   uns dos outros: núcleo sem framework, portas, adaptadores, casos de uso, onde fica a transação.
4. **DDD tático depois da moldura.** Agregados, invariantes e eventos se encaixam nas camadas já definidas e nos
   contextos já nomeados. Fazê-lo antes da clean architecture mistura modelagem com infraestrutura.
5. **Segurança e privacidade antes dos dados, quando houver dado pessoal, de pagamento ou exigência
   regulatória.** Criptografia de campo, retenção, mascaramento e o que pode ir para log, fila ou trace mudam
   as tabelas e as filas. Depois da etapa de dados, isso vira retrabalho. Sem dado sensível, pule; as regras
   básicas (segredos fora do repositório, nada sensível em log) já estão no `CLAUDE.md` inicial.
6. **Dados depois do modelo (e da privacidade).** Só com agregados e invariantes nomeados dá para escolher
   isolamento, travas, restrições, outbox e retenção. A camada de dados implementa as invariantes do DDD e as
   exigências da etapa 3b.
7. **Produção depois dos dados.** Tempos limite, disjuntores, bulkheads e health checks protegem chamadas e
   recursos que as etapas anteriores criaram. Revisar produção antes é proteger algo que ainda vai mudar.
8. **Cliente por último, e só se houver interface web ou mobile.** O desempenho do cliente depende da API, do
   tempo real e do cache, todos definidos antes. Sem interface própria, pule.

## Etapas opcionais

| Etapa | Quando | Lente |
| --- | --- | --- |
| Estratégia de testes | Antes do esqueleto, para fixar a pirâmide e os testes de contrato | `engineering:testing-strategy` (opcional, se instalada) |
| UX | Produto com telas próprias, depois do DDD tático (a linguagem das telas vem do glossário) | `ux-heuristics` |
| Contestação | Quando uma decisão grande parecer fácil demais, em qualquer etapa | `critico` |

## Depois das etapas

- O `CLAUDE.md` está completo e cada regra aponta para o seu ADR.
- O esqueleto do código é criado a partir dele. O primeiro corte segue a ordem de implementação das
  consequências do ADR-0001.
- Quando o código existir, as etapas podem ser repetidas sobre o código (a nota muda de "no papel" para
  "medida"). Itens que dependiam de medição (teste de carga, ensaio de restauração, experimentos de falha,
  medição real de usuários) entram como tarefas, não como novas revisões.
