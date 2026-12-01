# Incluído por tests/testar-scripts.sh.
roda skills/qualidade-codigo/scripts/verificar-docs.sh tests/fixtures/docs-ok
confere "verificar-docs: docs-ok passa" '[ $CODIGO -eq 0 ] && [ "$(tail -1 <<<"$SAIDA")" = "verificar-docs: OK" ]'
roda skills/qualidade-codigo/scripts/verificar-docs.sh tests/fixtures/docs-ruim
confere "verificar-docs: docs-ruim falha com 8 problemas" '[ $CODIGO -eq 1 ] && [ "$(tail -1 <<<"$SAIDA")" = "verificar-docs: 8 problema(s)" ]'
for regra in link claude-ai aguardando indice abertas id delega codificacao; do
  confere "verificar-docs: regra $regra acusada" 'grep -q ": $regra: " <<<"$SAIDA"'
done
MODELO=$(mktemp -d); mkdir -p "$MODELO/docs/adr"
cp skills/arquitetura/referencias/checklist.md "$MODELO/docs/checklist-arquitetura.md"
cp skills/qualidade-codigo/referencias/checklist.md "$MODELO/docs/checklist-qualidade.md"
cp skills/registrar-etapa/modelos/pendencias.md "$MODELO/docs/pendencias.md"
cp skills/registrar-etapa/modelos/registro-portoes.md "$MODELO/docs/registro-portoes.md"
roda skills/qualidade-codigo/scripts/verificar-docs.sh "$MODELO"
confere "verificar-docs: projeto montado com os modelos passa" '[ $CODIGO -eq 0 ]'
[ $CODIGO -eq 0 ] || echo "$SAIDA" | sed 's/^/      /'
rm -rf "$MODELO"
