# Deploy

Este repositório serve dois sites estáticos, cada um num projeto Cloudflare Pages separado.

| Site | Pasta | Projeto Pages | Build command | Output directory | Build watch paths (include) |
|---|---|---|---|---|---|
| geek.abizi.xyz | `docs/` (Sphinx + Furo) | `geek-abizi` | `./scripts/build-geek.sh` | `docs/build/html` | `docs/*`, `requirements.txt`, `.python-version`, `scripts/build-geek.sh` |
| abizi.xyz | `abizi/` (HTML estático) | `abizi` | *(vazio)* | `abizi` | `abizi/*` |

- Python fixado em 3.12 via `.python-version` (o mesmo que o CI usava).
- Build local do geek: `./scripts/build-geek.sh` e abrir `docs/build/html/index.html`.
- Branch de produção: `master`. Outros branches geram preview deployments em `*.pages.dev`.

## Transição

O workflow `.github/workflows/gh-pages.yml` e `docs/CNAME` mantêm o geek.abizi.xyz no GitHub Pages
até o Cloudflare estar a servir. Depois do corte, apagar os dois (o GitHub Pages deixa de funcionar
quando o repositório passa a privado num plano gratuito).
