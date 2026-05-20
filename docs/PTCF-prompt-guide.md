# PTCF Prompt Guide — Persona, Task, Context, Format

Use this structure for every agent prompt in the demo. The project hook `validate-ptcf.sh` checks for these four sections before your prompt is sent.

## Template

```markdown
## Persona
[Role and expertise — one short paragraph.]

## Task
[Exactly what to do — specific, bounded, references PRD section.]

## Context
@docs/prd/PRD.md
@docs/architecture/implementation-plan.md
[Paths, constraints, what not to touch.]

## Format
[How the agent should respond: bullet list, files changed, curl examples, etc.]
```

## Good example

```markdown
## Persona
Senior full-stack engineer on ShopFlow. You follow project conventions in .cursor/rules and shop-* skills.

## Task
Implement E1 Product Catalog per PRD section 3.1. Backend handler + seed data + React product grid with search.

## Context
@docs/prd/PRD.md @docs/architecture/implementation-plan.md
Use backend/ and frontend/. API prefix /api/v1. Do not implement cart or checkout yet.

## Format
- List files created or changed
- curl examples for new endpoints
- Note any follow-up items for E2
```

## Bad examples

| Issue | Example |
|-------|---------|
| Missing sections | "Build the catalog page" |
| Vague task | "Make the app better" |
| No context | Task without @PRD or paths |
| No format | No definition of done |

## Demo tip

Paste prompts from `docs/prompts/` — they are pre-written with PTCF. For ad-hoc questions during Q&A, add the four headings even if brief so the hook passes and the agent stays structured.

## Hook behavior

- **Warn mode (default):** Missing sections → reminder; prompt still sends
- **Strict mode:** `make ptcf-strict` creates `.cursor/ptcf-strict` and blocks non-PTCF prompts (80+ chars)
- **Back to warn:** `make ptcf-warn` or `make ptcf-status` to check current mode
- Alternatively set `SHOPFLOW_PTCF_STRICT=1` in the environment Cursor was launched from
