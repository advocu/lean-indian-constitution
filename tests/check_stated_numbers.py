#!/usr/bin/env python3
"""
Check that stated numbers and claims in docs, manifests, and generators match
dist/grokbot_bundle/summary_metrics.json AND recomputed values from data/Lean sources,
and contain no stale or forbidden claims.
"""

from __future__ import annotations

import json
import re
import sys
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
NORM_DIR = ROOT / "sources" / "normalized"
DIST_DIR = ROOT / "dist" / "grokbot_bundle"
IND_DIR = ROOT / "IndConst"

TARGET_FILES = [
    ROOT / "README.md",
    ROOT / "WORKLOG.md",
    DIST_DIR / "editorial_report.md",
    DIST_DIR / "GROKBOT_PUBLISH_MANIFEST.json",
    ROOT / "PROGRESS_STATE.json",
    ROOT / "pipeline" / "compile_grokbot_bundle.py",
    DIST_DIR / "SUGGESTIONS_AND_DISCOVERIES.md",
]

_THEOREM_RE = re.compile(
    r"^\s*(?:@\[[^\]]*\]\s*)*(?:(?:private|protected|noncomputable|partial)\s+)*theorem\s+"
)
_REF_LINE_RE = re.compile(r"refKind\s*:=\s*\.([A-Za-z0-9_]+)")
_PROVED_FAULT_RE = re.compile(r'faultId\s*:=\s*"([^"]+)".*?faultKind\s*:=\s*\.([A-Za-z0-9_]+)')

# Formatting tokens allowed between a number and its label or around '/'
_W = r"[\s*`\[\]()]*"
_NUM = r"([0-9][0-9,]*)"


def _parse_int(s: str) -> int:
    return int(s.replace(",", ""))


