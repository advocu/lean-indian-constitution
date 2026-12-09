#!/usr/bin/env python3
"""
Check that stated numbers and claims in docs, manifests, and generators match
dist/grokbot_bundle/summary_metrics.json and contain no stale or forbidden claims.
"""

from __future__ import annotations

import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DIST_DIR = ROOT / "dist" / "grokbot_bundle"

TARGET_FILES = [
    ROOT / "README.md",
    ROOT / "WORKLOG.md",
    DIST_DIR / "editorial_report.md",
    DIST_DIR / "GROKBOT_PUBLISH_MANIFEST.json",
    ROOT / "PROGRESS_STATE.json",
    ROOT / "pipeline" / "compile_grokbot_bundle.py",
    DIST_DIR / "SUGGESTIONS_AND_DISCOVERIES.md",
]


def _parse_int(s: str) -> int:
    return int(s.replace(",", ""))


def check_text_file(path: Path, sm: dict) -> list[str]:
    """Scan a text/markdown/json/py file line-by-line for stale metrics or forbidden claims."""
    errors: list[str] = []
    rel = str(path.relative_to(ROOT))
    sc = sm["structural_counts"]
    cr = sm["cross_reference_counts"]
    tq = sm["typed_rules_and_quotes"]
    fs = sm["fault_summary"]
    vg = sm["verification_gates"]
    tiers = fs["by_tier_short"]

    expected = {
        "nodes": sc["total_lean_provision_nodes"],
        "articles": sc["articles"],
        "clauses": sc["clauses"],
        "sub_clauses": sc["sub_clauses"],
        "provisos": sc["provisos"],
        "explanations": sc["explanations"],
        "schedule_units": sc["schedule_units"],
        "footnotes": sc["footnotes_parsed"],
        "rules": tq["total_typed_rules"],
        "theorems": vg["lean_theorems_count"],
        "proved_faults": cr["kernel_proved_structural_ref_faults"],
        "valid_internal_refs": cr["valid_internal_refs_proved_in_lean"],
        "l0": tq["pdf_quote_strict_verbatim_L0"],
        "l1_l5": tq["pdf_quote_words_in_order_L1_to_L5"],
        "quote_matched": tq["pdf_quote_total_matched"],
        "quote_not_found": tq["pdf_quote_not_found_count"],
        "total_faults": fs["catalogued_findings_total"],
    }

    lines = path.read_text(encoding="utf-8").splitlines()
    for lineno, line in enumerate(lines, start=1):
        # Historical WORKLOG lines explicitly marked "(at that time)" are allowed to keep old numbers
        if path.name == "WORKLOG.md" and "at that time" in line:
            continue

        # 1. Forbidden claims
        if re.search(r"\b100(?:\.0+)?%\s*(?:of\s+the\s+Constitution|corpus|coverage|fidelity|verbatim|quote)", line, re.I):
            errors.append(f"{rel}:{lineno}: forbidden 100% coverage/fidelity claim: {line.strip()}")
        if re.search(r"(?:coverage|fidelity|verbatim|quote\s+fidelity)\s*\(?100(?:\.0+)?%\)?", line, re.I):
            errors.append(f"{rel}:{lineno}: forbidden 100% coverage/fidelity claim: {line.strip()}")
        if re.search(r"\b35\s+(?:proved|Lean|tier\s*1)", line, re.I):
            errors.append(f"{rel}:{lineno}: forbidden '35 proved' claim: {line.strip()}")
        if re.search(r"\b50\s+(?:verified|confirmed)\b", line, re.I):
            errors.append(f"{rel}:{lineno}: forbidden '50 verified/confirmed' claim: {line.strip()}")
        if re.search(r"verified\s+constitutional\s+defects", line, re.I):
            errors.append(f"{rel}:{lineno}: forbidden 'verified constitutional defects' wording: {line.strip()}")

        # 2. Stated metric checks
        for m in re.finditer(r"(?<!Lean )\b([0-9][0-9,]*)\s+(?:Canonical\s+Lean\s+(?:4\s+)?)?(?:`?ProvisionNode`?s|provision\s+nodes|canonical\s+typed\s+nodes)\b", line, re.I):
            val = _parse_int(m.group(1))
            if val != expected["nodes"]:
                errors.append(f"{rel}:{lineno}: nodes={val} != {expected['nodes']}")

        for m in re.finditer(r"\b([0-9][0-9,]*)\s+(?:`?TypedRule`?s|typed\s+rules)\b", line, re.I):
            val = _parse_int(m.group(1))
            if val != expected["rules"]:
                errors.append(f"{rel}:{lineno}: rules={val} != {expected['rules']}")

        for m in re.finditer(r"\b([0-9][0-9,]*)\s+Articles?\b", line):
            val = _parse_int(m.group(1))
            # Skip historical "395 Articles" or subset counts like "in 16 Articles"
            if (val == 395 and "395 Articles" in line) or (val == 16 and "in 16 Articles" in line):
                continue
            if val != expected["articles"]:
                errors.append(f"{rel}:{lineno}: articles={val} != {expected['articles']}")

        for m in re.finditer(r"\b([0-9][0-9,]*)\s+Clauses\b", line):
            val = _parse_int(m.group(1))
            if val != expected["clauses"]:
                errors.append(f"{rel}:{lineno}: clauses={val} != {expected['clauses']}")

        for m in re.finditer(r"\b([0-9][0-9,]*)\s+Sub-clauses\b", line):
            val = _parse_int(m.group(1))
            if val != expected["sub_clauses"]:
                errors.append(f"{rel}:{lineno}: sub_clauses={val} != {expected['sub_clauses']}")

        for m in re.finditer(r"\b([0-9][0-9,]*)\s+schedule\s+units\b", line, re.I):
            val = _parse_int(m.group(1))
            if val != expected["schedule_units"]:
                errors.append(f"{rel}:{lineno}: schedule_units={val} != {expected['schedule_units']}")

        for m in re.finditer(r"\*\*([0-9][0-9,]*)\*\*\s+(?:unique\s+)?(?:bottom-of-page\s+)?(?:official\s+)?footnotes", line, re.I):
            val = _parse_int(m.group(1))
            if val != expected["footnotes"]:
                errors.append(f"{rel}:{lineno}: footnotes={val} != {expected['footnotes']}")

        for m in re.finditer(r"\b([0-9]+)\*\*\s+`?theorem`?\s+declarations", line, re.I):
            val = _parse_int(m.group(1))
            if val != expected["theorems"]:
                errors.append(f"{rel}:{lineno}: theorems={val} != {expected['theorems']}")

        for m in re.finditer(r"\b([0-9]+)\s+(?:proved\s+)?reference-graph\s+faults\b", line, re.I):
            val = _parse_int(m.group(1))
            if val != expected["proved_faults"]:
                errors.append(f"{rel}:{lineno}: proved_faults={val} != {expected['proved_faults']}")

        for m in re.finditer(r"\b([0-9]+)\s*/\s*([0-9]+)\*\*?\s+clean-room", line, re.I):
            v1, v2 = _parse_int(m.group(1)), _parse_int(m.group(2))
            if v1 != expected["proved_faults"] or v2 != expected["proved_faults"]:
                errors.append(f"{rel}:{lineno}: clean-room={v1}/{v2} != {expected['proved_faults']}/{expected['proved_faults']}")

        for m in re.finditer(r"\b([0-9][0-9,]*)\s+valid\s+internal\s+ref", line, re.I):
            val = _parse_int(m.group(1))
            if val != expected["valid_internal_refs"]:
                errors.append(f"{rel}:{lineno}: valid_internal_refs={val} != {expected['valid_internal_refs']}")

        for m in re.finditer(r"\*\*([0-9][0-9,]*)\s+of\s+([0-9][0-9,]*)\*\*\s+strict\s+verbatim", line, re.I):
            v1, v2 = _parse_int(m.group(1)), _parse_int(m.group(2))
            if v1 != expected["l0"] or v2 != expected["rules"]:
                errors.append(f"{rel}:{lineno}: strict_verbatim_L0={v1}/{v2} != {expected['l0']}/{expected['rules']}")

        for m in re.finditer(r"\*\*([0-9]+)\*\*\s+`?not_found`?", line, re.I):
            val = _parse_int(m.group(1))
            if val != expected["quote_not_found"]:
                errors.append(f"{rel}:{lineno}: not_found={val} != {expected['quote_not_found']}")

        # Tier counts when explicitly paired like "1 T1, 22 T2, 10 T3, 4 T4, 13 Withdrawn"
        tier_m = re.search(
            r"\b(\d+)\s*`?T1`?,\s*\*{0,2}(\d+)\*{0,2}\s*`?T2`?,\s*\*{0,2}(\d+)\*{0,2}\s*`?T3`?,\s*\*{0,2}(\d+)\*{0,2}\s*`?T4`?,\s*\*{0,2}(\d+)\*{0,2}\s*`?Withdrawn`?",
            line,
        )
        if tier_m:
            got = [int(tier_m.group(i)) for i in range(1, 6)]
            exp = [tiers["T1"], tiers["T2"], tiers["T3"], tiers["T4"], tiers["Withdrawn"]]
            if got != exp:
                errors.append(f"{rel}:{lineno}: tier counts {got} != {exp}")

    return errors


