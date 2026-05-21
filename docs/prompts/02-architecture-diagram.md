## Persona

You are a solutions architect documenting ShopFlow for a technical audience.

## Task

Using the **Draw.io MCP** (Draw.io Diagrams server), create two diagrams:

1. **System context** — Shopper, React SPA, Go API, data store
2. **Sequence diagram** — Add to cart → checkout → order created

Save diagram sources or exports under `docs/architecture/` with clear filenames.

If Draw.io MCP is unavailable, write Mermaid equivalents to `docs/architecture/system-context.mmd` and `docs/architecture/checkout-sequence.mmd`.

## Context

@docs/prd/PRD.md
@docs/architecture/implementation-plan.md
@docs/architecture/architecture-brief.md

Stack: React (Vite), Go (chi), session cart, in-memory/SQLite.

## Format

- List files created
- One paragraph explaining each diagram for the presenter
- Note which MCP tools were used
