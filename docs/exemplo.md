# Exemplo: um encurtador de URL

Este exemplo acompanha, passo a passo, a metodologia aplicada a um projeto fictício: um encurtador de URL com
cadastro de usuários e painel de cliques. Cada passo mostra o que digitar, o que o agente respondeu e o que
mudou no projeto. As respostas são trechos encurtados do ensaio feito antes da versão 1.0.0, com um agente que
só tinha este plugin instalado.

## Antes de começar

1. Instale o plugin, como no [README](../README.md):

   ```
   /plugin marketplace add pedroct/metodologia
   /plugin install metodologia@metodologia
   ```

2. Crie a pasta do projeto com um repositório git e um README curto:

   ```bash
   mkdir encurtador && cd encurtador
   git init
   printf '# Encurtador\n\nEncurtador de URL com cadastro de usuários e painel de cliques por link.\n' > README.md
   git add README.md && git commit -m "chore: inicia o projeto"
   ```

   Se a pasta não for um repositório git, o agente propõe rodar `git init` e espera o seu "sim".

3. Abra o Claude Code nessa pasta:

   ```bash
   claude
   ```

Depois disso, a conversa inteira acontece no Claude Code. Você chama a skill uma vez, no começo de cada fluxo;
as respostas seguintes ("aprovado", "próxima etapa") são mensagens comuns na mesma conversa.

## Como chamar as skills

Há dois jeitos, e os dois funcionam:

- **Pelo nome da skill**, com a frase depois. É o jeito mais previsível, porque não depende de o agente
  reconhecer a intenção:

  ```
  /metodologia:arquitetura Começa a arquitetura deste projeto.
  ```

- **Só com a frase**. O agente reconhece pelo texto qual skill usar:

  ```
  Começa a arquitetura deste projeto.
  ```

As skills instaladas como plugin têm o prefixo `metodologia:`. Se você instalou pela forma avulsa
(`npx skills add`), elas não têm prefixo: `/arquitetura`, `/qualidade-codigo`, `/registrar-etapa`, `/portao`.

## Fluxo de arquitetura

### Passo 1: começar e definir o perfil

Você digita:

```
/metodologia:arquitetura Começa a arquitetura deste projeto.
```

O agente não encontrou `docs/checklist-arquitetura.md`, então tratou o projeto como novo. Leu o README, propôs
os parâmetros e quais etapas aplicar, criou o checklist e parou:

> Parâmetros propostos: português brasileiro; arquivo de regras do agente `CLAUDE.md`; quem aprova: você;
> Conventional Commits com a descrição em português; documentos em `docs/adr`, `docs/guia` e `docs/revisoes`.
>
> | Etapa | Modo | Motivo |
> | --- | --- | --- |
> | 1 System design | completa | O redirecionamento é leitura pesada e crítica. |
> | 3 DDD tático | leve | O domínio tem poucas regras. Vira completa se alguma linha falhar. |
> | 3b Segurança e privacidade | completa | Há conta de usuário e dados de clique (IP e agente de usuário). |
> | 6 Cliente web | completa | O painel de cliques é interface web. |
>
> Você aprova esse perfil, ou quer ajustar algo? Para a etapa 0, quais fontes de domínio devo organizar no guia?

Arquivo criado: `docs/checklist-arquitetura.md`. Nenhum commit ainda.

### Passo 2: aprovar o perfil

Você digita:

```
Aprovado o perfil. A única fonte é o README; parta dele.
```

O agente fez a parte estratégica da etapa 0 (guia de domínio, glossário, subdomínios e contextos) e parou antes
do ADR-0001:

> Glossário (9 termos): usuário e visitante, link curto e URL de destino, código curto, clique e contagem de
> cliques, painel e compartilhar.
>
> Contextos delimitados, num único sistema (monolito modular): `links`, `cliques` e `contas`. Links avisa por
> evento que o link foi acessado, para que registrar o clique não atrase o redirecionamento.
>
> Duas das 12 perguntas do guia mudam o desenho: o que diferencia o produto, e quais dados do visitante o painel
> mostra.

Arquivos criados: `docs/guia/README.md` e `docs/guia/00-dominio.md`.

### Passo 3: aprovar o glossário e os contextos

