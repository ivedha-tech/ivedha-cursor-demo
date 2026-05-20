# SDLC flow diagrams (Draw.io)

Two diagrams for comparing traditional delivery vs Cursor-augmented delivery in the live demo.

| File | Description |
|------|-------------|
| [`sdlc-traditional.drawio`](sdlc-traditional.drawio) | Without AI: Requirements → Design → Coding → Testing → PR Review → Deploy |
| [`sdlc-with-cursor-ai.drawio`](sdlc-with-cursor-ai.drawio) | With Cursor: PRD, Plan mode, Draw.io MCP, harness, PTCF feature slices, Playwright, agents, GitHub MCP |

## Open in Draw.io

1. https://app.diagrams.net (or desktop app)
2. **File → Open** → select the `.drawio` file
3. Or in Cursor: use **Draw.io MCP** and reference these files under `docs/architecture/`

## Copy into a demo folder

```bash
cp shared/artifacts/architecture/sdlc-*.drawio demo02/docs/architecture/
```

## Side-by-side talking points

**Traditional:** Humans own every step; feedback loops from testing back to coding are manual and slow.

**With AI:** Same phases, but Plan mode, MCP diagrams, hooks/skills/agents, and PTCF prompts compress implementation and review while the human approves plan, merge, and live behavior.
