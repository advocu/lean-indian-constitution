#!/usr/bin/env python3
"""
Control tests for tests/check_stated_numbers.py (SW-068c).
Asserts that check_stated_numbers passes on unmodified files and flags 20 of 20
deliberate single-number edits across README.md, editorial_report.md,
PROGRESS_STATE.json, and GROKBOT_PUBLISH_MANIFEST.json (in memory only).
"""

from __future__ import annotations

import json
import random
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
if str(ROOT) not in sys.path:
    sys.path.insert(0, str(ROOT))

from tests.check_stated_numbers import (  # noqa: E402
    DIST_DIR,
    TARGET_FILES,
    check_progress_state,
    check_progress_state_data,
    check_text_content,
    check_text_file,
    verify_summary_metrics_against_data,
)


def _replace_once(text: str, pattern: str, repl_fn) -> str:
    m = re.search(pattern, text)
    assert m is not None, f"Pattern not found: {pattern}"
    return text[: m.start()] + repl_fn(m) + text[m.end() :]


def test_unmodified_files_pass() -> None:
    sm = json.loads((DIST_DIR / "summary_metrics.json").read_text(encoding="utf-8"))
    errors: list[str] = []
    errors.extend(verify_summary_metrics_against_data(sm))
    for path in TARGET_FILES:
        errors.extend(check_text_file(path, sm))
    errors.extend(check_progress_state(sm))
    assert not errors, f"Expected unmodified files to pass, got: {errors}"


def test_20_deliberate_single_number_edits_flagged() -> None:
    sm = json.loads((DIST_DIR / "summary_metrics.json").read_text(encoding="utf-8"))
    rng = random.Random(20261210)

    readme = (ROOT / "README.md").read_text(encoding="utf-8")
    editorial = (DIST_DIR / "editorial_report.md").read_text(encoding="utf-8")
    manifest = (DIST_DIR / "GROKBOT_PUBLISH_MANIFEST.json").read_text(encoding="utf-8")
    progress_raw = (ROOT / "PROGRESS_STATE.json").read_text(encoding="utf-8")

    def bump(n_str: str) -> str:
        n = int(n_str.replace(",", ""))
        delta = rng.choice([1, 2, 3, 5, 7])
        new_n = n + delta if n != 0 else delta
        return f"{new_n:,}" if "," in n_str else str(new_n)

    edits: list[tuple[str, str, str]] = [
        ("nodes (README)", "README.md", _replace_once(readme, r"\*\*3,123 Canonical Lean Nodes", lambda m: f"**{bump('3,123')} Canonical Lean Nodes")),
        ("rules (README)", "README.md", _replace_once(readme, r"1,752 `TypedRule`s", lambda m: f"{bump('1,752')} `TypedRule`s")),
        ("theorems (README)", "README.md", _replace_once(readme, r"\*\*217\*\* `theorem` declarations", lambda m: f"**{bump('217')}** `theorem` declarations")),
        ("proved_faults (README)", "README.md", _replace_once(readme, r"\*\*15\*\* reference-graph faults", lambda m: f"**{bump('15')}** reference-graph faults")),
        ("valid_internal_refs (README)", "README.md", _replace_once(readme, r"\*\*730\*\* valid internal references", lambda m: f"**{bump('730')}** valid internal references")),
        ("quote_matched (README)", "README.md", _replace_once(readme, r"\*\*1,751\*\* total matched", lambda m: f"**{bump('1,751')}** total matched")),
        ("L0 (README)", "README.md", _replace_once(readme, r"\*\*1,437 of 1,752\*\* strict verbatim", lambda m: f"**{bump('1,437')} of 1,752** strict verbatim")),
        ("level L2 (README)", "README.md", _replace_once(readme, r"`L2`: 55", lambda m: f"`L2`: {bump('55')}")),
        ("not_found (README)", "README.md", _replace_once(readme, r"\*\*0\*\* `not_found`", lambda m: f"**{bump('0')}** `not_found`")),
        ("short_whole_unit (README)", "README.md", _replace_once(readme, r"\*\*7\*\* short whole-unit", lambda m: f"**{bump('7')}** short whole-unit")),
        ("flagged (README)", "README.md", _replace_once(readme, r"\*\*1\*\* quote flagged unverifiable", lambda m: f"**{bump('1')}** quote flagged unverifiable")),
        ("mutants backticks (editorial)", "dist/grokbot_bundle/editorial_report.md", _replace_once(editorial, r"\*\*240 / 240\*\* mutants", lambda m: f"`{bump('240')}`/`240` mutants")),
        ("controls (editorial)", "dist/grokbot_bundle/editorial_report.md", _replace_once(editorial, r"\*\*32 / 32\*\* controls", lambda m: f"**{bump('32')} / 32** controls")),
        ("neutral_edits (editorial)", "dist/grokbot_bundle/editorial_report.md", _replace_once(editorial, r"\*\*32 / 32\*\* neutral edits", lambda m: f"**{bump('32')} / 32** neutral edits")),
        ("cleanroom (editorial)", "dist/grokbot_bundle/editorial_report.md", _replace_once(editorial, r"\*\*15 / 15\*\* exact match", lambda m: f"**{bump('15')} / 15** exact match")),
        ("tier counts (editorial)", "dist/grokbot_bundle/editorial_report.md", _replace_once(editorial, r"1 T1, 22 T2, 10 T3, 4 T4, 13 Withdrawn", lambda m: f"1 T1, {bump('22')} T2, 10 T3, 4 T4, 13 Withdrawn")),
        ("nodes (manifest)", "dist/grokbot_bundle/GROKBOT_PUBLISH_MANIFEST.json", _replace_once(manifest, r"3,123 provision nodes", lambda m: f"{bump('3,123')} provision nodes")),
        ("mutants (manifest)", "dist/grokbot_bundle/GROKBOT_PUBLISH_MANIFEST.json", _replace_once(manifest, r"240/240 proof mutants", lambda m: f"{bump('240')}/240 proof mutants")),
    ]

    flagged = 0
    for label, rel, mutated_text in edits:
        errs = check_text_content(mutated_text, rel, sm)
        assert errs, f"Control edit NOT flagged: {label}"
        flagged += 1

    # 2 JSON-level edits on PROGRESS_STATE.json
    for key in ("lean_provision_nodes", "mutants_rejected"):
        ps = json.loads(progress_raw)
        ps["corpus_counts"][key] = int(ps["corpus_counts"][key]) + rng.choice([1, 2, 3])
        errs = check_progress_state_data(ps, sm)
        assert errs, f"Control edit NOT flagged: PROGRESS_STATE.{key}"
        flagged += 1

    assert flagged == 20, f"Expected 20 flagged edits, got {flagged}"
    print(f"STATED NUMBERS CONTROLS PASSED: {flagged}/20 deliberate single-number edits flagged.")


def main() -> None:
    test_unmodified_files_pass()
    test_20_deliberate_single_number_edits_flagged()
    print("ALL STATED NUMBERS CONTROL TESTS PASSED.")


if __name__ == "__main__":
    main()
