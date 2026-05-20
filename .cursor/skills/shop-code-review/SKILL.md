---
name: shop-code-review
description: Local code review checklist for ShopFlow before opening a PR. Use when reviewing a feature slice, running pre-PR review, or after agent implementation.
---

# ShopFlow Local Code Review

## Process

1. `git diff` — scope matches single PRD epic
2. `make test` — Go tests pass
3. `make e2e` — or epic-specific spec
4. Check OpenAPI matches handlers

## Checklist

### Correctness
- [ ] Matches PRD acceptance criteria for this epic only
- [ ] Edge cases: empty list, 404, invalid input

### Security
- [ ] No secrets in code
- [ ] Input validated on server

### API
- [ ] `/api/v1` prefix
- [ ] Error JSON shape consistent

### Frontend
- [ ] No fetch in leaf components
- [ ] `data-testid` on interactive elements

### Tests
- [ ] Handler unit tests added/updated
- [ ] E2E covers happy path

## Output format

Organize findings as:
- **Critical** — must fix before merge
- **Warning** — should fix
- **Suggestion** — nice to have
