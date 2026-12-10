"""Pytest wrapper verifying all automated Phase 1-7 verification gates."""

import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PY = sys.executable


def test_quote_fidelity():
    subprocess.run([PY, str(ROOT / "tests" / "audit_quotes.py")], check=True, cwd=ROOT)


def test_quote_matcher_controls():
    subprocess.run([PY, str(ROOT / "tests" / "test_quote_matcher_controls.py")], check=True, cwd=ROOT)


def test_cleanroom_fault_recheck():
    subprocess.run([PY, str(ROOT / "tests" / "recheck_faults.py")], check=True, cwd=ROOT)


def test_bundle_validation():
    subprocess.run([PY, str(ROOT / "tests" / "validate_bundle.py")], check=True, cwd=ROOT)


def test_titles():
    subprocess.run([PY, str(ROOT / "tests" / "check_titles.py")], check=True, cwd=ROOT)


def test_stated_numbers():
    subprocess.run([PY, str(ROOT / "tests" / "check_stated_numbers.py")], check=True, cwd=ROOT)


def test_bracket_footnotes():
    subprocess.run([PY, str(ROOT / "tests" / "check_bracket_footnotes.py")], check=True, cwd=ROOT)


def test_stated_numbers_controls():
    subprocess.run([PY, str(ROOT / "tests" / "test_stated_numbers_controls.py")], check=True, cwd=ROOT)


def test_watchdog_guard():
    subprocess.run([PY, str(ROOT / "tests" / "test_watchdog_guard.py")], check=True, cwd=ROOT)


def test_node_text_fidelity():
    subprocess.run([PY, str(ROOT / "tests" / "audit_node_text.py")], check=True, cwd=ROOT)


def test_node_text_controls():
    subprocess.run([PY, str(ROOT / "tests" / "test_node_text_controls.py")], check=True, cwd=ROOT)
