#!/usr/bin/env bash
# Validates PTCF sections (Persona, Task, Context, Format) in user prompts.
set -euo pipefail

ptcf_strict_enabled() {
  [[ "${SHOPFLOW_PTCF_STRICT:-}" == "1" ]] && return 0
  [[ -f "$(dirname "$0")/../ptcf-strict" ]] && return 0
  return 1
}

input=$(cat)
prompt=$(echo "$input" | jq -r '.prompt // .text // .message // empty' 2>/dev/null || true)

if [[ -z "$prompt" ]]; then
  prompt=$(echo "$input" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('prompt') or d.get('text') or d.get('message') or '')" 2>/dev/null || true)
fi

# Short prompts / slash commands — allow
if [[ ${#prompt} -lt 80 ]]; then
  echo '{"continue": true}'
  exit 0
fi

missing=()
echo "$prompt" | grep -qiE '^##[[:space:]]*Persona|Persona:' || missing+=("Persona")
echo "$prompt" | grep -qiE '^##[[:space:]]*Task|Task:' || missing+=("Task")
echo "$prompt" | grep -qiE '^##[[:space:]]*Context|Context:' || missing+=("Context")
echo "$prompt" | grep -qiE '^##[[:space:]]*Format|Format:' || missing+=("Format")

if [[ ${#missing[@]} -eq 0 ]]; then
  echo '{"continue": true}'
  exit 0
fi

list=$(IFS=,; echo "${missing[*]}")
msg="PTCF prompt standard: add sections — ${list}. See docs/prompts/ or shared/artifacts/PTCF-prompt-guide.md"

if ptcf_strict_enabled; then
  jq -n \
    --arg m "$msg" \
    '{continue: false, user_message: $m, agent_message: $m}'
  exit 0
fi

jq -n \
  --arg m "$msg" \
  '{continue: true, user_message: ("Reminder: " + $m), agent_message: $m}'

exit 0