def verify_summary_metrics_against_data(sm: dict) -> list[str]:
    """Recompute cheap metrics directly from JSON/Lean sources and verify summary_metrics.json."""
    errors: list[str] = []
    sc = sm["structural_counts"]
    cr = sm["cross_reference_counts"]
    tq = sm["typed_rules_and_quotes"]
    fs = sm["fault_summary"]
    vg = sm["verification_gates"]

    # 1. Nodes and refs from references_and_nodes.json
    refs_data = json.loads((NORM_DIR / "references_and_nodes.json").read_text(encoding="utf-8"))
    nodes = refs_data["nodes"]
    refs = refs_data["refs"]
    level_counts = dict(Counter(n["level"] for n in nodes))
    if sc["total_lean_provision_nodes"] != len(nodes):
        errors.append(f"summary_metrics.json: total_lean_provision_nodes={sc['total_lean_provision_nodes']} != {len(nodes)}")
    for lvl, key in [
        ("part", "parts"),
        ("chapter", "chapters"),
        ("article", "articles"),
        ("clause", "clauses"),
        ("subClause", "sub_clauses"),
        ("proviso", "provisos"),
        ("explanation", "explanations"),
        ("schedule", "schedules"),
        ("appendix", "appendices"),
    ]:
        if sc[key] != level_counts.get(lvl, 0):
            errors.append(f"summary_metrics.json: {key}={sc[key]} != {level_counts.get(lvl, 0)}")
    if cr["total_extracted_refs"] != len(refs):
        errors.append(f"summary_metrics.json: total_extracted_refs={cr['total_extracted_refs']} != {len(refs)}")

    # 2. Rules from typed_rules.json
    rules_data = json.loads((NORM_DIR / "typed_rules.json").read_text(encoding="utf-8"))
    if tq["total_typed_rules"] != len(rules_data["rules"]):
        errors.append(f"summary_metrics.json: total_typed_rules={tq['total_typed_rules']} != {len(rules_data['rules'])}")

    # 3. Lean theorems, validRefs, provedFaults
    thm_count = 0
    for p in sorted(IND_DIR.rglob("*.lean")):
        for line in p.read_text(encoding="utf-8").splitlines():
            if _THEOREM_RE.match(line):
                thm_count += 1
    if vg["lean_theorems_count"] != thm_count:
        errors.append(f"summary_metrics.json: lean_theorems_count={vg['lean_theorems_count']} != {thm_count}")

    valid_total = 0
    valid_by_kind: Counter[str] = Counter()
    for sub in ("Parts", "Schedules", "Appendices"):
        for p in sorted((IND_DIR / sub).rglob("*.lean")):
            in_list = False
            for line in p.read_text(encoding="utf-8").splitlines():
                if not in_list:
                    if re.match(r"^\s*def\s+validRefs\s*:\s*List\s+CrossRef\s*:=\s*\[", line):
                        in_list = True
                    continue
                if line.strip() == "]":
                    break
                if "refId :=" in line:
                    valid_total += 1
                    km = _REF_LINE_RE.search(line)
                    if km:
                        valid_by_kind[km.group(1)] += 1
    if cr["valid_refs_total_in_lean"] != valid_total:
        errors.append(f"summary_metrics.json: valid_refs_total_in_lean={cr['valid_refs_total_in_lean']} != {valid_total}")
    if cr["valid_internal_refs_proved_in_lean"] != valid_by_kind.get("internal", 0):
        errors.append(
            f"summary_metrics.json: valid_internal_refs_proved_in_lean={cr['valid_internal_refs_proved_in_lean']} != {valid_by_kind.get('internal', 0)}"
        )

    pf_total = 0
    pf_lines = (IND_DIR / "Proofs" / "ProvedFaults.lean").read_text(encoding="utf-8").splitlines()
    in_pf = False
    for line in pf_lines:
        if not in_pf:
            if re.match(r"^\s*def\s+provedFaults\s*:\s*List\s+ProvedFault\s*:=\s*\[", line):
                in_pf = True
            continue
        if line.strip() == "]":
            break
        if _PROVED_FAULT_RE.search(line):
            pf_total += 1
    if cr["kernel_proved_structural_ref_faults"] != pf_total:
        errors.append(f"summary_metrics.json: kernel_proved_structural_ref_faults={cr['kernel_proved_structural_ref_faults']} != {pf_total}")

    # 4. Faults catalog
    faults = json.loads((DIST_DIR / "faults_catalog.json").read_text(encoding="utf-8"))
    if fs["catalogued_findings_total"] != len(faults):
        errors.append(f"summary_metrics.json: catalogued_findings_total={fs['catalogued_findings_total']} != {len(faults)}")

    # 5. Quote audit, mutation results, and clean-room recheck reports
    qa_path = NORM_DIR / "quote_audit_report.json"
    if qa_path.exists():
        pdf_check = json.loads(qa_path.read_text(encoding="utf-8"))["pdf_check"]
        for sm_key, qa_key in [
            ("pdf_quote_strict_verbatim_L0", "strict_verbatim_L0"),
            ("pdf_quote_words_in_order_L1_to_L5", "words_in_order_L1_to_L5"),
            ("pdf_quote_short_whole_unit_count", "short_whole_unit_count"),
            ("pdf_quote_flagged_unverifiable_count", "flagged_unverifiable_count"),
            ("pdf_quote_total_matched", "total_matched"),
            ("pdf_quote_not_found_count", "not_found_count"),
            ("pdf_quote_level_counts", "level_counts"),
        ]:
            if tq.get(sm_key) != pdf_check.get(qa_key):
                errors.append(f"summary_metrics.json: {sm_key}={tq.get(sm_key)} != {pdf_check.get(qa_key)}")

    mut_path = NORM_DIR / "mutation_results.json"
    if mut_path.exists():
        mut_sum = json.loads(mut_path.read_text(encoding="utf-8"))["summary"]
        if vg.get("mutants_total") != mut_sum["mutants_total"]:
            errors.append(f"summary_metrics.json: mutants_total={vg.get('mutants_total')} != {mut_sum['mutants_total']}")
        if vg.get("mutants_rejected") != mut_sum["mutants_rejected"]:
            errors.append(f"summary_metrics.json: mutants_rejected={vg.get('mutants_rejected')} != {mut_sum['mutants_rejected']}")
        exp_ctrl = f"{mut_sum['controls_passed']}/{mut_sum['controls_total']}"
        if vg.get("controls_passed") != exp_ctrl:
            errors.append(f"summary_metrics.json: controls_passed={vg.get('controls_passed')} != {exp_ctrl}")
        exp_neut = f"{mut_sum['neutral_edits_passed']}/{mut_sum['neutral_edits_total']}"
        if vg.get("neutral_edits_passed") != exp_neut:
            errors.append(f"summary_metrics.json: neutral_edits_passed={vg.get('neutral_edits_passed')} != {exp_neut}")

    rec_path = NORM_DIR / "recheck_faults_report.json"
    if rec_path.exists():
        rec = json.loads(rec_path.read_text(encoding="utf-8"))
        exp_rec = f"{rec['exact_matches']}/{rec['lean_kernel_faults_count']}"
        if vg.get("cleanroom_faults_matched") != exp_rec:
            errors.append(f"summary_metrics.json: cleanroom_faults_matched={vg.get('cleanroom_faults_matched')} != {exp_rec}")

    if vg.get("theorems_using_classical_choice") is None:
        errors.append("summary_metrics.json: theorems_using_classical_choice is null")

    return errors


