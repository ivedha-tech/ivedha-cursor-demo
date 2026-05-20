#!/usr/bin/env bash
# Asks before destructive GitHub MCP operations.
set -euo pipefail

input=$(cat)
tool=$(echo "$input" | jq -r '.tool_name // .toolName // .name // empty' 2>/dev/null || echo "")
args=$(echo "$input" | jq -c '.arguments // .args // {}' 2>/dev/null || echo "{}")

combined="${tool} ${args}"

if echo "$combined" | grep -qiE 'merge_pull_request|delete_file|delete_branch|force'; then
  jq -n \
    --arg t "$tool" \
    '{
      permission: "ask",
      user_message: ("GitHub MCP wants to run a sensitive operation: " + $t + ". Approve only if intended for the demo."),
      agent_message: "Sensitive GitHub MCP call blocked pending user approval."
    }'
  exit 0
fi

echo '{"permission": "allow"}'
exit 0