def check_progress_state(sm: dict) -> list[str]:
    """Check PROGRESS_STATE.json structured fields against summary_metrics.json."""
    errors: list[str] = []
    p = ROOT / "PROGRESS_STATE.json"
    ps = json.loads(p.read_text(encoding="utf-8"))
    cc = ps.get("corpus_counts", {})
    sc = sm["structural_counts"]
    cr = sm["cross_reference_counts"]
    tq = sm["typed_rules_and_quotes"]
    fs = sm["fault_summary"]
    vg = sm["verification_gates"]

    checks = [
        ("parts", sc["parts"]),
        ("chapters", sc["chapters"]),
        ("articles", sc["articles"]),
        ("clauses", sc["clauses"]),
        ("sub_clauses", sc["sub_clauses"]),
        ("provisos", sc["provisos"]),
        ("explanations", sc["explanations"]),
        ("schedules", sc["schedules"]),
        ("schedule_units", sc["schedule_units"]),
        ("appendices", sc["appendices"]),
        ("footnotes_parsed", sc["footnotes_parsed"]),
        ("lean_provision_nodes", sc["total_lean_provision_nodes"]),
        ("extracted_refs_total", cr["total_extracted_refs"]),
        ("internal_refs", cr["internal_refs"]),
        ("valid_internal_refs_proved_in_lean", cr["valid_internal_refs_proved_in_lean"]),
        ("proved_faults_kernel", cr["kernel_proved_structural_ref_faults"]),
        ("lean_theorems_count", vg["lean_theorems_count"]),
        ("typed_rules_total", tq["total_typed_rules"]),
        ("pdf_quote_strict_verbatim_L0", tq["pdf_quote_strict_verbatim_L0"]),
        ("pdf_quote_words_in_order_L1_to_L5", tq["pdf_quote_words_in_order_L1_to_L5"]),
        ("pdf_quote_total_matched", tq["pdf_quote_total_matched"]),
        ("pdf_quote_not_found_count", tq["pdf_quote_not_found_count"]),
        ("cataloged_entries_total", fs["catalogued_findings_total"]),
        ("pass2_rejected_candidates", fs["pass2_rejected_candidates"]),
        ("amendments_scored", vg["amendments_scored"]),
    ]
    for key, exp in checks:
        if cc.get(key) != exp:
            errors.append(f"PROGRESS_STATE.json: corpus_counts.{key}={cc.get(key)} != {exp}")
    if cc.get("cataloged_entries_by_tier") != fs["by_tier_short"]:
        errors.append(
            f"PROGRESS_STATE.json: cataloged_entries_by_tier={cc.get('cataloged_entries_by_tier')} != {fs['by_tier_short']}"
        )
    return errors


def main() -> None:
    sm = json.loads((DIST_DIR / "summary_metrics.json").read_text(encoding="utf-8"))
    errors: list[str] = []
    for path in TARGET_FILES:
        if path.exists():
            errors.extend(check_text_file(path, sm))
        else:
            errors.append(f"{path.relative_to(ROOT)}:1: missing target file")
    errors.extend(check_progress_state(sm))

    if errors:
        print("STATED NUMBERS CHECK FAILED:")
        for e in errors:
            print(f"  {e}")
        sys.exit(1)
    print("STATED NUMBERS CHECK PASSED: all docs and manifests match summary_metrics.json.")


if __name__ == "__main__":
    main()
