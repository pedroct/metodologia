# Etapa 1: Hábitos do projeto (The Pragmatic Programmer)

**Pergunta:** o projeto tem os hábitos que tornam todas as outras regras mensuráveis?

**Referência:** *The Pragmatic Programmer* (Hunt e Thomas, edição de 20 anos): DRY, ortogonalidade, bala
traçante e protótipo, projeto por contrato, janelas quebradas, reversibilidade, estimativa.

**Lente:** `pragmatic-programmer`

## Questionário de diagnóstico

| # | Pergunta |
| --- | --- |
| 1 | Dá para trocar uma tecnologia de infraestrutura (banco, fila, cliente HTTP) sem tocar na regra de negócio? |
| 2 | Existe uma fatia de ponta a ponta funcionando (ou planejada como primeiro entregável)? |
| 3 | Cada regra de negócio e cada número de configuração estão definidos em um só lugar? |
| 4 | Uma pessoa nova chamaria o código e o repositório de "limpos" (sem janelas quebradas)? |
| 5 | As estimativas têm faixa e grau de confiança, com registro de calibração? |
| 6 | Dá para reverter um deploy em poucos minutos, e isso foi ensaiado? |
| 7 | O projeto testa suas suposições de propósito, com experimento, prazo e resultado registrado? |

## O que costuma sair (ADR "práticas pragmáticas")

- Tudo em controle de versão; protótipo declarado como protótipo.
- **Bala traçante:** a primeira fatia fina e real, de ponta a ponta, com o que fica fora dela.
- **Portão da bala traçante:** a fatia roda no CI, passa pelos verificadores e tem rollback cronometrado.
- Regra de fonte única do conhecimento (e da documentação).
- Contratos e "falhe cedo" nas fronteiras.
- Pendências com etiqueta (`SUPOSIÇÃO:`, `PERGUNTA EM ABERTO:`) ligadas ao inventário.
- Mapa de reversibilidade das decisões (anexo).
- Estimativa em três pontos (otimista, provável, pessimista) e registro de calibração.
- Experimentos com prazo para as suposições principais.

## Armadilhas

- Tratar a nota baixa como crítica ao desenho: ela mede hábitos que ainda não têm onde morar.
