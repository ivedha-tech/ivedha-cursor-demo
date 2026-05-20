# Implementation plan

_Generated during live demo Step 2 (Plan mode). Replace this stub with the agent output._

## Monorepo layout

- `frontend/` — Vite React TypeScript
- `backend/` — Go chi server
- `e2e/` — Playwright

## API routes (v0.1)

See `docs/prd/PRD.md` and `backend/api/openapi.yaml`.

## Frontend routes

- `/` — catalog
- `/products/:id` — detail
- `/cart` — cart
- `/checkout` — checkout form
- `/checkout/success` — confirmation
- `/orders` — order history

## Build order

E1 → E2 → E3 → E4 → E5
