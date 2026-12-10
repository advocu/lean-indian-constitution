#!/usr/bin/env python3
"""Unit tests for multi-line `#print axioms` parsing in tools/compute_metrics.py."""

from __future__ import annotations

import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
if str(ROOT) not in sys.path:
    sys.path.insert(0, str(ROOT))

from tools.compute_metrics import parse_lean_axioms_output  # noqa: E402


SAMPLE_OUTPUT = """\
'IndConst.Proofs.single_line_with_choice' depends on axioms: [propext, Classical.choice, Quot.sound]
'IndConst.Proofs.wrapped_three_line_with_choice' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
'IndConst.Proofs.single_line_no_choice' depends on axioms: [propext, Quot.sound]
'IndConst.Proofs.axiom_free_theorem' does not depend on any axioms
"""


def test_parse_single_wrapped_and_no_axioms() -> None:
    res = parse_lean_axioms_output(SAMPLE_OUTPUT, expected_count=4)
    assert res["theorems_using_classical_choice"] == 2
    assert res["theorems_declared_total"] == 4
    assert res["theorems_total"] == 4
    assert res["theorems_axiom_check_scope"] == "theorem declarations under IndConst/"
    assert res["custom_axioms_found"] == []


def test_parse_count_mismatch_fails_loudly() -> None:
    try:
        parse_lean_axioms_output(SAMPLE_OUTPUT, expected_count=5)
    except AssertionError as exc:
        assert "Expected 5" in str(exc) and "parsed 4" in str(exc)
    else:
        raise AssertionError("Expected AssertionError on theorem count mismatch")


def test_parse_unterminated_list_fails_loudly() -> None:
    bad = "'IndConst.Proofs.broken' depends on axioms: [propext,\n Classical.choice\n"
    try:
        parse_lean_axioms_output(bad)
    except ValueError as exc:
        assert "Unterminated" in str(exc)
    else:
        raise AssertionError("Expected ValueError on unterminated axiom list")


def test_parse_custom_axiom_on_wrapped_line() -> None:
    sample = (
        "'IndConst.Proofs.custom_wrapped' depends on axioms: [propext,\n"
        " myCustomAxiom,\n"
        " Quot.sound]\n"
    )
    res = parse_lean_axioms_output(sample, expected_count=1)
    assert res["theorems_using_classical_choice"] == 0
    assert res["custom_axioms_found"] == ["myCustomAxiom"]


def main() -> None:
    test_parse_single_wrapped_and_no_axioms()
    test_parse_count_mismatch_fails_loudly()
    test_parse_unterminated_list_fails_loudly()
    test_parse_custom_axiom_on_wrapped_line()
    print("ALL AXIOM PARSER UNIT TESTS PASSED.")


if __name__ == "__main__":
    main()
