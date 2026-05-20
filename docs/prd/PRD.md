# ShopFlow — Product Requirements (v0.1)

## 1. Overview

| Field | Value |
|-------|-------|
| Product | ShopFlow |
| Version | 0.1 |
| Owner | Demo team |
| Last updated | 2026-05-19 |

### 1.1 Problem

Shoppers need a fast, simple way to browse products, manage a cart, and complete a checkout without account friction — for demos and MVPs.

### 1.2 Solution

ShopFlow is a B2C ecommerce SPA backed by a Go API: catalog, product detail, session cart, checkout stub, and order history.

### 1.3 Goals

- Demonstrate Cursor workflow from PRD → Plan → feature slices → E2E → PR
- Ship five epics in thin vertical slices
- Keep storage simple (in-memory or SQLite)

### 1.4 Non-goals

- User accounts and login
- Payment processing (Stripe, etc.)
- Admin CMS
- Email notifications

## 2. Users

| Persona | Need |
|---------|------|
| Shopper | Browse, cart, checkout, view orders |
| Operator | N/A in v0.1 |

## 3. Epics and acceptance criteria

### 3.1 E1 — Product catalog

**User story:** As a shopper, I can browse and search products so I can find what I want.

**Acceptance criteria:**

- [ ] `GET /api/v1/products` returns JSON list: `id`, `name`, `price`, `imageUrl`, `category`, `description`, `stock`
- [ ] Query `?q=` filters by name (case-insensitive)
- [ ] Frontend: responsive product grid
- [ ] Search input filters products
- [ ] Empty state when no matches
- [ ] `data-testid`: `product-grid`, `product-card`, `search-input`

### 3.2 E2 — Product detail

**User story:** As a shopper, I can view product details before adding to cart.

**Acceptance criteria:**

- [ ] `GET /api/v1/products/{id}` returns product or 404 with error JSON
- [ ] Route `/products/:id` works on refresh
- [ ] Shows stock status (in stock / out of stock)
- [ ] `data-testid`: `product-detail`, `add-to-cart-btn`

### 3.3 E3 — Cart

**User story:** As a shopper, I can add items and see my cart total.

**Acceptance criteria:**

- [ ] `GET /api/v1/cart` returns items, subtotal, item count
- [ ] `POST /api/v1/cart/items` body: `{ "productId", "quantity" }`
- [ ] Header badge shows count
- [ ] Cart drawer or page with line items
- [ ] Session via cookie or `X-Session-Id`
- [ ] `data-testid`: `cart-badge`, `cart-drawer`, `cart-checkout-btn`

### 3.4 E4 — Checkout (stub)

**User story:** As a shopper, I can submit checkout and get confirmation.

**Acceptance criteria:**

- [ ] `POST /api/v1/orders` body: `{ "name", "email", "address" }`
- [ ] Response: `{ "orderId", "total", "status" }`
- [ ] Cart cleared or archived after order
- [ ] Success page at `/checkout/success`
- [ ] `data-testid`: `checkout-form`, `checkout-submit`

### 3.5 E5 — Order history

**User story:** As a shopper, I can see orders from my session.

**Acceptance criteria:**

- [ ] `GET /api/v1/orders` returns session orders
- [ ] Page `/orders` lists id, date, total, status
- [ ] Link from success page to orders
- [ ] `data-testid`: `orders-list`, `order-row`

## 4. Technical constraints

- API prefix: `/api/v1`
- Errors: `{ "error": { "code": "string", "message": "string" } }`
- CORS: `http://localhost:5173`
- OpenAPI: `backend/api/openapi.yaml`; `make swagger`
- E2E: Playwright with `data-testid`

## 5. Out of scope (v0.1)

Auth, payments, admin, email.
