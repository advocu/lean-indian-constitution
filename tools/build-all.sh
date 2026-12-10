#!/usr/bin/env bash
set -euo pipefail

if [ "${WATCHDOG_CAPPED:-}" != "1" ]; then
  echo "REFUSED: tools/build-all.sh must run under lemma-work/capcmd.sh or capbuild.sh (WATCHDOG_CAPPED=1 not set)" >&2
  exit 3
fi

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

export PATH="$HOME/.elan/bin:$PATH"

echo "[1/2] Building Lean 4 library (IndConst)..."
lake build

echo "[2/2] Checking zero-sorry / zero-admit / zero-axiom discipline (outside string literals/comments)..."
.venv/bin/python - <<'PY'
import re, sys
from pathlib import Path

bad = []
for p in sorted(Path("IndConst").rglob("*.lean")):
    txt = p.read_text()
    # Strip block comments /- ... -/, line comments -- ..., and string literals "..."
    stripped = re.sub(r"/-.*?-/", " ", txt, flags=re.DOTALL)
    stripped = re.sub(r"--[^\n]*", " ", stripped)
    stripped = re.sub(r'"(?:[^"\\]|\\.)*"', '""', stripped)
    for m in re.finditer(r"\b(sorry|admit|axiom)\b", stripped):
        line_no = stripped[:m.start()].count("\n") + 1
        bad.append(f"{p}:{line_no}: {m.group(0)}")

if bad:
    print("ERROR: Forbidden placeholder/axiom detected in Lean code:")
    for b in bad[:20]:
        print(" ", b)
    sys.exit(1)
print("OK: Zero sorry/admit/axiom across all Lean code in IndConst/")
PY
