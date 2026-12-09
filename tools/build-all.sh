#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

export PATH="$HOME/.elan/bin:$PATH"

echo "[1/2] Building Lean 4 library (IndConst)..."
lake build

echo "[2/2] Checking zero-sorry / zero-admit / zero-axiom discipline..."
if grep -rnE '\b(sorry|admit)\b|^\s*axiom\b' IndConst/; then
  echo "ERROR: Forbidden placeholder (sorry/admit/axiom) detected in IndConst/"
  exit 1
fi
echo "OK: Zero sorry/admit/axiom in IndConst/"
