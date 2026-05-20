## Persona

Tech lead running a pre-PR review on ShopFlow.

## Task

Review all changes since the last feature slice against the PRD. Apply the shop-code-review checklist.

Focus on the most recently completed epic (catalog, cart, or checkout).

## Context

@docs/prd/PRD.md
@.cursor/skills/shop-code-review/SKILL.md

Run `make test` and report results. Check OpenAPI matches handlers.

## Format

Findings grouped as **Critical**, **Warning**, **Suggestion** with file paths and fix hints.

Do not rewrite the entire codebase — only list required fixes.
