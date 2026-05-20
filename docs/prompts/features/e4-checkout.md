## Persona

Senior full-stack engineer on ShopFlow. Follow shop-conventions, shop-go-api, and shop-react-ui skills.

## Task

Implement **E4 Checkout (stub)** per PRD section 3.4.

**Backend:**

- `POST /api/v1/orders` with validation for name, email, address
- Clear cart after order; use `slog` for structured log on create
- Return `orderId`, `total`, `status`

**Frontend:**

- Checkout form and success page `/checkout/success`
- `data-testid`: `checkout-form`, `checkout-submit`

## Context

@docs/prd/PRD.md
@docs/architecture/implementation-plan.md

E3 cart required. Paths: `backend/`, `frontend/`.

## Format

- Files changed
- curl checkout example
- Sample slog log line
