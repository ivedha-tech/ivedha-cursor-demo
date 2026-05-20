#!/usr/bin/env bash
# Formats Go and frontend sources after agent edits.
set -euo pipefail

ROOT="${CURSOR_PROJECT_DIR:-$(pwd)}"
cd "$ROOT" 2>/dev/null || true

if command -v gofmt >/dev/null 2>&1; then
  find backend -name '*.go' -not -path '*/vendor/*' 2>/dev/null | while read -r f; do
    gofmt -w "$f" 2>/dev/null || true
  done
fi

if [[ -f frontend/package.json ]] && [[ -d frontend/node_modules ]]; then
  (cd frontend && npm run lint -- --fix 2>/dev/null) || true
fi

echo '{}'
exit 0
