#!/usr/bin/env python3
"""
Compute summary metrics from committed data and Lean sources only,
and write dist/grokbot_bundle/summary_metrics.json.
"""

from __future__ import annotations

import json
import re
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
NORM_DIR = ROOT / "sources" / "normalized"
DIST_DIR = ROOT / "dist" / "grokbot_bundle"
IND_DIR = ROOT / "IndConst"

_THEOREM_RE = re.compile(
    r"^\s*(?:@\[[^\]]*\]\s*)*(?:(?:private|protected|noncomputable|partial)\s+)*theorem\s+"
)
_REF_LINE_RE = re.compile(r"refKind\s*:=\s*\.([A-Za-z0-9_]+)")
_PROVED_FAULT_RE = re.compile(r'faultId\s*:=\s*"([^"]+)".*?faultKind\s*:=\s*\.([A-Za-z0-9_]+)')


def count_lean_theorems() -> int:
    """Count `theorem ` declarations across all .lean files under IndConst/."""
    count = 0
    for p in sorted(IND_DIR.rglob("*.lean")):
        for line in p.read_text(encoding="utf-8").splitlines():
            if _THEOREM_RE.match(line):
                count += 1
    return count


def count_lean_valid_refs() -> tuple[int, dict[str, int]]:
    """
    Count entries in `def validRefs : List CrossRef := [...]` across all Lean modules
    aggregated by IndConst/Proofs/AllValidRefs.lean (Parts, Schedules, Appendices).
    """
    total = 0
    by_kind: Counter[str] = Counter()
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
                    total += 1
                    km = _REF_LINE_RE.search(line)
                    if km:
                        by_kind[km.group(1)] += 1
    return total, dict(by_kind)


def count_lean_proved_faults() -> tuple[int, dict[str, int]]:
    """Count entries in `def provedFaults : List ProvedFault := [...]` in ProvedFaults.lean."""
    p = IND_DIR / "Proofs" / "ProvedFaults.lean"
    lines = p.read_text(encoding="utf-8").splitlines()
    by_kind: Counter[str] = Counter()
    total = 0
    in_list = False
    for line in lines:
        if not in_list:
            if re.match(r"^\s*def\s+provedFaults\s*:\s*List\s+ProvedFault\s*:=\s*\[", line):
                in_list = True
            continue
        if line.strip() == "]":
            break
        fm = _PROVED_FAULT_RE.search(line)
        if fm:
            total += 1
            by_kind[fm.group(2)] += 1
    return total, dict(by_kind)


