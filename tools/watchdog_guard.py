#!/usr/bin/env python3
"""Guard ensuring Lean builds and mutation harness run only under the memory watchdog."""

from __future__ import annotations

import os
import sys
from typing import NoReturn


def _refuse(what: str, reason: str) -> NoReturn:
    print(
        f"REFUSED: {what} must run under tools/capcmd.sh or tools/capbuild.sh ({reason})",
        file=sys.stderr,
    )
    sys.exit(3)


def _is_ancestor(ancestor_pid: int) -> bool:
    cur = os.getpid()
    seen: set[int] = set()
    while cur > 1 and cur not in seen:
        seen.add(cur)
        try:
            with open(f"/proc/{cur}/stat", "r", encoding="utf-8", errors="replace") as f:
                stat_str = f.read()
        except OSError:
            return False
        rparen = stat_str.rfind(")")
        if rparen == -1:
            return False
        fields = stat_str[rparen + 1 :].split()
        if len(fields) < 2:
            return False
        try:
            ppid = int(fields[1])
        except ValueError:
            return False
        if ppid == ancestor_pid:
            return True
        cur = ppid
    return False


def require_watchdog(what: str) -> None:
    """Exit with code 3 unless running under tools/capcmd.sh or tools/capbuild.sh."""
    if os.environ.get("WATCHDOG_CAPPED") != "1":
        _refuse(what, "WATCHDOG_CAPPED=1 not set")

    raw_pid = os.environ.get("WATCHDOG_PID", "").strip()
    if not raw_pid:
        _refuse(what, "WATCHDOG_PID not set")
    try:
        watchdog_pid = int(raw_pid)
    except ValueError:
        _refuse(what, f"WATCHDOG_PID is not a valid integer: {raw_pid!r}")
    if watchdog_pid <= 0:
        _refuse(what, f"WATCHDOG_PID must be positive: {watchdog_pid}")

    try:
        os.kill(watchdog_pid, 0)
    except ProcessLookupError:
        _refuse(what, f"WATCHDOG_PID={watchdog_pid} does not exist")
    except PermissionError:
        pass

    cmdline_path = f"/proc/{watchdog_pid}/cmdline"
    try:
        with open(cmdline_path, "rb") as f:
            cmdline_bytes = f.read()
    except OSError as exc:
        _refuse(what, f"cannot read {cmdline_path}: {exc}")

    cmdline = cmdline_bytes.replace(b"\x00", b" ").decode("utf-8", errors="replace")
    if "capcmd.sh" not in cmdline and "capbuild.sh" not in cmdline:
        _refuse(
            what,
            f"WATCHDOG_PID={watchdog_pid} cmdline does not reference capcmd.sh or capbuild.sh",
        )

    if not _is_ancestor(watchdog_pid):
        _refuse(what, f"WATCHDOG_PID={watchdog_pid} is not an ancestor of pid {os.getpid()}")
