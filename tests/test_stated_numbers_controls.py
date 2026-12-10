#!/usr/bin/env python3
"""
Control tests for tests/check_stated_numbers.py.
Derives all expected figures from dist/grokbot_bundle/summary_metrics.json at run time,
verifies unmodified copies pass, and asserts at least 29 single-number (+1) edits
spread across the metric keywords are flagged.
"""

from __future__ import annotations

import json
import re
import sys
import tempfile
from dataclasses import dataclass
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
if str(ROOT) not in sys.path:
    sys.path.insert(0, str(ROOT))

from tests.check_stated_numbers import (  # noqa: E402
    DIST_DIR,
    TARGET_FILES,
    check_progress_state,
    check_text_content,
    check_text_file,
)

_W = r"[\s*`\[\]()]*"


@dataclass(frozen=True)
class Occurrence:
    metric: str
    rel: str
    path: Path
    start: int
    end: int
    matched_text: str


def _num_re(value: int) -> str:
    """Match an integer formatted with or without thousands separators."""
    with_commas = re.escape(f"{value:,}")
    plain = re.escape(str(value))
    if with_commas == plain:
        return plain
    return f"(?:{with_commas}|{plain})"


def _bump_plus_one(n_str: str) -> str:
    new_val = int(n_str.replace(",", "")) + 1
    return f"{new_val:,}" if "," in n_str else str(new_val)


def _split_ratio(ratio_str: str) -> tuple[int, int]:
    left, right = ratio_str.split("/", 1)
    return int(left.strip()), int(right.strip())


