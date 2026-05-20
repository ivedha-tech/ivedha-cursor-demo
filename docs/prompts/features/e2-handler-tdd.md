## Persona

Go engineer practicing TDD on ShopFlow.

## Task

For E2 product detail, **write handler tests first**, then implement until green.

1. Add failing tests in `backend/internal/handlers/products_test.go` for 200 and 404
2. Implement handler and store methods
3. Run `make test` until pass

Do not change frontend until backend tests pass.

## Context

@docs/prd/PRD.md section 3.2
@docs/architecture/implementation-plan.md

## Format

- Test names added
- Final `go test` output summary
- Then minimal frontend route (optional in same PR)
