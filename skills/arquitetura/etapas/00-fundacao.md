# Etapa 0: Fundação e DDD estratégico

**Objetivo:** ter algo concreto para revisar, já com a língua e as fronteiras do negócio. Não precisa estar
certo, precisa estar escrito.

**Lente:** `domain-driven-design`

Use a lente só na parte estratégica (agregados e eventos ficam para a etapa 3). Opcional, se instalada:
`engineering:architecture` para estruturar o ADR-0001.

## Entradas

- Descrição do problema e de quem usa o sistema.
- Documentação das integrações externas (APIs, normas, contratos), copiada para a pasta do projeto.
- Restrições conhecidas: regulatórias, de equipe, de prazo, de quem vai escrever o código.
- Acesso a especialistas do negócio, nem que seja por uma lista de perguntas.

## Ordem dentro da etapa

0. **Parâmetros e perfil do projeto** ([04-adaptacao.md](../referencias/perfil.md)): idioma, arquivo de regras do
   agente, quem aprova, e quais etapas serão completas, leves ou puladas. Registre no checklist.
1. **Guia de domínio** em `docs/guia/` ([modelo](../../registrar-etapa/modelos/guia-dominio.md)): conceitos, fluxos, integrações,
   problemas conhecidos, escopo. Cada afirmação não testada marcada como *confirmar*.
2. **DDD estratégico**, como seção do guia (`docs/guia/00-dominio.md`) ou documento de etapa
   (`docs/revisoes/AAAA-MM-DD-revisao-ddd-estrategico.md`):
   - **glossário** (termo, significado, nome na integração externa, observação) e ambiguidades resolvidas;
   - **subdomínios** classificados (principal, de suporte, genérico) e onde investir;
   - **contextos delimitados** e o mapa entre eles (núcleo compartilhado, camada anticorrupção, cliente e
     fornecedor), cada um com o pacote ou módulo previsto;
   - perguntas de vocabulário para os especialistas.
3. **ADR-0001** ([modelo](../../registrar-etapa/modelos/adr.md)): contexto com as restrições, arquitetura (com diagrama e com os
   módulos **por contexto**, não só por camada técnica), stack em tabela, **regras obrigatórias desde o
   primeiro dia**, alternativas de stack rejeitadas, consequências e ordem de implementação sugerida.
4. **`CLAUDE.md` inicial** ([modelo](../../registrar-etapa/modelos/claude-md.md)): idioma, glossário (ou link), regras obrigatórias,
   estrutura prevista e "como trabalhar".

## Perguntas que a fundação precisa responder

| # | Pergunta |
| --- | --- |
| 1 | Qual é o requisito que, se falhar, causa o maior dano (dinheiro, dado, reputação)? |
| 2 | Quais restrições são inegociáveis e de onde vêm? |
| 3 | Que formato têm as integrações e quais erros só aparecem nelas? |
| 4 | Um especialista do negócio lê o glossário e reconhece a própria língua? |
| 5 | Qual é o subdomínio principal, onde o negócio se diferencia? |
| 6 | Quais são os contextos delimitados e como eles se relacionam? |
| 7 | Quem escreve e quem revisa o código? |
| 8 | Por que esta stack e não as duas ou três alternativas óbvias? |
| 9 | Que regras valem desde o primeiro commit? |
| 10 | O que bloqueia o início (credencial, schema, contrato)? |

## Armadilhas

- Começar pelas revisões sem ADR-0001: elas viram opinião sobre o vazio.
- Guia de domínio que copia a documentação do fornecedor em vez de organizá-la na ordem de uso.
- Glossário inventado pela equipe técnica, ou copiado do vocabulário do fornecedor.
- Transformar contexto delimitado em microsserviço. Contexto é fronteira de modelo, não de deploy.
- Alternativas "de enfeite", sem contras reais da escolha feita.
