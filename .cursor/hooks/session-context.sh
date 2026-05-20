#!/usr/bin/env bash
# Injects ShopFlow demo context at session start.
set -euo pipefail

jq -n \
  --arg ctx "ShopFlow demo: PRD at docs/prd/PRD.md. Use PTCF prompts from docs/prompts/. Architecture in docs/architecture/. Run make dev, make test, make swagger, make e2e from repo root." \
  '{additional_context: $ctx}'

exit 0
