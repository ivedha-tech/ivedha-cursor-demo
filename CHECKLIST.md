# demo02 — Live Audience Checklist

**Purpose:** Fresh demo — build app live; audience follows PRD → Plan → ship.

Full walkthrough and talking points: [`README.md`](README.md)

## Progress

- [ ] 0 Preflight (MCP + `make hooks`)
- [ ] 1 PRD walkthrough
- [ ] 2 Plan mode → `docs/architecture/implementation-plan.md`
- [ ] 3 Draw.io diagrams → `docs/architecture/`
- [ ] 4 Cursor harness demo
- [ ] 5 Bootstrap (`make dev`, `make swagger`)
- [ ] 6a E1 Catalog
- [ ] 6b E2 Product detail
- [ ] 6c E3 Cart
- [ ] 6d E4 Checkout
- [ ] 6e E5 Orders
- [ ] 7 Playwright headed
- [ ] 8 Code review agent
- [ ] 9 GitHub PR

## Before going live

- [ ] Copy MCP config: merge [`docs/cursor-mcp.example.json`](docs/cursor-mcp.example.json) into `~/.cursor/mcp.json` (see [`docs/MCP-PREFLIGHT.md`](docs/MCP-PREFLIGHT.md)); add your GitHub PAT locally
- [ ] `make hooks` (executable `.cursor/hooks/*.sh`, `jq` installed)
- [ ] Open **demo02/** as workspace root (not parent `cursor/` folder)
- [ ] Cursor: trust workspace if prompted; View → Output → **Hooks** channel
- [ ] Reset `frontend/`, `backend/` (beyond stub), `e2e/tests/` 24h before
- [ ] Keep `docs/` and `.cursor/` as tested in a full dry run
- [ ] Rotate GitHub token if ever exposed

## Notes

_Audience-facing notes only._
