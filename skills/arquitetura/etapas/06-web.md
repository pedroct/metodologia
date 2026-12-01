# Etapa 6: Cliente web ou mobile (High Performance Browser Networking)

**Pergunta:** o cliente web carrega rápido e o tempo real é eficiente?

**Quando:** só se o projeto tiver interface web, PWA, app mobile ou tempo real. Sem interface própria, pule.
Em app mobile, dê peso à rede móvel (latência alta e variável), à bateria e ao modo offline; as perguntas 1 e 4
viram orçamento de inicialização e cache local.

**Referência:** *High Performance Browser Networking* (Ilya Grigorik): latência, TCP/TLS, HTTP/2 e HTTP/3,
cache, carregamento, WebSocket, SSE.

**Lente:** `high-perf-browser`

## Questionário de diagnóstico

| # | Pergunta |
| --- | --- |
| 1 | Há orçamento de desempenho (LCP, INP, CLS, peso da página) com alvos? |
| 2 | O número de idas e voltas até o primeiro conteúdo útil foi contado e reduzido? |
| 3 | HTTP/2 ou HTTP/3, compressão e reaproveitamento de conexão estão definidos? |
| 4 | A política de cache (Cache-Control, ETag, versão nos arquivos estáticos, CDN) está escrita? |
| 5 | A API foi desenhada para o cliente (sem cascata de chamadas, payload do tamanho da tela)? |
| 6 | O mecanismo de tempo real (polling, SSE, WebSocket) foi escolhido com motivo e com reconexão? |
| 7 | Respostas lentas do backend têm estado de carregamento e resultado parcial? |
| 8 | Há medição real de usuários (RUM) além do teste de laboratório? |

## O que costuma sair (ADR "desempenho web")

Orçamento de desempenho, estratégia de renderização, política de cache e CDN, formato da API para o front,
escolha de tempo real, medição em produção.

## Armadilhas

- Otimizar o bundle antes de medir as idas e voltas.
- WebSocket onde SSE basta.