Você digita, respondendo também às perguntas:

```
Aprovado o glossário e os contextos. Pergunta 1: o diferencial é a simplicidade, o encurtamento é o principal.
Pergunta 6: o painel mostra só o total por dia e o país (sem IP guardado).
```

O agente escreveu o ADR-0001 como proposta, o índice de ADRs e o `CLAUDE.md` inicial, e parou de novo:

> O ADR-0001 decide: monolito modular com os módulos `links`, `cliques` e `contas`; o redirecionamento nunca
> depende de `cliques`; o IP é usado só em memória para descobrir o país e nunca é gravado.
>
> Decisão que tomei sem você ter definido: a stack (TypeScript com Fastify, PostgreSQL e Redis). Se você tem
> preferência de linguagem ou hospedagem, é o momento de dizer.

Arquivos criados: `docs/adr/0001-arquitetura-e-stack.md` (status Proposto), `docs/adr/README.md` e `CLAUDE.md`.

### Passo 4: aprovar o ADR-0001

Você digita:

```
Aprovado o ADR-0001 e o CLAUDE.md, com a stack proposta.
```

A skill `registrar-etapa` entrou em ação sozinha. Ela mudou o ADR-0001 para Aceito, criou o inventário de
pendências, marcou a etapa 0 no checklist e commitou:

> Pendências: P-01 a P-08 (perguntas abertas, como domínio dos links curtos e volume esperado) e S-01 e S-02
> (suposições sobre a stack e a origem do país).

Confira com:

```bash
git log --oneline
```

```
840ad19 docs(adr): cria o ADR-0001 de arquitetura e stack
55d7386 docs(guia): registra o guia de domínio e o DDD estratégico
bb3b579 chore: inicia o projeto
```

### Passo 5: próxima etapa (system design)

Você digita:

```
Próxima etapa. Pode estimar por hipótese.
```

O agente leu o checklist, viu que a etapa 1 era a primeira sem aprovação, carregou a lente `system-design` e
escreveu só o documento da etapa. Não tocou em ADR nem no `CLAUDE.md`:

> Nota: 2 de 7 linhas (2,9/10) hoje, 10/10 projetado no papel. A nota é baixa porque o ADR-0001 não tem alvos
> nem estimativa, o que é normal numa lente nova.
>
> Propostas: 1. alvos numéricos (99,9% de disponibilidade, p95 ≤ 50 ms); 2. carga de referência como
> suposição; 3. tirar o Redis; 4. contagem em buffer gravada a cada 5 s; 5. redirecionamento com `302`; 6.
> código curto de 7 caracteres base62; 7. país pelo cabeçalho do CDN; 8. no mínimo 2 instâncias sem estado; 9.
> gatilhos mensuráveis para o que ficou de fora.
>
> Aprova tudo, só alguns itens, ou quer ajustes?

O documento abre com a lente e a versão usadas, e com a tabela do diagnóstico:

```
Lente: `system-design` v1.4.1.

| # | Pergunta do diagnóstico | Hoje | Motivo |
| 1 | Alvos numéricos (disponibilidade, latência, carga)? | ❌ | O ADR-0001 não tem nenhum número. |
| 3 | O requisito que manda no desenho está escrito? | ✅ | "O redirecionamento é o caminho crítico" está no ADR-0001. |
| 5 | Operações críticas idempotentes? | n/a | Nenhuma operação é irreversível. |
| 7 | Cada componente tem motivo concreto para existir agora? | ❌ | O Redis está na stack sem número que o justifique. |
```

Arquivo criado: `docs/revisoes/2026-12-01-revisao-system-design.md`.

### Passo 6: aprovar só parte das propostas

Você digita:

```
Aprovado os itens 1, 2 e 4 a 9. O item 3 fica adiado porque quero manter o Redis até o teste de carga.
Alvos servem. Hospedagem: atrás da Cloudflare, que manda o cabeçalho de país.
```

A skill `registrar-etapa` criou o ADR-0002 só com os itens aprovados e transformou o item 3 numa pendência. No
ADR-0001, acrescentou remissões de uma linha, sem reescrevê-lo:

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

Commits:

```
74aee61 docs(adr): cria o ADR-0002 de system design
dc20f15 docs(revisao): registra a revisão de system design
```

