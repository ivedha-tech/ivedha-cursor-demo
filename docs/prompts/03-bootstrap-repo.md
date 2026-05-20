## Persona

Senior full-stack engineer bootstrapping ShopFlow. Follow shop-conventions and shop-go-api / shop-react-ui skills.

## Task

Bootstrap the monorepo so `make dev`, `make test`, `make swagger`, and `make e2e` work.

**Backend (`backend/`):**

- Go module `github.com/shopflow/demo`
- chi router, CORS for localhost:5173
- `GET /health` returning `{"status":"ok"}`
- Stub `/api/v1` route group (handlers added in feature slices)
- Keep existing `backend/api/openapi.yaml` aligned

**Frontend (`frontend/`):**

- Vite + React + TypeScript
- React Router with placeholder pages: Home, Product, Cart, Checkout, Orders
- `frontend/src/lib/api.ts` with base URL from `VITE_API_URL`
- Proxy `/api` to port 8080 in `vite.config.ts`

**E2E (`e2e/`):**

- Playwright config targeting localhost:5173
- One smoke test: home page loads

**Root:**

- Ensure `Makefile` targets work: `dev`, `test`, `swagger`, `e2e`, `install`

## Context

@docs/prd/PRD.md
@docs/architecture/implementation-plan.md

Do not implement E1–E5 business logic yet — stubs only.

## Format

- List all files created or changed
- Commands to run: `make install`, `make dev`, `make test`
- curl example for `/health`
