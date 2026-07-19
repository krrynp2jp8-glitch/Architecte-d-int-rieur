#!/bin/bash
set -euo pipefail

# Configures the nanobanana-mcp server used by the .claude/skills/banana skill.
# The API key must come from the GOOGLE_AI_API_KEY environment variable
# (set at the Claude Code environment level) — never from a versioned file.
if [ -z "${GOOGLE_AI_API_KEY:-}" ]; then
  echo "banana skill: GOOGLE_AI_API_KEY not set, skipping nanobanana-mcp setup." >&2
  exit 0
fi

python3 "$CLAUDE_PROJECT_DIR/.claude/skills/banana/scripts/setup_mcp.py" --key "$GOOGLE_AI_API_KEY"