def check_text_content(content: str, rel: str, sm: dict, is_worklog: bool = False) -> list[str]:
    """Scan text/markdown/json/py content line-by-line for stale metrics or forbidden claims."""
    errors: list[str] = []
    sc = sm["structural_counts"]
    cr = sm["cross_reference_counts"]
    tq = sm["typed_rules_and_quotes"]
    fs = sm["fault_summary"]
    vg = sm["verification_gates"]
    tiers = fs["by_tier_short"]
    level_counts = tq["pdf_quote_level_counts"]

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
        "short_whole_unit": tq["pdf_quote_short_whole_unit_count"],
        "flagged": tq["pdf_quote_flagged_unverifiable_count"],
        "quote_matched": tq["pdf_quote_total_matched"],
        "quote_not_found": tq["pdf_quote_not_found_count"],
        "total_faults": fs["catalogued_findings_total"],
        "mutants_total": vg["mutants_total"],
        "mutants_rejected": vg["mutants_rejected"],
        "controls": vg["controls_passed"],
        "neutral_edits": vg["neutral_edits_passed"],
        "cleanroom": vg["cleanroom_faults_matched"],
        "classical_choice": vg.get("theorems_using_classical_choice"),
    }

    for lineno, line in enumerate(content.splitlines(), start=1):
        # Historical WORKLOG lines explicitly marked "(at that time)" are allowed to keep old numbers
        if is_worklog and "at that time" in line:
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
        if re.search(r"\bzero\s+`?axiom`?s?\b|\bunchecked\s+axioms\b", line, re.I):
            errors.append(f"{rel}:{lineno}: forbidden 'zero axiom' / 'unchecked axioms' claim: {line.strip()}")

        # Classical.choice placeholder/count check
        cc_m = re.search(r"Classical\.choice\s+is\s+used\s+by\s+(\d+|TBD)(?:\s+of\s+(\d+))?\s+theorems?", line)
        if cc_m:
            raw_cc = cc_m.group(1)
            raw_tot = cc_m.group(2)
            exp_cc = expected["classical_choice"]
            if exp_cc is None:
                errors.append(
                    f"{rel}:{lineno}: theorems_using_classical_choice is null in summary_metrics.json (stated={raw_cc})"
                )
            elif raw_cc == "TBD" or _parse_int(raw_cc) != exp_cc:
                errors.append(f"{rel}:{lineno}: Classical.choice count={raw_cc} != {exp_cc}")
            if raw_tot is not None and _parse_int(raw_tot) != expected["theorems"]:
                errors.append(f"{rel}:{lineno}: Classical.choice total={raw_tot} != {expected['theorems']}")

        # 2. Stated metric checks (robust to markdown/formatting between figure and label)
        for m in re.finditer(
            r"(?<!Lean )" + _NUM + _W + r"(?:Canonical\s+Lean\s+(?:4\s+)?)?(?:`?ProvisionNode`?s|(?:canonical\s+typed\s+|provision\s+|Lean\s+)?nodes)\b",
            line,
            re.I,
        ):
            # Skip cross-reference graph node counts (e.g. "509 nodes, 396 edges")
            if re.search(r"nodes[`,\s]+\d+[`,\s]+edges", line, re.I):
                continue
            val = _parse_int(m.group(1))
            if val != expected["nodes"]:
                errors.append(f"{rel}:{lineno}: nodes={val} != {expected['nodes']}")

        for m in re.finditer(_NUM + _W + r"(?:`?TypedRule`?s|typed\s+(?:semantic\s+)?rules)\b", line, re.I):
            val = _parse_int(m.group(1))
            if val != expected["rules"]:
                errors.append(f"{rel}:{lineno}: rules={val} != {expected['rules']}")

        for m in re.finditer(r"\b" + _NUM + _W + r"Articles?\b", line):
            val = _parse_int(m.group(1))
            if (val == 395 and "395 Articles" in line) or (val == 16 and "in 16 Articles" in line):
                continue
            if val != expected["articles"]:
                errors.append(f"{rel}:{lineno}: articles={val} != {expected['articles']}")

        for m in re.finditer(r"\b" + _NUM + _W + r"Clauses\b", line):
            val = _parse_int(m.group(1))
            if val != expected["clauses"]:
                errors.append(f"{rel}:{lineno}: clauses={val} != {expected['clauses']}")

        for m in re.finditer(r"\b" + _NUM + _W + r"Sub-clauses\b", line):
            val = _parse_int(m.group(1))
            if val != expected["sub_clauses"]:
                errors.append(f"{rel}:{lineno}: sub_clauses={val} != {expected['sub_clauses']}")

        for m in re.finditer(r"\b" + _NUM + _W + r"schedule\s+units\b", line, re.I):
            val = _parse_int(m.group(1))
            if val != expected["schedule_units"]:
                errors.append(f"{rel}:{lineno}: schedule_units={val} != {expected['schedule_units']}")

        for m in re.finditer(_NUM + _W + r"(?:unique\s+)?(?:bottom-of-page\s+)?(?:official\s+)?footnotes", line, re.I):
            val = _parse_int(m.group(1))
            if val != expected["footnotes"]:
                errors.append(f"{rel}:{lineno}: footnotes={val} != {expected['footnotes']}")

        for m in re.finditer(_NUM + _W + r"`?theorem`?\s+declarations", line, re.I):
            val = _parse_int(m.group(1))
            if val != expected["theorems"]:
                errors.append(f"{rel}:{lineno}: theorems={val} != {expected['theorems']}")

        for m in re.finditer(_NUM + _W + r"(?:(?:Lean-)?proved\s+)?reference-graph\s+faults\b", line, re.I):
            val = _parse_int(m.group(1))
            if val != expected["proved_faults"]:
                errors.append(f"{rel}:{lineno}: proved_faults={val} != {expected['proved_faults']}")

        for m in re.finditer(_NUM + _W + r"valid\s+internal\s+ref", line, re.I):
            val = _parse_int(m.group(1))
            if val != expected["valid_internal_refs"]:
                errors.append(f"{rel}:{lineno}: valid_internal_refs={val} != {expected['valid_internal_refs']}")

        for m in re.finditer(_NUM + _W + r"catalog(?:ed|ued)\s+(?:entries|findings)\b", line, re.I):
            val = _parse_int(m.group(1))
            if val != expected["total_faults"]:
                errors.append(f"{rel}:{lineno}: total_faults={val} != {expected['total_faults']}")

        # Quote audit figures
        for m in re.finditer(_NUM + _W + r"of" + _W + _NUM + _W + r"strict\s+verbatim", line, re.I):
            v1, v2 = _parse_int(m.group(1)), _parse_int(m.group(2))
            if v1 != expected["l0"] or v2 != expected["rules"]:
                errors.append(f"{rel}:{lineno}: strict_verbatim_L0={v1}/{v2} != {expected['l0']}/{expected['rules']}")

        for m in re.finditer(_NUM + _W + r"words-in-order\b", line, re.I):
            val = _parse_int(m.group(1))
            if val != expected["l1_l5"]:
                errors.append(f"{rel}:{lineno}: words_in_order={val} != {expected['l1_l5']}")

        for m in re.finditer(r"`?(L[0-5])`?\s*:\s*" + _W + _NUM, line):
            lvl, val = m.group(1), _parse_int(m.group(2))
            if val != level_counts.get(lvl):
                errors.append(f"{rel}:{lineno}: {lvl}={val} != {level_counts.get(lvl)}")

        for m in re.finditer(_NUM + _W + r"short\s+whole-unit\b", line, re.I):
            val = _parse_int(m.group(1))
            if val != expected["short_whole_unit"]:
                errors.append(f"{rel}:{lineno}: short_whole_unit={val} != {expected['short_whole_unit']}")

        for m in re.finditer(_NUM + _W + r"(?:quote\s+)?flagged\s+unverifiable\b", line, re.I):
            val = _parse_int(m.group(1))
            if val != expected["flagged"]:
                errors.append(f"{rel}:{lineno}: flagged_unverifiable={val} != {expected['flagged']}")

        for m in re.finditer(r"\b" + _NUM + _W + r"(?:total\s+)?matched\b", line, re.I):
            val = _parse_int(m.group(1))
            if val != expected["quote_matched"]:
                errors.append(f"{rel}:{lineno}: quote_matched={val} != {expected['quote_matched']}")

        for m in re.finditer(_NUM + _W + r"`?not_found`?", line, re.I):
            val = _parse_int(m.group(1))
            if val != expected["quote_not_found"]:
                errors.append(f"{rel}:{lineno}: not_found={val} != {expected['quote_not_found']}")

        # Mutation harness & clean-room checks
        for m in re.finditer(_NUM + _W + r"/" + _W + _NUM + _W + r"(?:proof\s+)?mutants?\b", line, re.I):
            v1, v2 = _parse_int(m.group(1)), _parse_int(m.group(2))
            if v1 != expected["mutants_rejected"] or v2 != expected["mutants_total"]:
                errors.append(
                    f"{rel}:{lineno}: mutants={v1}/{v2} != {expected['mutants_rejected']}/{expected['mutants_total']}"
                )

        for m in re.finditer(_NUM + _W + r"mutants?\s+rejected\b", line, re.I):
            val = _parse_int(m.group(1))
            if val != expected["mutants_rejected"]:
                errors.append(f"{rel}:{lineno}: mutants_rejected={val} != {expected['mutants_rejected']}")

        for m in re.finditer(_NUM + _W + r"/" + _W + _NUM + _W + r"controls\b", line, re.I):
            got = f"{_parse_int(m.group(1))}/{_parse_int(m.group(2))}"
            if got != expected["controls"]:
                errors.append(f"{rel}:{lineno}: controls={got} != {expected['controls']}")

        for m in re.finditer(_NUM + _W + r"/" + _W + _NUM + _W + r"neutral\s+edits\b", line, re.I):
            got = f"{_parse_int(m.group(1))}/{_parse_int(m.group(2))}"
            if got != expected["neutral_edits"]:
                errors.append(f"{rel}:{lineno}: neutral_edits={got} != {expected['neutral_edits']}")

        for m in re.finditer(_NUM + _W + r"/" + _W + _NUM + _W + r"(?:clean-room|exact\s+match)", line, re.I):
            got = f"{_parse_int(m.group(1))}/{_parse_int(m.group(2))}"
            if got != expected["cleanroom"]:
                errors.append(f"{rel}:{lineno}: cleanroom={got} != {expected['cleanroom']}")

        # Tier counts when explicitly paired like "1 T1, 22 T2, 10 T3, 4 T4, 13 Withdrawn"
        tier_m = re.search(
            _NUM + _W + r"`?T1`?\s*,\s*" + _W + _NUM + _W + r"`?T2`?\s*,\s*" + _W
            + _NUM + _W + r"`?T3`?\s*,\s*" + _W + _NUM + _W + r"`?T4`?\s*[,;]\s*" + _W
            + _NUM + _W + r"`?Withdrawn`?",
            line,
        )
        if tier_m:
            got = [_parse_int(tier_m.group(i)) for i in range(1, 6)]
            exp = [tiers["T1"], tiers["T2"], tiers["T3"], tiers["T4"], tiers["Withdrawn"]]
            if got != exp:
                errors.append(f"{rel}:{lineno}: tier counts {got} != {exp}")

    return errors


