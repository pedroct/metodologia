#!/usr/bin/env bash
# Confere a documentação de um projeto que segue a metodologia. A etapa 0 da qualidade o copia para scripts/ do projeto.
# Uso: scripts/verificar-docs.sh [raiz]   (padrão: a pasta acima deste script)
# Pastas ignoradas: pastas ocultas, node_modules, vendor, target, build, dist e as listadas, uma por linha, em
# .verificar-docs-ignorar na raiz.
# Regras:
#   link        link relativo que não aponta para um arquivo existente
#   claude-ai   link para claude.ai fora de uma linha "Original:" (documento sem cópia local)
#   aguardando  revisão em docs/revisoes/ que ainda diz "Aguardando aprovação" ou "Status: em análise"
#   codificacao arquivo .md que não está em UTF-8
#   indice      ADR em docs/adr/ que não está no índice docs/adr/README.md
#   abertas     "Abertas: N" em docs/pendencias.md diferente do número de linhas com estado Aberta
#   id          identificador S-nn, P-nn, T-nn ou E-nn que não existe em docs/pendencias.md nem docs/experimentos.md
#   delega      ADR que manda ler o "documento da etapa" em vez de trazer o conteúdo (use um anexo)
# Saída: "<arquivo>:<linha>: <regra>: <mensagem>" por problema e, no fim, "verificar-docs: OK" ou
# "verificar-docs: N problema(s)" (código 1).
set -euo pipefail
RAIZ="${1:-$(cd "$(dirname "$0")/.." && pwd)}"
exec python3 -I - "$RAIZ" <<'PY'
import glob, os, re, sys
from urllib.parse import unquote

os.chdir(sys.argv[1])
ignoradas = []
if os.path.exists(".verificar-docs-ignorar"):
    with open(".verificar-docs-ignorar", encoding="utf-8") as f:
        ignoradas = [l.strip().rstrip("/") + "/" for l in f if l.strip() and not l.startswith("#")]

problemas = []
def problema(arquivo, linha, regra, msg):
    problemas.append(f"{arquivo}:{linha}: {regra}: {msg}")

PADRAO_IGNORADAS = {"node_modules", "vendor", "target", "build", "dist"}

def ler(p):
    try:
        with open(p, encoding="utf-8") as f:
            return f.read()
    except UnicodeDecodeError:
        problema(p, 1, "codificacao", "arquivo não está em UTF-8")
        return ""

def arquivos_md():
    for pasta, dirs, nomes in os.walk("."):
        dirs[:] = sorted(d for d in dirs if not d.startswith(".") and d not in PADRAO_IGNORADAS)
        for n in sorted(nomes):
            if n.endswith(".md"):
                p = os.path.relpath(os.path.join(pasta, n))
                if not any(p.startswith(i) for i in ignoradas):
                    yield p

def linhas_fora_de_codigo(caminho):
    em_codigo = False
    for i, linha in enumerate(ler(caminho).splitlines(), 1):
        if linha.lstrip().startswith("```"):
            em_codigo = not em_codigo
            continue
        if not em_codigo:
            yield i, re.sub(r"`[^`]*`", "", linha)

LINK = re.compile(r"\]\(([^)\s]+)(?:\s+\"[^\"]*\")?\)")
ID = re.compile(r"(?<![\w-])([SPTE]-\d{2})(?![\w-])")
INVENTARIOS = ("docs/pendencias.md", "docs/experimentos.md")

ids_conhecidos = set()
for fonte in INVENTARIOS:
    if os.path.exists(fonte):
        ids_conhecidos |= set(re.findall(r"^\|\s*([SPTE]-\d{2})\s*\|", ler(fonte), re.M))

for arq in arquivos_md():
    eh_revisao = arq.startswith("docs/revisoes/")
    eh_adr = re.match(r"docs/adr/\d{4}-", arq) is not None
    for n, linha in linhas_fora_de_codigo(arq):
        for alvo in LINK.findall(linha):
            if re.match(r"^(https?:|mailto:|#)", alvo):
                continue
            caminho = unquote(alvo.split("#", 1)[0])
            if caminho and not os.path.exists(os.path.normpath(os.path.join(os.path.dirname(arq), caminho))):
                problema(arq, n, "link", f"link quebrado: {alvo}")
        for m in re.finditer(r"claude\.ai/(?:code/)?artifact/[\w-]+", linha):
            if not linha.lstrip("> *-").startswith("Original:"):
                problema(arq, n, "claude-ai", f"link para claude.ai sem cópia local: {m.group(0)}")
        if eh_revisao and re.match(r"\s*\**(Aguardando aprova|Status:\**\s*em análise)", linha):
            problema(arq, n, "aguardando", "revisão ainda sem aprovação registrada")
        if arq not in INVENTARIOS:
            for m in ID.finditer(linha):
                if m.group(1) not in ids_conhecidos and not re.search(r"nov[ao]s? $", linha[:m.start()]):
                    problema(arq, n, "id", f"{m.group(1)} não existe no inventário nem nos experimentos")
        sem_citacao = re.sub(r'"[^"]*"', "", linha)
        if eh_adr and re.search(r"(?<!\[)documento da etapa", sem_citacao, re.I):
            problema(arq, n, "delega", "ADR delega a uma revisão; mova o conteúdo para um anexo")

indice = "docs/adr/README.md"
if os.path.exists(indice):
    citados = {os.path.basename(a.split("#")[0]) for a in LINK.findall(ler(indice))}
    for p in sorted(glob.glob("docs/adr/[0-9][0-9][0-9][0-9]-*.md")):
        if os.path.basename(p) not in citados:
            problema(indice, 1, "indice", f"{os.path.basename(p)} não está no índice")
elif glob.glob("docs/adr/[0-9][0-9][0-9][0-9]-*.md"):
    problema(indice, 1, "indice", "índice de ADRs não existe")

pend = "docs/pendencias.md"
if os.path.exists(pend):
    texto = ler(pend)
    m = re.search(r"Abertas:\s*\**\s*(\d+)", texto)
    abertas = len(re.findall(r"^\|\s*[SPTE]-\d{2}\s*\|(?:[^|\n]*\|)*?\s*Aberta[^|\n]*\|", texto, re.M))
    if not m:
        problema(pend, 1, "abertas", "falta a linha \"Abertas: N\"")
    elif int(m.group(1)) != abertas:
        problema(pend, 1, "abertas", f"\"Abertas: {m.group(1)}\", mas a tabela tem {abertas} linha(s) abertas")

for p in problemas:
    print(p)
if problemas:
    print(f"verificar-docs: {len(problemas)} problema(s)")
    sys.exit(1)
print("verificar-docs: OK")
PY
