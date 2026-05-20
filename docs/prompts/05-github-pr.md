## Persona

Engineer shipping a ShopFlow feature slice via GitHub MCP.

## Task

Using GitHub MCP:

1. Create a branch `feature/shopflow-e{N}-{short-name}` (replace N and name for current epic)
2. Commit changed files with message referencing PRD epic
3. Open a pull request with title and body linking to `docs/prd/PRD.md` acceptance criteria

Do not merge or delete anything without explicit approval (github-guard hook).

## Context

@docs/prd/PRD.md

Current epic: [E1 catalog | E2 detail | E3 cart | E4 checkout | E5 orders — pick one]

Repository: [owner/repo — set before demo]

## Format

- Branch name used
- PR URL
- Summary of files in the PR
- Test commands for reviewers: `make test`, `make e2e`
