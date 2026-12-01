# Como contribuir

## Antes de começar

- Tenha `git`, `python3` (só a biblioteca padrão), `jq` e o Claude Code instalados.
- Leia [como a metodologia funciona](como-funciona.md) e o `SKILL.md` da skill que vai mudar.

## Mudar uma ficha, uma referência ou um modelo

1. Edite o arquivo em `skills/<skill>/etapas/`, `referencias/` ou `skills/registrar-etapa/modelos/`.
2. Rode os testes dos scripts e o validador:

   ```bash
   bash tests/testar-scripts.sh
   scripts/validar-pacote.sh
   ```

   Confirme que os dois terminam em `OK`.
3. Acrescente a mudança no `CHANGELOG.md`. Mudança de questionário é versão menor; mudança no ritual ou no
   formato do checklist (quebra projetos em andamento) é versão maior. Atualize `version` em
   `.claude-plugin/plugin.json`.
4. Commit em Conventional Commits, descrição em português: `feat(skills): ...`, `fix(skills): ...`,
   `docs: ...`.

## Mudar o comportamento de uma skill

Os `SKILL.md` das quatro skills próprias têm até 150 linhas (o validador confere). Instrução ao agente vai no
`SKILL.md`, no imperativo e sem o porquê; explicação para pessoas vai em `docs/`.

Depois de mudar, ensaie num projeto de brinquedo com o plugin local:

```bash
claude --plugin-dir /caminho/para/metodologia
```

Confirme que a skill ainda para antes do "aprovado" e que `registrar-etapa` só registra itens aprovados.

## Atualizar uma lente de terceiros

As lentes da wondelai entram sem edição, congeladas num commit (ver `NOTICE.md`). Para trazer outra versão:

```bash
scripts/atualizar-lentes.sh clean-code            # commit mais recente da origem
scripts/atualizar-lentes.sh clean-code <commit>   # um commit específico
```

O script mostra o diff do `SKILL.md` e atualiza o `NOTICE.md`. Leia o diff: se o questionário mudou, as notas
de projetos antigos deixam de ser comparáveis. Commite a atualização sozinha, com `feat(lentes): ...`.

## Mudar os diagramas

A fonte dos diagramas é `docs/img/fluxo.drawio`, com duas páginas. Abra no draw.io, edite e exporte cada página de
novo como SVG editável:

```bash
/Applications/draw.io.app/Contents/MacOS/draw.io -x -f svg -e -p 1 -o docs/img/fluxo-etapas.svg docs/img/fluxo.drawio
/Applications/draw.io.app/Contents/MacOS/draw.io -x -f svg -e -p 2 -o docs/img/fluxo-ritual.svg docs/img/fluxo.drawio
```

Mantenha `convertToSvg=1` no estilo das caixas: é o que faz o texto sair como texto SVG, legível no GitHub.

## Termos proibidos

O validador procura, palavra por palavra, os termos listados em `~/.config/metodologia/termos-proibidos.txt`
(um por linha). Use para impedir que nomes de clientes ou projetos privados entrem no repositório. O arquivo fica
fora do repositório de propósito.
