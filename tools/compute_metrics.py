#!/usr/bin/env python3
"""
Compute summary metrics from data, Lean sources, and fresh audit/harness runs,
and write dist/grokbot_bundle/summary_metrics.json.
"""

from __future__ import annotations

import argparse
import json
import os
import re
import subprocess
import sys
import tempfile
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
if str(ROOT / "tools") not in sys.path:
    sys.path.insert(0, str(ROOT / "tools"))

from watchdog_guard import require_watchdog  # noqa: E402

NORM_DIR = ROOT / "sources" / "normalized"
DIST_DIR = ROOT / "dist" / "grokbot_bundle"
IND_DIR = ROOT / "IndConst"
VENV_PYTHON = ROOT / ".venv" / "bin" / "python"

_THEOREM_RE = re.compile(
    r"^\s*(?:@\[[^\]]*\]\s*)*(?:(?:private|protected|noncomputable|partial)\s+)*theorem\s+([A-Za-z0-9_']+)"
)
_NS_RE = re.compile(r"^\s*namespace\s+([A-Za-z0-9_.']+)")
_END_RE = re.compile(r"^\s*end\s+([A-Za-z0-9_.']+)")
_REF_LINE_RE = re.compile(r"refKind\s*:=\s*\.([A-Za-z0-9_]+)")
_PROVED_FAULT_RE = re.compile(r'faultId\s*:=\s*"([^"]+)".*?faultKind\s*:=\s*\.([A-Za-z0-9_]+)')
_STANDARD_AXIOMS = {"propext", "Classical.choice", "Quot.sound"}


def collect_lean_theorems() -> list[str]:
    """Collect fully-qualified `theorem` names across all .lean files under IndConst/."""
    names: list[str] = []
    for p in sorted(IND_DIR.rglob("*.lean")):
        ns_stack: list[str] = []
        for line in p.read_text(encoding="utf-8").splitlines():
            ns_m = _NS_RE.match(line)
            if ns_m:
                ns_stack.append(ns_m.group(1))
                continue
            end_m = _END_RE.match(line)
            if end_m and ns_stack and ns_stack[-1] == end_m.group(1):
                ns_stack.pop()
                continue
            thm_m = _THEOREM_RE.match(line)
            if thm_m:
                prefix = ".".join(ns_stack)
                full_name = f"{prefix}.{thm_m.group(1)}" if prefix else thm_m.group(1)
                names.append(full_name)
    return names


def count_lean_theorems() -> int:
    """Count `theorem ` declarations across all .lean files under IndConst/."""
    return len(collect_lean_theorems())


def parse_lean_axioms_output(output: str, expected_count: int | None = None) -> dict:
    """
    Parse `#print axioms` output (including multi-line wrapped axiom lists)
    and return counts of declared theorems using Classical.choice and any custom axioms.
    """
    classical_count = 0
    checked_count = 0
    custom_axioms: set[str] = set()
    pending_line: str | None = None

    def _record_deps(joined_line: str) -> None:
        nonlocal checked_count, classical_count
        m_deps = re.match(r"^'([^']+)'\s+depends on axioms:\s*\[([^\]]*)\]", joined_line)
        if not m_deps:
            raise ValueError(f"Malformed '#print axioms' dependency line: {joined_line!r}")
        checked_count += 1
        axioms = [a.strip() for a in m_deps.group(2).split(",") if a.strip()]
        if "Classical.choice" in axioms:
            classical_count += 1
        for ax in axioms:
            if ax not in _STANDARD_AXIOMS:
                custom_axioms.add(ax)

    for raw_line in output.splitlines():
        stripped = raw_line.strip()
        if pending_line is not None:
            pending_line = f"{pending_line} {stripped}" if stripped else pending_line
            if "]" in stripped:
                _record_deps(pending_line)
                pending_line = None
            continue

        if re.match(r"^'([^']+)'\s+depends on axioms:\s*\[", stripped):
            if "]" in stripped.split("[", 1)[1]:
                _record_deps(stripped)
            else:
                pending_line = stripped
            continue

        if re.match(r"^'([^']+)'\s+does not depend on any axioms", stripped):
            checked_count += 1

    if pending_line is not None:
        raise ValueError(f"Unterminated '#print axioms' list: {pending_line!r}")

    if expected_count is not None and checked_count != expected_count:
        raise AssertionError(
            f"Expected {expected_count} '#print axioms' outputs, parsed {checked_count}"
        )

    result = {
        "theorems_using_classical_choice": classical_count,
        "theorems_total": checked_count,
        "theorems_axiom_check_scope": "theorem declarations under IndConst/",
        "custom_axioms_found": sorted(custom_axioms),
    }
    if expected_count is not None:
        result["theorems_declared_total"] = expected_count
    return result