def _metric_patterns(sm: dict) -> list[tuple[str, re.Pattern[str]]]:
    sc = sm["structural_counts"]
    cr = sm["cross_reference_counts"]
    tq = sm["typed_rules_and_quotes"]
    fs = sm["fault_summary"]
    vg = sm["verification_gates"]
    tiers = fs["by_tier_short"]
    active_faults = sum(tiers[k] for k in ("T1", "T2", "T3", "T4"))

    ctrl_p, ctrl_t = _split_ratio(vg["controls_passed"])
    neut_p, neut_t = _split_ratio(vg["neutral_edits_passed"])
    clean_p, clean_t = _split_ratio(vg["cleanroom_faults_matched"])

    specs: list[tuple[str, str]] = [
        (
            "nodes",
            rf"(?<!Lean )({_num_re(sc['total_lean_provision_nodes'])})(?={_W}(?:Canonical\s+Lean\s+(?:4\s+)?)?(?:`?ProvisionNode`?s|(?:canonical\s+typed\s+|provision\s+|Lean\s+)?nodes)\b)",
        ),
        (
            "rules",
            rf"({_num_re(tq['total_typed_rules'])})(?={_W}(?:`?TypedRule`?s|typed\s+(?:semantic\s+)?rules)\b)",
        ),
        ("parts", rf"\b({_num_re(sc['parts'])})(?={_W}Parts\b)"),
        ("chapters", rf"\b({_num_re(sc['chapters'])})(?={_W}Chapters\b)"),
        ("articles", rf"\b({_num_re(sc['articles'])})(?={_W}Articles?\b)"),
        ("clauses", rf"\b({_num_re(sc['clauses'])})(?={_W}Clauses\b)"),
        ("sub_clauses", rf"\b({_num_re(sc['sub_clauses'])})(?={_W}Sub-clauses\b)"),
        ("provisos", rf"\b({_num_re(sc['provisos'])})(?={_W}Provisos\b)"),
        ("explanations", rf"\b({_num_re(sc['explanations'])})(?={_W}Explanations\b)"),
        ("schedules", rf"\b({_num_re(sc['schedules'])})(?={_W}Schedules\b)"),
        ("schedule_units", rf"\b({_num_re(sc['schedule_units'])})(?={_W}(?:schedule\s+)?units\b)"),
        ("appendices", rf"\b({_num_re(sc['appendices'])})(?={_W}Appendices\b)"),
        (
            "footnotes",
            rf"({_num_re(sc['footnotes_parsed'])})(?={_W}(?:unique\s+)?(?:bottom-of-page\s+)?(?:official\s+)?(?:footnotes|provenance\s+notes))",
        ),
        ("sharded_structural", rf"({_num_re(sc['sharded_structural_modules'])})(?={_W}sharded\s+(?:Lean\s+)?modules\b)"),
        ("sharded_rules", rf"({_num_re(tq['sharded_rules_modules'])})(?={_W}(?:sharded\s+TypedRule\s+modules|`?RulesBatch`?\s+files))"),
        ("override_edges", rf"({_num_re(tq['total_override_edges'])})(?={_W}override\s+edges\b)"),
        ("theorems", rf"({_num_re(vg['lean_theorems_count'])})(?={_W}`?theorem`?\s+declarations)"),
        (
            "proved_faults",
            rf"({_num_re(cr['kernel_proved_structural_ref_faults'])})(?={_W}(?:(?:Lean-)?proved\s+)?reference-graph\s+faults\b)",
        ),
        ("total_refs", rf"(?:Extracted\s+Cross-References\s*\|\s*{_W}|\b)({_num_re(cr['total_extracted_refs'])})(?={_W}(?:extracted\s+refs?\b|\())"),
        ("internal_refs", rf"\({_W}({_num_re(cr['internal_refs'])})(?={_W}internal\b)"),
        ("self_or_relative_refs", rf"({_num_re(cr['self_or_relative_refs'])})(?={_W}self(?:/|\s+or\s+)relative\b)"),
        ("external_statute_refs", rf"({_num_re(cr['external_statute_refs'])})(?={_W}(?:typed\s+)?(?:`?ExternalStatuteRef`?|external\s+statute))"),
        ("historical_refs", rf"({_num_re(cr['historical_refs'])})(?={_W}historical(?:\s+baselines?)?\b)"),
        (
            "valid_internal_refs",
            rf"({_num_re(cr['valid_internal_refs_proved_in_lean'])})(?={_W}valid\s+internal\s+ref)",
        ),
        ("valid_refs_total", rf"({_num_re(cr['valid_refs_total_in_lean'])})(?={_W}total\s+valid\s+ref)"),
        (
            "total_faults",
            rf"({_num_re(fs['catalogued_findings_total'])})(?={_W}catalog(?:ed|ued)\s+(?:entries|findings)\b)",
        ),
        ("active_faults", rf"\b({_num_re(active_faults)})(?={_W}active\s+(?:T1[–-]T4|findings)\b)"),
        ("tier_T1", rf"\b({_num_re(tiers['T1'])})(?={_W}`?T1(?!\s*[–-])\b)"),
        ("tier_T2", rf"\b({_num_re(tiers['T2'])})(?={_W}`?T2(?!\s*[–-])\b)"),
        ("tier_T3", rf"\b({_num_re(tiers['T3'])})(?={_W}`?T3(?!\s*[–-])\b)"),
        ("tier_T4", rf"\b({_num_re(tiers['T4'])})(?={_W}`?T4(?!\s*[–-])\b)"),
        ("tier_Withdrawn", rf"\b({_num_re(tiers['Withdrawn'])})(?={_W}`?Withdrawn\b)"),
        (
            "l0",
            rf"({_num_re(tq['pdf_quote_strict_verbatim_L0'])})(?={_W}of{_W}{_num_re(tq['total_typed_rules'])}{_W}strict\s+verbatim)",
        ),
        ("l1_l5", rf"({_num_re(tq['pdf_quote_words_in_order_L1_to_L5'])})(?={_W}words-in-order\b)"),
        ("l3_count", rf"`?L3`?\s*:\s*{_W}({_num_re(tq['pdf_quote_level_counts']['L3'])})"),
        ("short_whole_unit", rf"({_num_re(tq['pdf_quote_short_whole_unit_count'])})(?={_W}short\s+whole-unit\b)"),
        (
            "flagged",
            rf"({_num_re(tq['pdf_quote_flagged_unverifiable_count'])})(?={_W}(?:quote\s+)?flagged\s+unverifiable\b)",
        ),
        ("quote_matched", rf"\b({_num_re(tq['pdf_quote_total_matched'])})(?={_W}(?:total\s+)?matched\b)"),
        ("quote_not_found", rf"({_num_re(tq['pdf_quote_not_found_count'])})(?={_W}`?not_found`?)"),
        ("pass2_rejected", rf"({_num_re(fs['pass2_rejected_candidates'])})(?={_W}Pass[- ]2\s+refuted\s+candidates\b)"),
        ("amendments_scored", rf"({_num_re(vg['amendments_scored'])})(?={_W}(?:Constitutional\s+Amendments|amendments\s+scored)\b)"),
        (
            "classical_choice",
            rf"Classical\.choice\s+is\s+used\s+by\s+({_num_re(vg['theorems_using_classical_choice'])})(?=\s+of\s+\d+\s+theorems?)",
        ),
        (
            "mutants_distinct_non_vacuous",
            rf"({_num_re(vg['mutants_distinct_non_vacuous'])})(?={_W}distinct,?\s+non-vacuous\s+(?:checker-input\s+)?mutants?\b)",
        ),
        ("mutants_total_runs", rf"\bof{_W}({_num_re(vg['mutants_total'])})(?={_W}runs\b)"),
        (
            "mutants_rejected",
            rf"({_num_re(vg['mutants_rejected'])})(?={_W}/{_W}{_num_re(vg['mutants_total'])}{_W}(?:proof\s+)?mutants?\b)",
        ),
        ("controls", rf"({_num_re(ctrl_p)})(?={_W}/{_W}{_num_re(ctrl_t)}{_W}controls\b)"),
        ("neutral_edits", rf"({_num_re(neut_p)})(?={_W}/{_W}{_num_re(neut_t)}{_W}neutral\s+edits\b)"),
        ("cleanroom", rf"({_num_re(clean_p)})(?={_W}/{_W}{_num_re(clean_t)}{_W}(?:clean-room|exact\s+match))"),
    ]
    return [(name, re.compile(pat, re.IGNORECASE)) for name, pat in specs]


