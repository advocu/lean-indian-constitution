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


def _assert_refused(targets: list[Path], env: dict[str, str], label: str) -> None:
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
            f"{label} ({rel}): expected exit code 3, got {proc.returncode}; stderr={proc.stderr!r}"
        )
        assert "REFUSED" in proc.stderr, (
            f"{label} ({rel}): expected 'REFUSED' in stderr, got {proc.stderr!r}"
        )


def test_watchdog_guard() -> None:
    targets = [
        ROOT / "tests" / "mutation_harness.py",
        ROOT / "tools" / "compute_metrics.py",
        ROOT / "pipeline" / "compile_grokbot_bundle.py",
    ]
    watch_dirs = [ROOT / "sources" / "normalized", ROOT / "dist"]
    before = _snapshot_hashes(watch_dirs)

    # (a) WATCHDOG_CAPPED unset -> refused
    env_unset = dict(os.environ)
    env_unset.pop("WATCHDOG_CAPPED", None)
    env_unset.pop("WATCHDOG_PID", None)
    _assert_refused(targets, env_unset, "flag unset")

    # (b) WATCHDOG_CAPPED=1 but no WATCHDOG_PID -> refused
    env_no_pid = dict(os.environ)
    env_no_pid["WATCHDOG_CAPPED"] = "1"
    env_no_pid.pop("WATCHDOG_PID", None)
    _assert_refused(targets, env_no_pid, "no WATCHDOG_PID")

    # (c) WATCHDOG_CAPPED=1 with WATCHDOG_PID of a non-watchdog process -> refused
    env_bad_pid = dict(os.environ)
    env_bad_pid["WATCHDOG_CAPPED"] = "1"
    env_bad_pid["WATCHDOG_PID"] = str(os.getpid())
    _assert_refused(targets, env_bad_pid, "non-watchdog WATCHDOG_PID")

    # (d) Positive case: running under tools/capcmd.sh passes
    log_path = Path("/tmp/x.log")
    proc = subprocess.run(
        [
            str(ROOT / "tools" / "capcmd.sh"),
            str(log_path),
            "60",
            str(ROOT / ".venv" / "bin" / "python"),
            "-c",
            "import sys; sys.path.insert(0,'tools'); from watchdog_guard import require_watchdog; require_watchdog('t'); print('OK')",
        ],
        cwd=ROOT,
        capture_output=True,
        text=True,
    )
    assert proc.returncode == 0, (
        f"capcmd positive case failed: rc={proc.returncode}, stdout={proc.stdout!r}, stderr={proc.stderr!r}"
    )
    assert "CAPCMD rc=0" in proc.stdout, f"Expected CAPCMD rc=0 in stdout, got {proc.stdout!r}"
    assert "OK" in log_path.read_text().splitlines(), (
        f"Expected 'OK' in {log_path}, got {log_path.read_text()!r}"
    )

    after = _snapshot_hashes(watch_dirs)
    assert before == after, "Expected sources/normalized/ and dist/ to be unchanged"
    print(
        f"WATCHDOG GUARD PASSED: {len(targets)}/{len(targets)} scripts refused in (a)-(c), "
        "and capcmd.sh positive case (d) succeeded."
    )


def main() -> None:
    test_watchdog_guard()


if __name__ == "__main__":
    main()
