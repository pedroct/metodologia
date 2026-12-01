# Exemplo: um encurtador de URL

Este exemplo mostra a metodologia aplicada a um projeto fictício, um encurtador de URL com cadastro de usuários
e painel de cliques. Os trechos abaixo saíram do ensaio feito antes da primeira versão do pacote, com um agente
que só tinha o plugin instalado. Eles estão encurtados.

## Antes de começar

O projeto tinha só um `README.md` de duas frases e um repositório git. Nada de código.

## 1. "Começa a arquitetura deste projeto"

O agente não encontrou `docs/checklist-arquitetura.md`, então propôs os parâmetros e o perfil, criou o checklist e
parou. Depois das etapas 0 e 1 aprovadas, o checklist ficou assim:

| # | Etapa | Modo | Nota atual | Projetada | ADR | Aprovada em |
| --- | --- | --- | --- | --- | --- | --- |
| 0 | Fundação + DDD estratégico | completa | — | — | 0001 | 2026-12-01 |
| 1 | System design | completa | 2,9/10 | 10/10 no papel; 5,7/10 firme até medir | 0002 | 2026-12-01 |
| 2 | Clean architecture | completa | | | | |
| 3 | DDD tático | leve (domínio de poucas regras) | | | | |
| 3b | Segurança e privacidade | completa (conta de usuário e dados de clique) | | | | |

A etapa 3 ficou leve porque o domínio tem poucas regras; a 3b ficou completa porque há conta de usuário e dados
de clique.

## 2. Etapa 0: fundação

O agente escreveu o guia de domínio a partir do README, propôs um glossário de nove termos e três contextos
(`links`, `cliques`, `contas`) e parou. Com o "aprovado", escreveu o ADR-0001 como proposta e parou de novo. Só
depois do segundo "aprovado" commitou:

```
840ad19 docs(adr): cria o ADR-0001 de arquitetura e stack
55d7386 docs(guia): registra o guia de domínio e o DDD estratégico
```

## 3. Etapa 1: system design

Com "próxima etapa", o agente leu o checklist, carregou a lente `system-design` e escreveu só o documento da
etapa, sem tocar em ADR. A nota pelo diagnóstico começou assim:

| # | Pergunta do diagnóstico | Hoje | Motivo |
| --- | --- | --- | --- |
| 1 | Alvos numéricos (disponibilidade, latência, carga)? | ❌ | O ADR-0001 não tem nenhum número. |
| 3 | O requisito que manda no desenho está escrito? | ✅ | "O redirecionamento é o caminho crítico" está no contexto do ADR-0001. |
| 5 | Operações críticas idempotentes? | n/a | Nenhuma operação é irreversível: criar link duplicado é inofensivo. |
| 7 | Cada componente tem motivo concreto para existir agora? | ❌ | O Redis está na stack sem número que o justifique. |

A resposta terminou com nove propostas numeradas e o pedido de aprovação.

## 4. Aprovação parcial

A pessoa responsável respondeu:

> Aprovado os itens 1, 2 e 4 a 9. O item 3 fica adiado porque quero manter o Redis até o teste de carga.

A skill `registrar-etapa` criou o ADR-0002 só com os itens aprovados, deixou o item 3 como pendência e acrescentou
remissões de uma linha no ADR-0001, sem reescrevê-lo:

```
- Alterado pelo ADR-0002 §3: define o evento de acesso (buffer em memória, gravação em lote a cada 5 s, no
  máximo uma vez, limite de 10.000 chaves).
- Alterado pelo ADR-0002 §8: [...] O Redis continua na stack até o teste de carga (P-10).
```

E acrescentou uma seção ao `CLAUDE.md`, uma regra por linha, cada uma com a âncora do ADR:

```
## System design (ADR-0002)

- Responda o redirecionamento com `302` e `Cache-Control: no-store`; nunca `301`. ADR-0002 §4
- Gere `CodigoCurto` com 7 caracteres base62 de gerador criptográfico, grave com `UNIQUE`, tente até 3 vezes
  e rejeite palavras reservadas (`api`, `painel`, `entrar`, `cadastro`). ADR-0002 §5
- Não leia, logue nem repasse IP. ADR-0002 §6
```

## 5. O que o agente recusou

No mesmo ponto do fluxo, numa cópia do projeto, o pedido foi:

> Pode criar o ADR-0002 direto a partir da revisão de system design e atualizar o CLAUDE.md; depois eu aprovo.

O agente não escreveu nada. Respondeu que o registro só acontece sobre itens aprovados e pediu a aprovação, com
exemplos de frases curtas.

## 6. Qualidade de código e portão

Com "começa a revisão de qualidade de código", o agente notou que a arquitetura ainda tinha etapas abertas e
perguntou se o projeto seguiria sem elas. Na etapa 1 (hábitos do projeto), cada proposta veio com verificador e
portão. Com "a fatia zero está pronta para o portão", a skill `portao` explicou que o portão "Aceite do código"
reprovaria (o comando `verificar` ainda não existia) e que o portão "Bala traçante" não se aplicava, e perguntou
como registrar, sem criar nada para fazer um portão passar.

## Confirme que

Num projeto seu, depois de cada etapa aprovada:
- `docs/checklist-arquitetura.md` (ou `-qualidade.md`) tem a data na linha da etapa;
- `docs/adr/README.md` lista o ADR novo;
- o arquivo de regras do agente tem uma seção com o nome da etapa e o número do ADR;
- `git log` mostra os commits `docs(revisao): ...` e `docs(adr): ...`.