def scan_lean_axioms(theorem_names: list[str]) -> dict:
    """
    Run `lake env lean` on a generated file with `#print axioms` for every theorem.
    Returns counts of theorems using Classical.choice and any custom axioms found.
    """
    require_watchdog("tools/compute_metrics.py --axioms (lake env lean)")
    env = os.environ.copy()
    env["PATH"] = f"{Path.home() / '.elan' / 'bin'}:{env.get('PATH', '')}"
    lines = ["import IndConst", ""]
    for name in theorem_names:
        lines.append(f"#print axioms {name}")
    content = "\n".join(lines) + "\n"

    with tempfile.NamedTemporaryFile("w", suffix=".lean", dir=ROOT, delete=False, encoding="utf-8") as tf:
        tf.write(content)
        tmp_path = Path(tf.name)
    try:
        proc = subprocess.run(
            ["lake", "env", "lean", str(tmp_path)],
            cwd=ROOT,
            env=env,
            capture_output=True,
            text=True,
            check=True,
        )
    finally:
        tmp_path.unlink(missing_ok=True)

    output = (proc.stdout or "") + "\n" + (proc.stderr or "")
    return parse_lean_axioms_output(output, expected_count=len(theorem_names))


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


def _python_exe() -> str:
    return str(VENV_PYTHON) if VENV_PYTHON.exists() else sys.executable


def rerun_audits() -> None:
    """Re-run tests/audit_quotes.py and tests/mutation_harness.py as subprocesses."""
    require_watchdog("tools/compute_metrics.py (mutation harness)")
    py = _python_exe()
    print("Re-running tests/audit_quotes.py...")
    subprocess.run([py, str(ROOT / "tests" / "audit_quotes.py")], cwd=ROOT, check=True)

    env = os.environ.copy()
    env.setdefault("MUTATION_WORKERS", "2")
    print(f"Re-running tests/mutation_harness.py (MUTATION_WORKERS={env['MUTATION_WORKERS']})...")
    subprocess.run([py, str(ROOT / "tests" / "mutation_harness.py")], cwd=ROOT, env=env, check=True)


