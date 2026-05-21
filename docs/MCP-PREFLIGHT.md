# MCP preflight (before live demo)

Copy the MCP servers block from [`cursor-mcp.example.json`](cursor-mcp.example.json) into your Cursor config.

## Where to paste

**Cursor → Settings → MCP → Edit Config** (opens `~/.cursor/mcp.json` on macOS).

Merge the `mcpServers` entries from the example file into your existing config, or replace the file if this machine is demo-only.

**Never commit a real PAT** — use `YOUR_GITHUB_PAT_HERE` in the repo copy; paste your token only in local Cursor settings or Cursor Secrets.

## Required for ShopFlow demo

| Server | Demo step | Notes |
|--------|-----------|--------|
| **github** | Step 9 — PR via MCP | [Fine-grained or classic PAT](https://github.com/settings/tokens) with repo scope for your target org/repo |
| **Draw.io Diagrams** | Step 3 — architecture diagrams | HTTP MCP at `http://localhost:3000/mcp`; start your Draw.io MCP server first |
| **playwright** | Step 7 — optional live browser | Project E2E still runs via `make e2e` without this MCP |

## Optional (included in example)

| Server | Use |
|--------|-----|
| **shadcn** | Bonus — add registry components during E1 UI |
| **Auth0** | Not used in ShopFlow v0.1; remove if unused |
| **Canva** | Not used in ShopFlow v0.1; remove if unused |

## GitHub token setup

1. Create a PAT at https://github.com/settings/tokens
2. In `~/.cursor/mcp.json`, set:

```json
"Authorization": "Bearer ghp_xxxxxxxx"
```

3. Cursor → Settings → MCP → confirm **github** is green
4. Set your repo in `docs/prompts/05-github-pr.md` before Step 9

## Draw.io Diagrams

1. Start the Draw.io MCP server on port 3000 (per your local install).
2. Confirm **Draw.io Diagrams** is green in MCP settings.
3. Step 3 prompt: `docs/prompts/02-architecture-diagram.md`
4. SDLC diagrams are already in `docs/architecture/*.drawio` if MCP is down.

## Playwright MCP vs project tests

- **playwright** MCP — ad-hoc click-through in chat without writing a spec first.
- **Project E2E** — `make install` then `make e2e` / `make e2e-headed` (no MCP required).

## Canva PATH (if you keep Canva)

If Canva MCP fails to start, add your Node bin directory to `env.PATH` in the Canva block (example omits a machine-specific path). On macOS with nvm:

```json
"env": {
  "PATH": "/Users/YOU/.nvm/versions/node/v20.x.x/bin:/usr/local/bin:/usr/bin:/bin"
}
```

## Troubleshooting

| Issue | Action |
|-------|--------|
| Draw.io red | Restart server on :3000; refresh MCP list |
| GitHub 401 | Rotate token; update Bearer in `~/.cursor/mcp.json` |
| Hooks not firing | `make hooks`; check Hooks output channel |
| PTCF warnings | Add four `##` sections per `docs/PTCF-prompt-guide.md` |
| `npx` not found | Install Node 20+; ensure `npx` is on PATH |
