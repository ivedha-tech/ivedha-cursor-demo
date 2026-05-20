---
name: shop-playwright-e2e
description: Writes Playwright E2E tests for ShopFlow using data-testid selectors, Page Object pattern, and headed runs for live demos. Use when adding or fixing e2e tests after a feature slice.
---

# ShopFlow Playwright E2E

## Location

Tests live in `e2e/tests/`. Config: `e2e/playwright.config.ts`.

## Conventions

- Base URL: `http://localhost:5173`
- Prefer `getByTestId` over CSS selectors
- One spec file per epic: `catalog.spec.ts`, `cart.spec.ts`, etc.
- Use `test.beforeEach` to seed cart via API when faster than UI clicks

## Live demo

Run headed for audience:

```bash
make e2e-headed
```

## Minimum coverage per epic

| Epic | Spec |
|------|------|
| E1 | Grid visible, search filters |
| E2 | Detail page loads |
| E3 | Add to cart updates badge |
| E4 | Checkout shows success |
| E5 | Orders list shows created order |

## Playwright MCP (optional)

For exploratory testing during demo, use Playwright MCP to click through before committing spec files.
