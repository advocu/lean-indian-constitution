#!/usr/bin/env python3
"""Guard ensuring Lean builds and mutation harness run only under the memory watchdog."""

from __future__ import annotations

import os
import sys


def require_watchdog(what: str) -> None:
    """Exit with code 3 unless WATCHDOG_CAPPED=1 is set in the environment."""
    if os.environ.get("WATCHDOG_CAPPED") != "1":
        print(
            f"REFUSED: {what} must run under lemma-work/capcmd.sh or capbuild.sh (WATCHDOG_CAPPED=1 not set)",
            file=sys.stderr,
        )
        sys.exit(3)