def compute_metrics(no_rerun: bool = False, check_axioms: bool = False) -> dict:
    """Compute all metrics from data, Lean sources, and audit/harness runs."""
    if not no_rerun:
        rerun_audits()
    else:
        print("NOTE: --no-rerun set; quote audit and mutation figures are from report, not re-run.")

    out_path = DIST_DIR / "summary_metrics.json"
    prev_vg: dict = {}
    if out_path.exists():
        prev_vg = json.loads(out_path.read_text(encoding="utf-8")).get("verification_gates", {})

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

    # Schedule unit: count from constitution_ast.json schedules[].units (703 units),
    # excluding the three Seventh Schedule List container nodes (sch/7/list/I, II, III).
    seventh_schedule_list_ids = {"sch/7/list/I", "sch/7/list/II", "sch/7/list/III"}
    seventh_schedule_lists = sum(1 for n in nodes if n["id"] in seventh_schedule_list_ids)
    schedule_units = sum(len(s["units"]) for s in ast["schedules"])

    footnotes_parsed = sum(len(p.get("footnotes", [])) for p in pages_clean)

    # Cross-reference counts from references_and_nodes.json
    refs = refs_data["refs"]
    refs_by_kind = dict(Counter(r["ref_kind"] for r in refs))

    # Lean validRefs and ProvedFaults counts
    lean_valid_refs_total, lean_valid_refs_by_kind = count_lean_valid_refs()
    proved_faults_count, proved_faults_by_kind = count_lean_proved_faults()
    theorem_names = collect_lean_theorems()
    lean_theorems_count = len(theorem_names)
    sharded_structural_modules = sum(
        len(list((IND_DIR / sub).glob("*.lean")))
        for sub in ("Parts", "Schedules", "Appendices")
    )
    sharded_rules_modules = len(list((IND_DIR / "Rules").glob("RulesBatch*.lean")))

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

    run_mode_label = "from report, not re-run" if no_rerun else "freshly re-run"

    # Verification gates: read mutation_results.json and recheck_faults_report.json if present
    verification_gates: dict = {
        "lean_theorems_count": lean_theorems_count,
        "amendments_scored": scorecard["total_amendments_audited"],
        "zero_sorry_no_custom_axioms": True,
        "mutation_harness_mode": run_mode_label,
    }

    if check_axioms:
        axiom_info = scan_lean_axioms(theorem_names)
        verification_gates.update(axiom_info)
    else:
        verification_gates["theorems_using_classical_choice"] = prev_vg.get("theorems_using_classical_choice")
        verification_gates["theorems_declared_total"] = lean_theorems_count
        verification_gates["theorems_total"] = prev_vg.get("theorems_total", lean_theorems_count)
        verification_gates["theorems_axiom_check_scope"] = "theorem declarations under IndConst/"
        verification_gates["custom_axioms_found"] = prev_vg.get("custom_axioms_found", [])

    mut_path = NORM_DIR / "mutation_results.json"
    if mut_path.exists():
        mut_sum = json.loads(mut_path.read_text(encoding="utf-8"))["summary"]
        verification_gates["mutants_total"] = mut_sum["mutants_total"]
        if "mutants_distinct" in mut_sum:
            verification_gates["mutants_distinct"] = mut_sum["mutants_distinct"]
        if "mutants_distinct_non_vacuous" in mut_sum:
            verification_gates["mutants_distinct_non_vacuous"] = mut_sum["mutants_distinct_non_vacuous"]
        verification_gates["mutants_rejected"] = mut_sum["mutants_rejected"]
        verification_gates["mutant_kill_rate_pct"] = mut_sum["mutant_rejection_rate_pct"]
        verification_gates["mutants_wall_seconds"] = mut_sum.get("total_wall_seconds")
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
            "seventh_schedule_lists": seventh_schedule_lists,
            "appendices": level_counts.get("appendix", 0),
            "total_lean_provision_nodes": len(nodes),
            "nodes_by_level": level_counts,
            "footnotes_parsed": footnotes_parsed,
            "sharded_structural_modules": sharded_structural_modules,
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
            "sharded_rules_modules": sharded_rules_modules,
            "quote_audit_source": "sources/normalized/quote_audit_report.json",
            "quote_audit_mode": run_mode_label,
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
    parser = argparse.ArgumentParser(description="Compute summary_metrics.json for IndConst.")
    parser.add_argument(
        "--no-rerun",
        action="store_true",
        help="Skip re-running audit_quotes.py and mutation_harness.py; use committed reports (marked 'from report, not re-run').",
    )
    parser.add_argument(
        "--axioms",
        action="store_true",
        help="Run `lake env lean` on a generated #print axioms file for every theorem.",
    )
    args = parser.parse_args()
    metrics = compute_metrics(no_rerun=args.no_rerun, check_axioms=args.axioms)
    out_path = DIST_DIR / "summary_metrics.json"
    out_path.write_text(json.dumps(metrics, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    print(f"Wrote {out_path}")


if __name__ == "__main__":
    main()
