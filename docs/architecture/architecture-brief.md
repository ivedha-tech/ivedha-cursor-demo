# ShopFlow — Architecture Brief

Reference for Plan mode and Draw.io diagram generation.

## System context

- **Browser** — React SPA (Vite dev server, port 5173)
- **API** — Go HTTP service (chi, port 8080)
- **Storage** — In-memory maps or SQLite file (`shopflow.db`) for demo
- **External** — None in v0.1 (no payment gateway)

## Request flow (happy path)

1. User loads SPA → static assets from Vite
2. SPA calls `GET /api/v1/products` → Go handler → store → JSON
3. User adds to cart → `POST /api/v1/cart/items` with session header or cookie
4. Checkout → `POST /api/v1/orders` → clears or archives cart → returns order id

## Monorepo layout

```
./
├── frontend/     # React UI, api client module
├── backend/      # Go cmd/server, internal/handlers, internal/store
├── e2e/          # Playwright specs
├── docs/         # PRD, prompts, architecture exports
└── Makefile      # dev, test, swagger, e2e
```

## API surface (v0.1)

| Method | Path | Purpose |
|--------|------|---------|
| GET | /health | Health check |
| GET | /api/v1/products | List/search products |
| GET | /api/v1/products/{id} | Product detail |
| GET | /api/v1/cart | Get cart |
| POST | /api/v1/cart/items | Add line item |
| POST | /api/v1/orders | Create order |
| GET | /api/v1/orders | List orders (session) |

## Diagram prompts (Draw.io MCP)

Ask the agent to produce:

1. **C4 context** — User, ShopFlow SPA, ShopFlow API, Database
2. **Sequence** — Add to cart → checkout → order created

Save exports under `docs/architecture/` with clear filenames.
