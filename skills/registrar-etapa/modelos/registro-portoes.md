<!-- Modelo do registro de portões. Vira docs/registro-portoes.md. Uma linha por portão executado. -->

# Registro de portões

Resultado de cada portão definido nos ADRs. O código de uma fatia só é dado como pronto quando todos os portões
aplicáveis estão aprovados aqui.

## Portões definidos

| Portão | ADR | O que precisa ser verdade | Como se confere |
| --- | --- | --- | --- |
| Aceite do código | ADR-00NN §n | <build verde, suíte abaixo de N s, revisão de nomes> | CI + revisão registrada |
| Bala traçante | ADR-00NN §n | <fatia de ponta a ponta no CI, rollback em menos de N min> | Ensaio cronometrado |
| Profundidade | ADR-00NN §n | <perguntas do anexo de revisão de profundidade> | Revisão registrada |
| Rede de segurança | ADR-00NN §n | <relatório de portabilidade e caracterização> | Revisão registrada |
| Refatorações | ADR-00NN §n | <relatório de refatorações da fatia> | Revisão registrada |
| Documentação | ADR-00NN §n | <verificador de documentos verde> | CI |

## Execuções

| Data | Fatia ou versão | Portão | Resultado | Responsável | Evidência |
| --- | --- | --- | --- | --- | --- |
| AAAA-MM-DD | <...> | <...> | Aprovado / Reprovado | <nome> | <link do CI, commit, documento> |
