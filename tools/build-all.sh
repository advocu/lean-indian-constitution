#!/usr/bin/env bash
set -euo pipefail

if [ "${WATCHDOG_CAPPED:-}" != "1" ]; then
  echo "REFUSED: tools/build-all.sh must run under tools/capcmd.sh or tools/capbuild.sh (WATCHDOG_CAPPED=1 not set)" >&2
  exit 3
fi

case "${WATCHDOG_PID:-}" in
  ""|*[!0-9]*)
    echo "REFUSED: tools/build-all.sh must run under tools/capcmd.sh or tools/capbuild.sh (WATCHDOG_PID not set or invalid)" >&2
    exit 3
    ;;
esac

if [ ! -r "/proc/${WATCHDOG_PID}/cmdline" ]; then
  echo "REFUSED: tools/build-all.sh must run under tools/capcmd.sh or tools/capbuild.sh (WATCHDOG_PID=${WATCHDOG_PID} does not exist)" >&2
  exit 3
fi

WATCHDOG_CMDLINE="$(tr '\0' ' ' < "/proc/${WATCHDOG_PID}/cmdline")"
case "$WATCHDOG_CMDLINE" in
  *capcmd.sh*|*capbuild.sh*) ;;
  *)
    echo "REFUSED: tools/build-all.sh must run under tools/capcmd.sh or tools/capbuild.sh (WATCHDOG_PID=${WATCHDOG_PID} is not capcmd.sh or capbuild.sh)" >&2
    exit 3
    ;;
esac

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
