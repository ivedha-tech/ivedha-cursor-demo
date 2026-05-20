## Persona

Senior full-stack engineer on ShopFlow. Follow shop-conventions, shop-go-api, and shop-react-ui skills.

## Task

Implement **E3 Cart** per PRD section 3.3.

**Backend:**

- Session id via cookie or `X-Session-Id`
- `GET /api/v1/cart`, `POST /api/v1/cart/items`
- In-memory cart per session

**Frontend:**

- Wire add-to-cart from product detail
- Header cart badge and cart drawer/page
- `data-testid`: `cart-badge`, `cart-drawer`, `cart-checkout-btn`

## Context

@docs/prd/PRD.md
@docs/architecture/implementation-plan.md

E1 and E2 complete. Do not implement checkout yet.

## Format

- Files changed
- curl flow: add item, get cart
- Browser verification
