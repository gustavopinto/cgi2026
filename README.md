# Site · Acessibilidade mediada por agentes na Web (CGI.br)

Site estático de uma página do projeto apoiado pelo CGI.br: ideia geral, eixos,
cronograma, slides, equipe, leituras e conferências apoiadas.

## Estrutura

```
.
├── index.html            # Página inicial (CSS e JS inline)
├── slides/               # Apresentação (HTML, PDF e imagens)
├── Dockerfile            # nginx:alpine servindo o site estático
├── nginx.conf.template   # Config nginx (porta via $PORT, /health, cache)
└── railway.toml          # Configuração de deploy no Railway
```

## Rodar localmente

```bash
python3 -m http.server 8080
# ou via Docker (igual ao Railway)
docker build -t cgi2026-site .
docker run -p 8080:8080 cgi2026-site
```

Acesse http://localhost:8080

## Deploy no Railway

1. Crie um projeto no [Railway](https://railway.com) a partir do repositório `gustavopinto/cgi2026`.
2. O `railway.toml` aponta para o `Dockerfile`; build e healthcheck (`/health`) são automáticos.
3. O Railway injeta `PORT`, consumida pelo `nginx.conf.template`.
4. Em Settings → Networking, gere um domínio público.

## Conferências

Os prazos ficam no atributo `data-deadline` de cada linha da tabela; o contador
"faltam N dias" é calculado no navegador.