def _collect_occurrences_by_metric(sm: dict) -> dict[str, list[Occurrence]]:
    patterns = _metric_patterns(sm)
    doc_files = [
        p
        for p in TARGET_FILES
        if p.exists() and p.name not in ("WORKLOG.md", "PROGRESS_STATE.json", "compile_grokbot_bundle.py")
    ]
    by_metric: dict[str, list[Occurrence]] = {}

    for path in doc_files:
        rel = str(path.relative_to(ROOT))
        text = path.read_text(encoding="utf-8")
        offset = 0
        for line in text.splitlines(keepends=True):
            for metric, rx in patterns:
                if metric == "nodes" and re.search(r"nodes[`,\s]+\d+[`,\s]+edges", line, re.IGNORECASE):
                    continue
                if metric == "tier_Withdrawn" and re.search(r"\bPriority\s+(?:I|II|III)\b", line):
                    continue
                if metric == "active_faults" and re.search(r"\bPriority\s+(?:I|II|III)\b", line):
                    continue
                for m in rx.finditer(line):
                    by_metric.setdefault(metric, []).append(
                        Occurrence(
                            metric=metric,
                            rel=rel,
                            path=path,
                            start=offset + m.start(1),
                            end=offset + m.end(1),
                            matched_text=m.group(1),
                        )
                    )
            offset += len(line)
    return by_metric


def _collect_occurrences(sm: dict) -> list[Occurrence]:
    by_metric = _collect_occurrences_by_metric(sm)

    # Round-robin across metrics so the selected edits are spread across all keywords
    selected: list[Occurrence] = []
    idx = 0
    metric_names = list(by_metric.keys())
    target_count = 32
    while len(selected) < target_count:
        added_in_round = False
        for metric in metric_names:
            occs = by_metric[metric]
            if idx < len(occs):
                selected.append(occs[idx])
                added_in_round = True
                if len(selected) == target_count:
                    break
        if not added_in_round:
            break
        idx += 1

    assert len(selected) >= 29, f"Expected >= 29 stated occurrences, found {len(selected)}"
    distinct_metrics = {o.metric for o in selected}
    assert len(distinct_metrics) >= 20, f"Expected >= 20 distinct metrics, got {len(distinct_metrics)}: {distinct_metrics}"
    return selected


def test_unmodified_files_pass() -> None:
    sm = json.loads((DIST_DIR / "summary_metrics.json").read_text(encoding="utf-8"))
    errors: list[str] = []
    for path in TARGET_FILES:
        if path.exists():
            errors.extend(check_text_file(path, sm))
    errors.extend(check_progress_state(sm))
    assert not errors, f"Expected unmodified files to pass, got: {errors}"


