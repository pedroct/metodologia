#!/usr/bin/env bash
# Traz outra versão de uma lente da wondelai/skills para skills/<lente>/ e atualiza a linha dela no NOTICE.md.
# Uso: scripts/atualizar-lentes.sh <lente> [commit]   (padrão: o commit mais recente da origem)
# Não commita: revise o diff do questionário (SKILL.md) e commite a atualização sozinha.
set -euo pipefail
[ $# -ge 1 ] || { echo "uso: $0 <lente> [commit]" >&2; exit 2; }
LENTE="$1"; ALVO="${2:-HEAD}"
RAIZ="$(cd "$(dirname "$0")/.." && pwd)"
ORIGEM="https://github.com/wondelai/skills.git"
grep -q "^| \`$LENTE\` |" "$RAIZ/NOTICE.md" || { echo "lente '$LENTE' não está no NOTICE.md" >&2; exit 2; }

TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
git clone -q "$ORIGEM" "$TMP/origem"
cd "$TMP/origem"
COMMIT="$(git rev-parse "$ALVO")"
git checkout -q "$COMMIT"
[ -f "$LENTE/SKILL.md" ] || { echo "a origem não tem $LENTE/SKILL.md no commit $COMMIT" >&2; exit 1; }
VERSAO="$(grep -m1 -E '^[[:space:]]*version:' "$LENTE/SKILL.md" | sed -E 's/.*version:[[:space:]]*"?([^"]*)"?.*/\1/')"

rsync -a --delete --exclude .DS_Store "$LENTE/" "$RAIZ/skills/$LENTE/"
cp LICENSE "$RAIZ/skills/$LENTE/LICENSE"

cd "$RAIZ"
python3 -I - "$LENTE" "$COMMIT" "$VERSAO" <<'PY'
import re, sys
lente, commit, versao = sys.argv[1:4]
texto = open("NOTICE.md", encoding="utf-8").read()
linha = f"| `{lente}` | `{lente}/` | `{commit}` | {versao} | MIT |"
texto = re.sub(rf"^\| `{re.escape(lente)}` \|.*$", lambda _: linha, texto, flags=re.M)
open("NOTICE.md", "w", encoding="utf-8").write(texto)
PY

if git diff --quiet -- "skills/$LENTE" NOTICE.md; then
  echo "atualizar-lentes: $LENTE sem diferenças (commit $COMMIT, versão $VERSAO)"
else
  git --no-pager diff --stat -- "skills/$LENTE" NOTICE.md
  git --no-pager diff -- "skills/$LENTE/SKILL.md"
  echo "atualizar-lentes: $LENTE atualizada para $COMMIT (versão $VERSAO). Revise e commite sozinha."
fi
