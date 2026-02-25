#!/usr/bin/env bash
# Publish self-evolution skill to ClawHub. Run from this repo root. Run: clawhub login (once) first.

set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

if ! command -v clawhub &>/dev/null; then
  echo "clawhub not found. Install: npm install -g clawhub (or pnpm add -g clawhub)"
  echo "See https://clawhub.ai for alternatives if install fails."
  exit 1
fi

echo "Publishing skill from: $SCRIPT_DIR"
clawhub publish . \
  --slug self-evolution \
  --name "Self-Evolution" \
  --version 1.0.0 \
  --tags latest \
  --changelog "Initial release: autonomous self-modification cycles for OpenClaw (evolution workflow from Ouroboros). One cycle = one coherent change ending in commit + optional restart."

echo "Done. Others can install with: clawhub install self-evolution"
