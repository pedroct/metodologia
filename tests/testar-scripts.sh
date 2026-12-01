#!/usr/bin/env bash
# Testa os scripts do pacote contra as fixtures. Uso: bash tests/testar-scripts.sh
set -uo pipefail
cd "$(dirname "$0")/.."
export METODOLOGIA_TERMOS=tests/fixtures/termos.txt
falhas=0
confere() { # descrição, condição
  if eval "$2"; then echo "ok   - $1"; else echo "FALHA - $1"; falhas=$((falhas+1)); fi
}
roda() { # script, raiz -> define SAIDA e CODIGO
  SAIDA=$(bash "$1" "$2" 2>&1); CODIGO=$?
}

roda scripts/validar-pacote.sh tests/fixtures/pacote-ok
confere "validar-pacote: pacote-ok passa" '[ $CODIGO -eq 0 ] && [ "$(tail -1 <<<"$SAIDA")" = "validar-pacote: OK" ]'

roda scripts/validar-pacote.sh tests/fixtures/pacote-ruim
confere "validar-pacote: pacote-ruim falha com 8 problemas" '[ $CODIGO -eq 1 ] && [ "$(tail -1 <<<"$SAIDA")" = "validar-pacote: 8 problema(s)" ]'
for regra in frontmatter tamanho link lente nome-antigo licenca termo manifesto; do
  confere "validar-pacote: regra $regra acusada" 'grep -q ": $regra: " <<<"$SAIDA"'
done

if [ -f tests/testar-verificar-docs.inc ]; then source tests/testar-verificar-docs.inc; fi

echo
if [ $falhas -gt 0 ]; then echo "testar-scripts: $falhas falha(s)"; exit 1; fi
echo "testar-scripts: OK"
