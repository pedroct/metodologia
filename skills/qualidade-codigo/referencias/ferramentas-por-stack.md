# Ferramentas por stack

O verificador de cada regra vem da stack do projeto. Exemplos:

| Função | JVM (Kotlin/Java) | .NET | Python | JavaScript/TypeScript | Go |
| --- | --- | --- | --- | --- | --- |
| Formatação | ktlint, Spotless | dotnet format | ruff format, black | Prettier | gofmt |
| Lint e complexidade | detekt, Checkstyle, PMD | analisadores Roslyn | ruff, pylint | ESLint | golangci-lint |
| Duplicação | CPD | CPD | pylint duplicate-code | jscpd | dupl |
| Cobertura | Kover, JaCoCo | coverlet | coverage.py | c8, Istanbul | go test -cover |
| Teste de mutação | PIT | Stryker.NET | mutmut | StrykerJS | go-mutesting |
| Teste de arquitetura | Konsist, ArchUnit | NetArchTest | import-linter | dependency-cruiser | go-arch-lint |
| API pública | binary-compatibility-validator | PublicApiAnalyzer | griffe | api-extractor | apidiff |
| Mensagens de commit | commitlint, script próprio | commitlint | commitizen | commitlint | commitlint |
| Documentos | Vale, markdownlint, verificador de links | idem | idem | idem | idem |