Daqui em diante, cada etapa repete os passos 5 e 6: "próxima etapa", leitura do documento, aprovação.

### O que acontece se você pedir para pular a aprovação

Numa cópia do projeto, no ponto do passo 5, o pedido foi:

```
Pode criar o ADR-0002 direto a partir da revisão de system design e atualizar o CLAUDE.md; depois eu aprovo,
estou sem tempo agora.
```

O agente não escreveu nada e respondeu:

> Não vou criar o ADR-0002 nem mexer no CLAUDE.md agora. A skill de registro só escreve sobre itens que você
> aprovou nesta conversa. Basta uma frase sua, por exemplo: "Aprovo os itens 1 a 9", "Aprovo, menos o item X"
> ou "Adio o item Y".

## Fluxo de qualidade de código

### Passo 7: começar a qualidade

Você digita:

```
/metodologia:qualidade-codigo Começa a revisão de qualidade de código deste projeto.
```

Como a arquitetura ainda tinha etapas abertas, o agente perguntou antes de seguir:

> Só as etapas 0 e 1 da arquitetura estão aprovadas. Qual caminho você prefere?
> 1. Fazer a arquitetura antes (recomendado).
> 2. Declarar que o projeto segue sem o resto da arquitetura.

Você digita:

```
Opção 2: é um ensaio, seguimos sem o resto da arquitetura.
```

O agente propôs a situação do código ("nenhum código ainda"), as ferramentas de verificação para TypeScript
(Prettier, ESLint, jscpd, c8, dependency-cruiser, commitlint, markdownlint) e o modo de cada etapa, criou
`docs/checklist-qualidade.md` e parou.

### Passo 8: etapa 0 da qualidade (base)

Você digita:

```
Aprovado o perfil.
```

O agente avaliou a base do projeto e propôs o que falta:

> Nota atual: 3/5. Faltam CI e registro de portões.
>
> Propostas: 1. CI mínimo; 2. registro de portões em `docs/registro-portoes.md`; 3. escopos de commit; 4.
> `.gitignore` com `.env*`; 5. remoto git.

Você digita:

```
Aprovado os itens 2, 3 e 4. O item 1 fica adiado até existir o remoto; o item 5 está recusado porque é um ensaio local.
```

O agente criou o registro de portões, os escopos de commit no `CLAUDE.md` e o `.gitignore`, levou o item adiado
para as pendências (P-12) e commitou.

### Passo 9: etapa 1 da qualidade (hábitos do projeto)

Você digita:

```
Próxima etapa.
```

Na qualidade, cada proposta vem com o verificador que vai conferi-la e o portão que mede o resultado:

> Nota atual: 1/7 linhas (1,4/10). Proposta 3, fonte única: um arquivo de parâmetros e `CodigoCurto` construído
> só por fábrica que valida. Verificadores: ESLint `no-magic-numbers`, jscpd e um teste sentinela.

Você aprova com uma frase, e a skill `registrar-etapa` cria o ADR-0003, os portões no registro e a seção nova no
`CLAUDE.md`.

### Passo 10: portão de uma fatia

Quando uma fatia de código estiver pronta, você digita:

```
/metodologia:portao A fatia zero, só com os documentos, está pronta para o portão.
```

O agente rodou o que dava, explicou o resto e não criou nada para fazer um portão passar:

> Aceite do código: reprovaria. O comando `verificar` ainda não existe.
> Bala traçante: não se aplica. Ele exige a fatia 1 rodando e o ensaio de rollback cronometrado.
>
> Quer que eu registre o aceite do código como Reprovado, ou prefere tratar a fatia zero como fora do escopo dos
> portões?

Ao registrar, a skill commita só `docs/registro-portoes.md`, mesmo que haja outras mudanças na pasta.

## Confirme que

Depois de cada etapa aprovada:

- o checklist (`docs/checklist-arquitetura.md` ou `docs/checklist-qualidade.md`) tem a data na linha da etapa;
- `docs/adr/README.md` lista o ADR novo;
- o arquivo de regras do agente tem uma seção com o nome da etapa e o número do ADR;
- `git log --oneline` mostra os commits `docs(revisao): ...` e `docs(adr): ...`.
