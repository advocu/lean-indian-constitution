#!/usr/bin/env python3
"""Verify that guarded scripts refuse to run without WATCHDOG_CAPPED=1 and leave outputs untouched."""

from __future__ import annotations

import hashlib
import os
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def _snapshot_hashes(dirs: list[Path]) -> dict[str, str]:
    hashes: dict[str, str] = {}
    for d in dirs:
        if not d.exists():
            continue
        for p in sorted(d.rglob("*")):
            if p.is_file():
                rel = str(p.relative_to(ROOT))
                hashes[rel] = hashlib.sha256(p.read_bytes()).hexdigest()
    return hashes


def test_watchdog_guard() -> None:
    targets = [
        ROOT / "tests" / "mutation_harness.py",
        ROOT / "tools" / "compute_metrics.py",
        ROOT / "pipeline" / "compile_grokbot_bundle.py",
    ]
    watch_dirs = [ROOT / "sources" / "normalized", ROOT / "dist"]
    before = _snapshot_hashes(watch_dirs)

    env = dict(os.environ)
    env.pop("WATCHDOG_CAPPED", None)

    for script in targets:
        proc = subprocess.run(
            [sys.executable, str(script)],
            cwd=ROOT,
            env=env,
            capture_output=True,
            text=True,
        )
        rel = script.relative_to(ROOT)
        assert proc.returncode == 3, (
            f"{rel}: expected exit code 3, got {proc.returncode}; stderr={proc.stderr!r}"
        )
        assert "REFUSED" in proc.stderr, (
            f"{rel}: expected 'REFUSED' in stderr, got {proc.stderr!r}"
        )

    after = _snapshot_hashes(watch_dirs)
    assert before == after, "Expected sources/normalized/ and dist/ to be unchanged"
    print(f"WATCHDOG GUARD PASSED: {len(targets)}/{len(targets)} scripts refused with exit 3.")


def main() -> None:
    test_watchdog_guard()


if __name__ == "__main__":
    main()
