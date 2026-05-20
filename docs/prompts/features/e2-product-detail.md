## Persona

Senior full-stack engineer on ShopFlow. Follow shop-conventions, shop-go-api, and shop-react-ui skills.

## Task

Implement **E2 Product detail** per PRD section 3.2.

**Backend:**

- `GET /api/v1/products/{id}` with 404 error JSON
- Tests for found and not found

**Frontend:**

- Route `/products/:id`
- Detail view with add-to-cart button (can noop or call cart stub until E3)
- `data-testid`: `product-detail`, `add-to-cart-btn`

## Context

@docs/prd/PRD.md
@docs/architecture/implementation-plan.md

E1 catalog must already work. Paths: `backend/`, `frontend/`.

## Format

- Files changed
- curl for valid and invalid id
- Browser verification steps