def check_text_file(path: Path, sm: dict) -> list[str]:
    """Read a text/markdown/json/py file and check it."""
    rel = str(path.relative_to(ROOT))
    return check_text_content(path.read_text(encoding="utf-8"), rel, sm, is_worklog=(path.name == "WORKLOG.md"))


def check_progress_state_data(ps: dict, sm: dict) -> list[str]:
    """Check PROGRESS_STATE.json structured fields against summary_metrics.json."""
    errors: list[str] = []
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
        ("pdf_quote_short_whole_unit_count", tq["pdf_quote_short_whole_unit_count"]),
        ("pdf_quote_flagged_unverifiable_count", tq["pdf_quote_flagged_unverifiable_count"]),
        ("pdf_quote_total_matched", tq["pdf_quote_total_matched"]),
        ("pdf_quote_not_found_count", tq["pdf_quote_not_found_count"]),
        ("cataloged_entries_total", fs["catalogued_findings_total"]),
        ("pass2_rejected_candidates", fs["pass2_rejected_candidates"]),
        ("amendments_scored", vg["amendments_scored"]),
        ("mutants_total", vg["mutants_total"]),
        ("mutants_rejected", vg["mutants_rejected"]),
        ("cleanroom_faults_matched", vg["cleanroom_faults_matched"]),
    ]
    for key, exp in checks:
        if cc.get(key) != exp:
            errors.append(f"PROGRESS_STATE.json: corpus_counts.{key}={cc.get(key)} != {exp}")
    if cc.get("cataloged_entries_by_tier") != fs["by_tier_short"]:
        errors.append(
            f"PROGRESS_STATE.json: cataloged_entries_by_tier={cc.get('cataloged_entries_by_tier')} != {fs['by_tier_short']}"
        )
    return errors


def check_progress_state(sm: dict) -> list[str]:
    """Check PROGRESS_STATE.json on disk against summary_metrics.json."""
    p = ROOT / "PROGRESS_STATE.json"
    ps = json.loads(p.read_text(encoding="utf-8"))
    return check_progress_state_data(ps, sm)


def main() -> None:
    sm = json.loads((DIST_DIR / "summary_metrics.json").read_text(encoding="utf-8"))
    errors: list[str] = []
    errors.extend(verify_summary_metrics_against_data(sm))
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
    print("STATED NUMBERS CHECK PASSED: all docs, manifests, and data match summary_metrics.json.")


if __name__ == "__main__":
    main()
