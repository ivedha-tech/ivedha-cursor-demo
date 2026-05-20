---
name: shop-go-api
description: Implements ShopFlow Go HTTP handlers, chi middleware, store layer, and OpenAPI updates. Use when building or changing backend API endpoints for the ecommerce demo.
---

# ShopFlow Go API

## Handler pattern

1. Parse path/query/body
2. Call `store` methods
3. Map errors to JSON error contract
4. Return JSON with correct status

## Middleware stack

- Request ID
- CORS for `http://localhost:5173`
- Session cookie or `X-Session-Id` for cart/orders demo

## OpenAPI

- Maintain `backend/api/openapi.yaml`
- After changes, remind user to run `make swagger`

## New endpoint checklist

- [ ] Route registered in `cmd/server/main.go`
- [ ] Handler + tests
- [ ] Store method
- [ ] OpenAPI path documented
- [ ] Sample curl in PR or agent response

## Seed data

Provide 6–12 sample products in store init for catalog demos.