def test_20_deliberate_single_number_edits_flagged() -> None:
    sm = json.loads((DIST_DIR / "summary_metrics.json").read_text(encoding="utf-8"))
    occurrences = _collect_occurrences(sm)

    flagged = 0
    with tempfile.TemporaryDirectory() as tmp_dir:
        tmp_root = Path(tmp_dir)
        checked_unmodified: set[str] = set()

        for i, occ in enumerate(occurrences):
            orig_text = occ.path.read_text(encoding="utf-8")
            if occ.rel not in checked_unmodified:
                unmod_path = tmp_root / f"unmod_{i}_{occ.path.name}"
                unmod_path.write_text(orig_text, encoding="utf-8")
                unmod_errs = check_text_content(unmod_path.read_text(encoding="utf-8"), occ.rel, sm)
                assert not unmod_errs, f"Unmodified temp copy failed for {occ.rel}: {unmod_errs}"
                checked_unmodified.add(occ.rel)

            mutated_num = _bump_plus_one(occ.matched_text)
            mutated_text = orig_text[: occ.start] + mutated_num + orig_text[occ.end :]
            mut_path = tmp_root / f"mut_{i}_{occ.path.name}"
            mut_path.write_text(mutated_text, encoding="utf-8")

            errs = check_text_content(mut_path.read_text(encoding="utf-8"), occ.rel, sm)
            assert errs, f"Control edit NOT flagged: {occ.metric} in {occ.rel} ({occ.matched_text} -> {mutated_num})"
            flagged += 1

    distinct_metrics = len({o.metric for o in occurrences})
    assert flagged == len(occurrences) and flagged >= 29, f"Expected >= 29 flagged edits, got {flagged}/{len(occurrences)}"
    print(f"STATED NUMBERS CONTROLS PASSED: {flagged}/{len(occurrences)} single-number (+1) edits flagged across {distinct_metrics} metrics.")


def test_new_category_control_edits_flagged() -> None:
    """Ensure at least 1 seeded (+1) edit per new category (including source-tree rule comments) is flagged."""
    sm = json.loads((DIST_DIR / "summary_metrics.json").read_text(encoding="utf-8"))
    by_metric = _collect_occurrences_by_metric(sm)
    new_categories = [
        "provisos",
        "footnotes",
        "sharded_structural",
        "sharded_rules",
        "override_edges",
        "total_refs",
        "internal_refs",
        "external_statute_refs",
        "valid_refs_total",
        "active_faults",
        "tier_T1",
        "tier_T2",
        "tier_T3",
        "tier_T4",
        "tier_Withdrawn",
    ]
    flagged = 0
    for cat in new_categories:
        occs = by_metric.get(cat, [])
        assert occs, f"No stated occurrence found for new category: {cat}"
        occ = occs[0]
        orig_text = occ.path.read_text(encoding="utf-8")
        mutated_num = _bump_plus_one(occ.matched_text)
        mutated_text = orig_text[: occ.start] + mutated_num + orig_text[occ.end :]
        errs = check_text_content(mutated_text, occ.rel, sm)
        assert errs, f"New category control edit NOT flagged: {cat} in {occ.rel} ({occ.matched_text} -> {mutated_num})"
        flagged += 1

    # Also test a seeded (+1) edit on a source-tree rules comment (e.g. RulesCoverage.lean)
    exp_rules = sm["typed_rules_and_quotes"]["total_typed_rules"]
    rules_cov = ROOT / "IndConst" / "Proofs" / "RulesCoverage.lean"
    orig_rc = rules_cov.read_text(encoding="utf-8")
    m_rc = re.search(rf"({_num_re(exp_rules)})(?={_W}(?:`?TypedRule`?s|rules)\b)", orig_rc)
    assert m_rc, "No stated rule count found in IndConst/Proofs/RulesCoverage.lean"
    mutated_rc = orig_rc[: m_rc.start(1)] + _bump_plus_one(m_rc.group(1)) + orig_rc[m_rc.end(1) :]
    errs_rc = check_text_content(mutated_rc, "IndConst/Proofs/RulesCoverage.lean", sm)
    assert errs_rc, "Source-tree rules comment control edit NOT flagged"
    flagged += 1

    print(f"NEW CATEGORY CONTROLS PASSED: {flagged}/{len(new_categories) + 1} categories flagged.")


def main() -> None:
    test_unmodified_files_pass()
    test_20_deliberate_single_number_edits_flagged()
    test_new_category_control_edits_flagged()
    print("ALL STATED NUMBERS CONTROL TESTS PASSED.")


if __name__ == "__main__":
    main()
