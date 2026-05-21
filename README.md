# ShopFlow — Cursor demo kit

Self-contained workshop repo: build a small B2C ecommerce app (**product catalog, cart, checkout stub, order history**) with **React + Go**, guided by a PRD, structured prompts, and Cursor guardrails (rules, skills, agents, hooks).

**Open this folder as your Cursor workspace root** — not a parent directory. Everything you need is inside this repo.

## Prerequisites

- Node 20+ (`node -v`)
- Go 1.22+ (`go version`)
- `jq` (for hooks): `brew install jq` on macOS
- Optional MCP: Draw.io, GitHub, Playwright — copy [`docs/cursor-mcp.example.json`](docs/cursor-mcp.example.json) per [`docs/MCP-PREFLIGHT.md`](docs/MCP-PREFLIGHT.md)

## Quick start

```bash
make install      # frontend + Playwright deps
make hooks        # chmod hooks; verify jq
make dev          # API :8080, Vite :5173
make test         # Go unit tests
make swagger      # OpenAPI at backend/api/openapi.yaml
make e2e          # Playwright (headed: make e2e-headed)
make ptcf-strict  # workshop: block non-PTCF prompts (make ptcf-warn to undo)
```

| Command | Purpose |
|---------|---------|
| `make dev` | Run backend and frontend together |
| `make swagger` | Browse REST contract under `/api/v1` |
| `make e2e-headed` | Browser tests with UI visible |
| `make ptcf-strict` / `make ptcf-warn` | Toggle PTCF hook block vs reminder |

## How to run the demo (~90 min, or ~45 min short path)

Work through [`CHECKLIST.md`](CHECKLIST.md) in order. Copy prompts from [`docs/prompts/`](docs/prompts/) into Cursor — each file uses **PTCF** (Persona, Task, Context, Format); see [`docs/PTCF-prompt-guide.md`](docs/PTCF-prompt-guide.md).

| Step | What you do |
|------|-------------|
| 0 | Preflight: MCP green, Hooks channel, `make hooks` |
| 1 | Walk through [`docs/prd/PRD.md`](docs/prd/PRD.md) and SDLC diagrams in [`docs/architecture/`](docs/architecture/) |
| 2 | **Plan mode** — paste `docs/prompts/01-plan-architecture.md` → save `implementation-plan.md` |
| 3 | Diagrams — `docs/prompts/02-architecture-diagram.md` |
| 4 | Show `.cursor/` rules, skills, agents, hooks (PTCF demo) |
| 5 | Bootstrap — `docs/prompts/03-bootstrap-repo.md`, then `make dev` + `make swagger` |
| 6a–6e | Features E1–E5 — one prompt per epic under `docs/prompts/features/` |
| 7 | Playwright — `make e2e-headed` or e2e-test-writer agent |
| 8 | Review — `docs/prompts/04-local-review.md` + **code-reviewer** agent |
| 9 | Ship — `docs/prompts/05-github-pr.md` (GitHub MCP) |

**45-minute cut:** steps 0–5, E1 catalog, E3 cart, E2E, PR — skip E2, E4, E5.

## Documentation map

| Path | Purpose |
|------|---------|
| [`docs/prd/PRD.md`](docs/prd/PRD.md) | Product contract — `@` this in every feature prompt |
| [`docs/prompts/`](docs/prompts/) | Copy-paste PTCF prompts per step |
| [`docs/PTCF-prompt-guide.md`](docs/PTCF-prompt-guide.md) | Prompt structure + hook behavior |
| [`docs/architecture/`](docs/architecture/) | Plan output, SDLC `.drawio`, diagram exports |
| [`docs/architecture/architecture-brief.md`](docs/architecture/architecture-brief.md) | Reference for Plan / Draw.io steps |
| [`docs/cursor-mcp.example.json`](docs/cursor-mcp.example.json) | MCP config template (paste into `~/.cursor/mcp.json`) |
| [`docs/MCP-PREFLIGHT.md`](docs/MCP-PREFLIGHT.md) | MCP setup before going live |
| [`.cursor/`](.cursor/) | Rules, skills, agents, hooks |

## Cursor harness (included)

- **Rules** — API contracts, React UI, security (always on)
- **Skills** — Go API, Playwright, code review playbooks
- **Agents** — `code-reviewer`, `e2e-test-writer`
- **Hooks** — PTCF validation, session context, GitHub guard

## Before a live session

- Run through the checklist once on your machine
- Reset generated app code under `frontend/`, `backend/` (beyond stubs), and `e2e/tests/` if you want a clean build live
- Keep `docs/` and `.cursor/` as tested
- Never commit tokens — use MCP settings or environment variables only

## Repo

Default remote (if configured): [ivedha-tech/ivedha-cursor-demo](https://github.com/ivedha-tech/ivedha-cursor-demo)
