# Adaptação a cada projeto

## Parâmetros

Os mesmos da arquitetura ([04-adaptacao.md](../../arquitetura/referencias/perfil.md)): idioma, arquivo de regras
do agente, quem escreve o código, quem aprova e onde ficam os documentos.

## Situação do código

| Situação | Efeito nas etapas |
| --- | --- |
| Nenhum código ainda | Etapas 1 a 3 decidem regras e catálogos antes do código; etapa 4 leve (só integrações externas e "não virar legado"); portões medidos na primeira fatia |
| Protótipo sem usuário | Igual ao anterior, mais a decisão "reescrever uma vez ou refatorar" e a ponte de testes do protótipo (etapas 4 e 5) |
| Código em produção | Etapa 4 completa e antes de qualquer mudança; reescrita só com motivo forte; portões medidos já na primeira mudança |
| Biblioteca ou SDK | Etapa 2 com peso maior (a interface é o produto); validação de API pública obrigatória na etapa 3; etapa 6 com documentação de referência e notas de versão |
| Projeto pequeno ou ferramenta interna | Etapas 2, 4 e 5 leves; os verificadores automáticos da etapa 3 continuam obrigatórios |

Etapa leve segue o mesmo ritual, mais curto: questionário, nota e verificadores, sem ADR novo se tudo passa.

## Ferramentas por stack

A tabela de verificadores por stack está em [ferramentas-por-stack.md](ferramentas-por-stack.md).

## Trocar ou acrescentar etapas

- **Trocar a referência:** outro livro ou guia pode servir melhor (ex.: *Effective Java*, *Fluent Python*, um guia de
  estilo da linguagem). Troque na ficha e mantenha o ritual.
- **Acrescentar etapas:** desempenho de código, acessibilidade, segurança do código (`security-review`). Encaixe pela
  regra da ordem.
