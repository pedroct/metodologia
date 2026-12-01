#!/usr/bin/env bash
# Confere a forma do pacote de skills: frontmatter, tamanho, links, lentes, nomes antigos, licenças,
# termos proibidos e manifestos.
# Uso: scripts/validar-pacote.sh [raiz]   (padrão: a raiz deste repositório)
# Termos proibidos: um por linha em $METODOLOGIA_TERMOS (padrão: ~/.config/metodologia/termos-proibidos.txt).
# Saída: "<arquivo>:<linha>: <regra>: <mensagem>" por problema e, no fim, "validar-pacote: OK" ou
# "validar-pacote: N problema(s)" (código 1).
set -euo pipefail
RAIZ="${1:-$(cd "$(dirname "$0")/.." && pwd)}"
TERMOS="${METODOLOGIA_TERMOS:-$HOME/.config/metodologia/termos-proibidos.txt}"
exec python3 -I - "$RAIZ" "$TERMOS" <<'PY'
import json, os, re, sys

raiz, arquivo_termos = sys.argv[1], os.path.abspath(sys.argv[2])
os.chdir(raiz)

PROPRIAS = {"arquitetura", "qualidade-codigo", "registrar-etapa", "portao"}
LIMITE_LINHAS = 150
IGNORADAS = {".git", ".superpowers", "node_modules"}
FIXTURES = os.path.join("tests", "fixtures")

problemas = []
def problema(arquivo, linha, regra, msg):
    problemas.append(f"{arquivo}:{linha}: {regra}: {msg}")

def todos_os_arquivos():
    for pasta, dirs, nomes in os.walk("."):
        dirs[:] = sorted(d for d in dirs if d not in IGNORADAS)
        rel = os.path.relpath(pasta)
        if rel == FIXTURES or rel.startswith(FIXTURES + os.sep):
            dirs[:] = []
            continue
        for n in sorted(nomes):
            if n != ".DS_Store":
                yield os.path.relpath(os.path.join(pasta, n))

def ler(p):
    try:
        with open(p, encoding="utf-8") as f:
            return f.read()
    except (UnicodeDecodeError, OSError):
        return None

def linhas_fora_de_codigo(texto):
    em_codigo = False
    for i, linha in enumerate(texto.splitlines(), 1):
        if linha.lstrip().startswith("```"):
            em_codigo = not em_codigo
            continue
        if not em_codigo:
            yield i, linha

def frontmatter(texto):
    m = re.match(r"---\n(.*?)\n---(\n|$)", texto, re.S)
    return m.group(1) if m else None

def campo(fm, nome):
    m = re.search(rf"^{nome}:[ \t]*(.*)$", fm, re.M)
    if not m:
        return None
    valor = m.group(1).strip().strip("'\"")
    if valor in ("", ">", "|", ">-", "|-"):
        resto = fm[m.end():].split("\n")
        valor = " ".join(l.strip() for l in resto[1:] if l.startswith((" ", "\t"))).strip() if valor else ""
    return valor

arquivos = list(todos_os_arquivos())
md = [a for a in arquivos if a.endswith(".md")]

# frontmatter, tamanho, licenca
terceiros = set()  # pastas de lentes de terceiros: incluídas sem edição, links não conferidos
for skill in sorted(a for a in arquivos if re.fullmatch(r"skills/[^/]+/SKILL\.md", a)):
    pasta = skill.split("/")[1]
    texto = ler(skill) or ""
    fm = frontmatter(texto)
    if fm is None:
        problema(skill, 1, "frontmatter", "sem frontmatter YAML")
        continue
    if campo(fm, "name") != pasta:
        problema(skill, 1, "frontmatter", f"name deve ser '{pasta}'")
    if not campo(fm, "description"):
        problema(skill, 1, "frontmatter", "description vazia")
    if pasta in PROPRIAS and len(texto.splitlines()) > LIMITE_LINHAS:
        problema(skill, 1, "tamanho", f"{len(texto.splitlines())} linhas (limite {LIMITE_LINHAS})")
    if re.search(r"^\s*author:\s*['\"]?wondelai", fm, re.M) and not os.path.exists(f"skills/{pasta}/LICENSE"):
        problema(skill, 1, "licenca", "lente da wondelai sem LICENSE na pasta")
    if re.search(r"^\s*author:\s*['\"]?wondelai", fm, re.M):
        terceiros.add(pasta)

LINK = re.compile(r"\]\(([^)\s]+)(?:\s+\"[^\"]*\")?\)")
LENTE = re.compile(r"^\*\*Lente:\*\*\s*`([^`]+)`")
for arq in md:
    texto = ler(arq) or ""
    eh_ficha = re.fullmatch(r"skills/[^/]+/etapas/[^/]+\.md", arq) is not None
    eh_terceiro = arq.startswith("skills/") and arq.split("/")[1] in terceiros
    eh_modelo = re.fullmatch(r"skills/[^/]+/modelos/.+\.md", arq) is not None  # links de exemplo
    for n, linha in linhas_fora_de_codigo(texto):
        sem_codigo = re.sub(r"`[^`]*`", "", linha)
        for alvo in ([] if eh_terceiro or eh_modelo else LINK.findall(sem_codigo)):
            if re.match(r"^(https?:|mailto:|#)", alvo):
                continue
            caminho = alvo.split("#", 1)[0]
            if caminho and not os.path.exists(os.path.normpath(os.path.join(os.path.dirname(arq), caminho))):
                problema(arq, n, "link", f"link quebrado: {alvo}")
        if eh_ficha:
            m = LENTE.match(linha.strip())
            if m and not os.path.exists(f"skills/{m.group(1)}/SKILL.md"):
                problema(arq, n, "lente", f"lente '{m.group(1)}' não existe em skills/")
        for antigo in ("anthropic-skills:", "../metodologia-"):
            if antigo in linha:
                problema(arq, n, "nome-antigo", f"referência antiga: {antigo}")

# termo
termos = []
if os.path.exists(arquivo_termos):
    with open(arquivo_termos, encoding="utf-8") as f:
        termos = [t.strip() for t in f if t.strip() and not t.startswith("#")]
if termos:
    padrao = re.compile(r"\b(" + "|".join(re.escape(t) for t in termos) + r")\b", re.I)
    for arq in arquivos:
        texto = ler(arq)
        if texto is None:
            continue
        for n, linha in enumerate(texto.splitlines(), 1):
            m = padrao.search(linha)
            if m:
                problema(arq, n, "termo", f"termo proibido: {m.group(1)}")

# manifesto
for manifesto in (".claude-plugin/plugin.json", ".claude-plugin/marketplace.json"):
    if os.path.exists(manifesto):
        try:
            with open(manifesto, encoding="utf-8") as f:
                json.load(f)
        except ValueError as erro:
            problema(manifesto, 1, "manifesto", f"JSON inválido: {erro}")

for p in problemas:
    print(p)
if problemas:
    print(f"validar-pacote: {len(problemas)} problema(s)")
    sys.exit(1)
print("validar-pacote: OK")
PY