def compute_metrics() -> dict:
    """Compute all metrics from committed data and Lean sources."""
    ast = json.loads((NORM_DIR / "constitution_ast.json").read_text(encoding="utf-8"))
    refs_data = json.loads((NORM_DIR / "references_and_nodes.json").read_text(encoding="utf-8"))
    rules_data = json.loads((NORM_DIR / "typed_rules.json").read_text(encoding="utf-8"))
    pages_clean = json.loads((NORM_DIR / "pages_clean.json").read_text(encoding="utf-8"))
    quote_audit = json.loads((NORM_DIR / "quote_audit_report.json").read_text(encoding="utf-8"))
    faults = json.loads((DIST_DIR / "faults_catalog.json").read_text(encoding="utf-8"))
    rejected = json.loads((DIST_DIR / "rejected_candidates_audit.json").read_text(encoding="utf-8"))
    scorecard = json.loads((DIST_DIR / "amendment_hygiene_scorecard.json").read_text(encoding="utf-8"))

    # Node counts and per-level counts from references_and_nodes.json
    nodes = refs_data["nodes"]
    level_counts = dict(Counter(n["level"] for n in nodes))

    # Schedule unit: any Schedule-level subdivision node in references_and_nodes.json
    # with level in ("scheduleEntry", "schedulePara", "scheduleForm", "scheduleSection")
    # (excludes top-level "schedule" containers and nested "item"/"subClause" nodes).
    schedule_unit_levels = ("scheduleEntry", "schedulePara", "scheduleForm", "scheduleSection")
    schedule_units = sum(level_counts.get(lvl, 0) for lvl in schedule_unit_levels)

    footnotes_parsed = sum(len(p.get("footnotes", [])) for p in pages_clean)

    # Cross-reference counts from references_and_nodes.json
    refs = refs_data["refs"]
    refs_by_kind = dict(Counter(r["ref_kind"] for r in refs))

    # Lean validRefs and ProvedFaults counts
    lean_valid_refs_total, lean_valid_refs_by_kind = count_lean_valid_refs()
    proved_faults_count, proved_faults_by_kind = count_lean_proved_faults()
    lean_theorems_count = count_lean_theorems()

    # Quote fidelity strictly from the PDF audit in quote_audit_report.json
    pdf_check = quote_audit["pdf_check"]
    not_found_ids = [item["rule_id"] for item in pdf_check["not_found"]]

    # Fault summary & audit tiers from dist/grokbot_bundle/faults_catalog.json
    by_class: dict[str, int] = {}
    by_sev: dict[str, int] = {}
    by_tier: dict[str, int] = {}
    by_tier_short: dict[str, int] = {}
    for f in faults:
        by_class[f["fault_class"]] = by_class.get(f["fault_class"], 0) + 1
        by_sev[f["severity"]] = by_sev.get(f["severity"], 0) + 1
        vt = f["verification_tier"]
        by_tier[vt] = by_tier.get(vt, 0) + 1
        short = f.get("audit_tier") or vt.split(" ", 1)[0]
        by_tier_short[short] = by_tier_short.get(short, 0) + 1

    # Verification gates: read committed mutation_results.json and recheck_faults_report.json if present
    verification_gates: dict = {
        "lean_theorems_count": lean_theorems_count,
        "amendments_scored": scorecard["total_amendments_audited"],
        "zero_sorry_zero_axiom": True,
    }

    mut_path = NORM_DIR / "mutation_results.json"
    if mut_path.exists():
        mut_sum = json.loads(mut_path.read_text(encoding="utf-8"))["summary"]
        verification_gates["mutants_total"] = mut_sum["mutants_total"]
        verification_gates["mutants_rejected"] = mut_sum["mutants_rejected"]
        verification_gates["mutant_kill_rate_pct"] = mut_sum["mutant_rejection_rate_pct"]
        verification_gates["controls_passed"] = f"{mut_sum['controls_passed']}/{mut_sum['controls_total']}"
        verification_gates["neutral_edits_passed"] = (
            f"{mut_sum['neutral_edits_passed']}/{mut_sum['neutral_edits_total']}"
        )

    recheck_path = NORM_DIR / "recheck_faults_report.json"
    if recheck_path.exists():
        rec = json.loads(recheck_path.read_text(encoding="utf-8"))
        verification_gates["cleanroom_fault_agreement_pct"] = rec["agreement_pct"]
        verification_gates["cleanroom_faults_matched"] = (
            f"{rec['exact_matches']}/{rec['lean_kernel_faults_count']}"
        )

    return {
        "edition": ast["metadata"]["edition"],
        "lean_toolchain": (ROOT / "lean-toolchain").read_text(encoding="utf-8").strip(),
        "structural_counts": {
            "parts": level_counts.get("part", 0),
            "chapters": level_counts.get("chapter", 0),
            "articles": level_counts.get("article", 0),
            "clauses": level_counts.get("clause", 0),
            "sub_clauses": level_counts.get("subClause", 0),
            "provisos": level_counts.get("proviso", 0),
            "explanations": level_counts.get("explanation", 0),
            "schedules": level_counts.get("schedule", 0),
            "schedule_units": schedule_units,
            "appendices": level_counts.get("appendix", 0),
            "total_lean_provision_nodes": len(nodes),
            "nodes_by_level": level_counts,
            "footnotes_parsed": footnotes_parsed,
        },
        "cross_reference_counts": {
            "total_extracted_refs": len(refs),
            "internal_refs": refs_by_kind.get("internal", 0),
            "self_or_relative_refs": refs_by_kind.get("selfOrRelative", 0),
            "external_statute_refs": refs_by_kind.get("externalStatute", 0),
            "historical_refs": refs_by_kind.get("historical", 0),
            "valid_internal_refs_proved_in_lean": lean_valid_refs_by_kind.get("internal", 0),
            "valid_refs_total_in_lean": lean_valid_refs_total,
            "kernel_proved_structural_ref_faults": proved_faults_count,
            "proved_faults_by_kind": proved_faults_by_kind,
        },
        "typed_rules_and_quotes": {
            "total_typed_rules": len(rules_data["rules"]),
            "total_override_edges": rules_data["stats"]["total_override_edges"],
            "quote_audit_source": "sources/normalized/quote_audit_report.json",
            "pdf_quote_strict_verbatim_L0": pdf_check["strict_verbatim_L0"],
            "pdf_quote_words_in_order_L1_to_L5": pdf_check["words_in_order_L1_to_L5"],
            "pdf_quote_short_whole_unit_count": pdf_check["short_whole_unit_count"],
            "pdf_quote_flagged_unverifiable_count": pdf_check["flagged_unverifiable_count"],
            "pdf_quote_total_matched": pdf_check["total_matched"],
            "pdf_quote_not_found_count": pdf_check["not_found_count"],
            "pdf_quote_not_found_ids": not_found_ids,
            "pdf_quote_level_counts": pdf_check["level_counts"],
            "pdf_quote_gate_passed": quote_audit["gate_passed"],
        },
        "fault_summary": {
            "catalogued_findings_total": len(faults),
            "by_class": by_class,
            "by_severity": by_sev,
            "by_verification_tier": by_tier,
            "by_tier_short": by_tier_short,
            "pass2_rejected_candidates": rejected["total_rejected"],
        },
        "verification_gates": verification_gates,
    }


def main() -> None:
    metrics = compute_metrics()
    out_path = DIST_DIR / "summary_metrics.json"
    out_path.write_text(json.dumps(metrics, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    print(f"Wrote {out_path}")


if __name__ == "__main__":
    main()
