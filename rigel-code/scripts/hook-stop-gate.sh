#!/bin/sh
# Stop hook: blocks Claude from finishing while the project gate is red.
# Install per-project (see install/README.md). Exit 2 + stderr feeds the
# failure back to Claude; stop_hook_active guard prevents infinite loops.
INPUT=$(cat)
printf '%s' "$INPUT" | jq -e '.stop_hook_active == true' >/dev/null 2>&1 && exit 0

DIR="${CLAUDE_PROJECT_DIR:-.}"
if [ ! -f "$DIR/package.json" ] && [ ! -f "$DIR/composer.json" ] && [ ! -f "$DIR/pyproject.toml" ] && [ ! -f "$DIR/requirements.txt" ] && [ ! -f "$DIR/Package.swift" ] && [ ! -x "$DIR/gradlew" ]; then
  exit 0
fi

OUT=$("$(dirname "$0")/gate.sh" "$DIR" 2>&1)
if [ $? -ne 0 ]; then
  {
    echo "Verification gate failed (rigel-code R3.2): fix before finishing."
    printf '%s\n' "$OUT" | grep -A 40 'GATE FAIL'
  } >&2
  exit 2
fi
exit 0
