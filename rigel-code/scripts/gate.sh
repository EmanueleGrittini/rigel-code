#!/bin/sh
# rigel-code verification gate: detect stack, run typecheck -> lint -> tests.
# Prints one line per passing gate, last 40 lines of output per failing gate.
# Usage: gate.sh [project-dir]   Exit: 0 all green, 1 any red.
set -u
DIR="${1:-.}"
cd "$DIR" || { echo "[GATE] cannot cd to $DIR" >&2; exit 1; }
FAIL=0
RAN=0

run() {
  label="$1"; shift
  RAN=1
  out=$("$@" 2>&1); code=$?
  if [ "$code" -ne 0 ]; then
    FAIL=1
    printf '\n[GATE FAIL] %s (exit %d)\n' "$label" "$code"
    printf '%s\n' "$out" | tail -40
  else
    printf '[GATE OK] %s\n' "$label"
  fi
}

has_npm_script() {
  jq -e --arg s "$1" '.scripts[$s] // empty' package.json >/dev/null 2>&1
}

# --- JavaScript / TypeScript ---
if [ -f package.json ]; then
  if has_npm_script typecheck; then run "typecheck (npm)" npm run -s typecheck
  elif [ -f tsconfig.json ]; then run "typecheck (tsc)" npx --no-install tsc --noEmit
  fi
  if has_npm_script lint; then run "lint (npm)" npm run -s lint; fi
  if has_npm_script test; then run "test (npm)" npm run -s test; fi
fi

# --- PHP ---
if [ -f composer.json ]; then
  [ -x vendor/bin/phpstan ] && run "analyse (phpstan)" vendor/bin/phpstan analyse --no-progress
  [ -x vendor/bin/pint ] && run "lint (pint)" vendor/bin/pint --test
  [ -x vendor/bin/phpunit ] && run "test (phpunit)" vendor/bin/phpunit
fi

# --- Python ---
if [ -f pyproject.toml ] || [ -f requirements.txt ] || [ -f setup.cfg ] || ls ./*.py >/dev/null 2>&1; then
  PY="python3"
  [ -x .venv/bin/python ] && PY=".venv/bin/python"
  command -v ruff >/dev/null 2>&1 && run "lint (ruff)" ruff check .
  [ -f manage.py ] && run "check (django)" "$PY" manage.py check
  if "$PY" -c "import pytest" 2>/dev/null; then
    run "test (pytest)" "$PY" -m pytest -q
  elif [ -d tests ] || ls ./test_*.py >/dev/null 2>&1; then
    run "test (unittest)" "$PY" -m unittest discover -v
  fi
fi

# --- Swift (SPM) ---
if [ -f Package.swift ] && command -v swift >/dev/null 2>&1; then
  run "test (swift)" swift test
fi

# --- Kotlin / JVM (Gradle wrapper) ---
if [ -x ./gradlew ]; then
  run "test (gradle)" ./gradlew -q test
fi

if [ "$RAN" -eq 0 ]; then
  echo "[GATE] no toolchain detected in $DIR (no package.json/composer.json/python project)"
  exit 0
fi
exit "$FAIL"
