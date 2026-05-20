---
name: shop-conventions
description: ShopFlow monorepo conventions for React frontend and Go backend structure, naming, and JSON error shape. Use when implementing features, reviewing structure, or onboarding to the demo codebase.
---

# ShopFlow Conventions

## Repository layout

- `frontend/` — Vite React TypeScript SPA
- `backend/` — Go module, `cmd/server/main.go`, `internal/handlers`, `internal/store`
- `e2e/` — Playwright tests only
- `docs/prd/PRD.md` — source of truth for features

## Go backend

- Module path: `github.com/shopflow/demo` (adjust per demo folder)
- Router: chi; mount API at `/api/v1`
- Handlers live in `internal/handlers/`; business logic in `internal/store/`
- Errors: `{"error":{"code":"not_found","message":"..."}}` with appropriate HTTP status
- Use `log/slog` for structured logs on order creation
- Write table-driven tests in `*_test.go` next to handlers

## React frontend

- Feature folders under `frontend/src/features/<name>/`
- Shared API client: `frontend/src/lib/api.ts` — no raw `fetch` in presentational components
- Use TypeScript types mirroring API JSON
- Environment: `VITE_API_URL` defaults to `http://localhost:8080`

## Naming

- API: snake_case JSON fields (`image_url` optional) or consistent camelCase — pick one per project and document in OpenAPI
- React components: PascalCase files
- `data-testid`: kebab-case (`product-card`, `add-to-cart-btn`)

## Demo scope

Do not add auth, payments, or admin unless PRD is updated.
