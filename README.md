# demo02 — Live audience demo

Build **ShopFlow** from PRD → Plan → features in this folder during the presentation. ShopFlow is a B2C ecommerce demo: product catalog, cart, checkout stub, and order history — React SPA + Go API, no accounts or real payments.

**Start:** Open this folder in Cursor → follow [`../DEMO-MASTER-CHECKLIST.md`](../DEMO-MASTER-CHECKLIST.md) and [`CHECKLIST.md`](CHECKLIST.md).

Reset `frontend/` (beyond bootstrap), feature code in `backend/`, and `e2e/tests/` before going live; keep `docs/` and `.cursor/` from rehearsal.

## Quick start

```bash
make install   # frontend + Playwright deps
make dev       # API :8080, Vite :5173
make test      # Go unit tests
make swagger   # preview OpenAPI (backend/api/openapi.yaml)
make e2e       # Playwright (headed: make e2e-headed)
make ptcf-strict   # workshop: block non-PTCF prompts (make ptcf-warn to undo)
```

| Command | Purpose |
|---------|---------|
| `make dev` | Run backend and frontend together |
| `make swagger` | Browse REST contract under `/api/v1` |
| `make e2e-headed` | Live demo of browser tests |
| `make ptcf-strict` / `make ptcf-warn` | Toggle PTCF hook block vs reminder |

## Docs

- PRD: [`docs/prd/PRD.md`](docs/prd/PRD.md)
- Architecture: [`docs/architecture/`](docs/architecture/)
- PTCF prompts: [`docs/prompts/`](docs/prompts/)
