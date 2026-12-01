<!--
Modelo do arquivo de regras do agente (CLAUDE.md, AGENTS.md ou equivalente). Nasce curto na etapa 0 e ganha
uma seção por etapa aprovada. Apague as seções de etapas que não se aplicam ao projeto.
Regras curtas, no imperativo, com nomes reais. O porquê fica no ADR; aqui fica o link.
-->

# CLAUDE.md — <Nome do sistema>

Regras para o agente que trabalha neste repositório. A decisão de arquitetura está em
[docs/adr/0001-arquitetura-e-stack.md](docs/adr/0001-arquitetura-e-stack.md) e o domínio em
[docs/guia/](docs/guia/README.md). Em caso de conflito, este arquivo e os ADRs valem mais que o hábito.

## Idioma

- <Idioma do projeto; padrão: português brasileiro> em respostas, documentação, descrição dos commits, mensagens de erro e **nomes de domínio**:
  `<Entidade>`, `<OutraEntidade>`, `<verboDoNegocio>`, `<StatusX.VALOR>`.
  O glossário oficial está no [ADR-000N do modelo de domínio](docs/adr/000N-modelo-de-dominio.md).
- **Termos técnicos seguem o padrão de cada tecnologia**: `Service`, `Repository`, `Controller`, `Config`,
  `Exception`, `Test`, propriedades no formato do framework, nomes de protocolos externos exatamente como na
  especificação.
- Exemplo: `<Entidade>Repository.buscarPor<Campo>()`, `<Integracao>Client`.

## Commits

- Mensagem em Conventional Commits: `<tipo>(<escopo>): <descrição>`, tipo da especificação (`feat`, `fix`,
  `refactor`, `perf`, `test`, `docs`, `build`, `ci`, `chore`, `revert`), escopo da lista do <ADR de padrões>,
  descrição no idioma do projeto.
- Corpo com o porquê e o ADR; quebra de contrato público com `!` e `BREAKING CHANGE:`.
- Commite o estado anterior antes de editar um ADR; ADR novo em `docs(adr): cria o ADR-000N de <tema>`.

## Regras obrigatórias (ADR-0001)

1. **<Proibição mais importante>** (ex.: nunca repetir automaticamente uma operação irreversível).
2. **<Dado sensível>** nunca é gravado nem logado (se houver).
3. **<Regra de privacidade>** (ex.: dados pessoais criptografados em repouso, com retenção definida).
4. **<Regra de log>** (ex.: logs sempre mascarados via `<Mascarador>`).
5. **<Regra de integração>** (ex.: toda mensagem enviada é validada contra o contrato nos testes e no CI).

## Arquitetura (ADR-0001, ADR-000N)

<Estrutura decidida no ADR-0001. Exemplo para portas e adaptadores:>

```
<raiz>/
  core/                 modelo de domínio, portas, casos de uso. Sem framework, sem banco, sem tipos externos.
  adapters/comum/       utilidades comuns aos adaptadores.
  adapters/<integração>/ ÚNICO lugar com o protocolo de <integração>. Público só a fábrica.
  adapters/<banco>/     repositórios e migrações.
  app/                  composição (Main), API pública, agendamento.
```

- <Regra de portas>.
- <Regra de casos de uso e transação>.
- **Teste de arquitetura no CI:** <regras de importação>.

## Modelo de domínio (ADR-000N)

- **Agregados:** <lista por contexto>. Referência entre agregados só por ID.
- **Raiz com intenção:** construtor privado + fábrica, campo `versao`, métodos com nome do negócio.
- **Eventos** no passado, gravados na outbox: <lista>. Evento novo só com consumidor.

## Camada de dados (ADR-000N)

- <Regra de trava>.
- <Restrições obrigatórias>.
- <Outbox>.
- <Tipos: dinheiro, tempo, chaves>.

## Produção (ADR-000N)

- <Clientes HTTP e tempos limite>.
- <Disjuntores e falhar rápido>.
- <Health checks>.
- <Campos de log; nada de dado pessoal em log, métrica ou trace>.
- Teste de carga só contra simulador. Experimentos de falha são planejados, não executados pelo agente.

## Cliente (ADR-000N)

- <Orçamento de desempenho, cache, tempo real>.

## Comandos

```bash
<build>
<testes>
<subir a aplicação>
```

- Nunca leia, imprima ou versione `.env` ou outros arquivos de segredo.

## Como trabalhar

- Teste primeiro nas regras críticas e nas de estado.
- Prefira tipos fortes a `String` solto.
- Marque suposições com `SUPOSIÇÃO:` e perguntas com `PERGUNTA EM ABERTO:`.
- Mudança que contradiga um ADR: pare e proponha a revisão do ADR antes do código.
