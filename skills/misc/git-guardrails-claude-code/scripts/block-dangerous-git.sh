#!/bin/bash
set -euo pipefail

# Fail closed if jq is unavailable or input JSON is invalid.
if ! command -v jq >/dev/null 2>&1; then
  echo "BLOCKED: git-guardrails requires 'jq' to inspect commands safely." >&2
  exit 2
fi

INPUT=$(cat)
if ! COMMAND=$(printf '%s' "$INPUT" | jq -er '.tool_input.command // ""' 2>/dev/null); then
  echo "BLOCKED: git-guardrails received invalid JSON input." >&2
  exit 2
fi

DANGEROUS_PATTERNS=(
  "git[[:space:]]+push"
  "git[[:space:]]+reset[[:space:]]+--hard"
  "git[[:space:]]+clean[[:space:]]+-[a-zA-Z]*f"
  "git[[:space:]]+branch[[:space:]]+-D"
  "git[[:space:]]+checkout[[:space:]]+\\."
  "git[[:space:]]+restore[[:space:]]+\\."
  "push[[:space:]]+--force"
  "push[[:space:]]+-f([[:space:]]|$)"
  "reset[[:space:]]+--hard"
)

for pattern in "${DANGEROUS_PATTERNS[@]}"; do
  if printf '%s\n' "$COMMAND" | grep -qE "$pattern"; then
    # Never echo the full command (it may contain tokens or sensitive arguments).
    echo "BLOCKED: command matches protected git guardrail pattern ('$pattern')." >&2
    exit 2
  fi
done

exit 0
