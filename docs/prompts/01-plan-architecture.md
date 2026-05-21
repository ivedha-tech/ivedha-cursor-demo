## Persona

You are a principal engineer planning ShopFlow, a React + Go ecommerce monorepo for a live Cursor demo.

## Task

Create an **implementation plan only** — do not write application code yet.

Cover:

1. Folder structure for `frontend/`, `backend/`, `e2e/`
2. Go package layout (`cmd/server`, `internal/handlers`, `internal/store`)
3. Complete API route table for E1–E5 from PRD section 3
4. React route map and feature folder structure
5. Session strategy for cart/orders (cookie or header)
6. Test strategy: Go table tests per handler; Playwright per epic
7. Recommended build order: E1 → E2 → E3 → E4 → E5

## Context

@docs/prd/PRD.md
@docs/architecture/architecture-brief.md

Constraints:

- API prefix `/api/v1`
- In-memory or SQLite storage
- OpenAPI at `backend/api/openapi.yaml`
- Vite dev server port 5173, API port 8080

## Format

Write the plan as markdown suitable for saving to `docs/architecture/implementation-plan.md`.

Include a mermaid diagram for request flow (catalog → cart → checkout).

List risks and demo shortcuts (e.g., seed data, no auth).
