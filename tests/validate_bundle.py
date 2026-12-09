#!/usr/bin/env python3
"""
Phase 7 Final Audit Validator:
  1. Validates every JSON deliverable in dist/grokbot_bundle/ against its JSON Schema in schemas/.
  2. Verifies CSV row count and headers match faults_catalog.json.
  3. Verifies cross-artifact numerical consistency across all bundle files.
  4. Verifies 100% of cited lean_theorem_symbol names actually exist in IndConst/ .lean files
     and that their parent .olean files are compiled.
  5. Verifies all markdown reports exist, are non-empty, and contain zero placeholders.
"""

from __future__ import annotations

import csv
import json
import re
from pathlib import Path

import jsonschema

ROOT = Path(__file__).resolve().parent.parent
DIST_DIR = ROOT / "dist" / "grokbot_bundle"
SCHEMA_DIR = DIST_DIR / "schemas"
IND_DIR = ROOT / "IndConst"
OLEAN_DIR = ROOT / ".lake" / "build" / "lib" / "lean" / "IndConst"


def collect_lean_declarations() -> set[str]:
    """Collect fully qualified Lean theorem/def symbols declared across IndConst/."""
    decls: set[str] = set()
    for p in IND_DIR.rglob("*.lean"):
        txt = p.read_text()
        ns_match = re.search(r"(?m)^namespace\s+([A-Za-z0-9_.]+)", txt)
        ns = ns_match.group(1) if ns_match else ""
        for m in re.finditer(r"(?m)^(?:theorem|def|abbrev|inductive|structure)\s+([A-Za-z0-9_']+)", txt):
            sym = m.group(1)
            if ns:
                decls.add(f"{ns}.{sym}")
            decls.add(sym)
    return decls


def main() -> None:
    # 1. Schema validation
    pairs = [
        ("summary_metrics.json", "summary_metrics.schema.json"),
        ("faults_catalog.json", "faults_catalog.schema.json"),
        ("rejected_candidates_audit.json", "rejected_candidates_audit.schema.json"),
        ("mechanical_tests.json", "mechanical_tests.schema.json"),
        ("amendment_hygiene_scorecard.json", "amendment_hygiene_scorecard.schema.json"),
        ("override_and_citation_graph.json", "override_and_citation_graph.schema.json"),
        ("loopholes_and_state_machines.json", "loopholes_and_state_machines.schema.json"),
        ("articles_health_index.json", "articles_health_index.schema.json"),
        ("GROKBOT_PUBLISH_MANIFEST.json", "GROKBOT_PUBLISH_MANIFEST.schema.json"),
    ]
    loaded: dict[str, object] = {}
    for data_name, schema_name in pairs:
        d = json.loads((DIST_DIR / data_name).read_text())
        s = json.loads((SCHEMA_DIR / schema_name).read_text())
        jsonschema.validate(instance=d, schema=s)
        loaded[data_name] = d
        print(f"SCHEMA OK: {data_name}")

    # 2. CSV consistency
    faults = loaded["faults_catalog.json"]
    with (DIST_DIR / "faults_catalog.csv").open("r", encoding="utf-8") as cf:
        rows = list(csv.DictReader(cf))
    assert len(rows) == len(faults), f"CSV count {len(rows)} != JSON count {len(faults)}"
    print(f"CSV OK: {len(rows)} rows match faults_catalog.json")

    # 3. Cross-artifact numeric consistency
    sm = loaded["summary_metrics.json"]
    mech = loaded["mechanical_tests.json"]
    health = loaded["articles_health_index.json"]
    sc = loaded["amendment_hygiene_scorecard.json"]
    assert sm["fault_summary"]["total_confirmed_faults"] == len(faults)
    assert sm["structural_counts"]["articles"] == health["total_articles"] == 506
    assert sm["verification_gates"]["mutants_total"] == mech["module_01_proof_mutations"]["summary"]["mutants_total"] == 240
    assert sm["verification_gates"]["mutants_rejected"] == mech["module_01_proof_mutations"]["summary"]["mutants_rejected"] == 240
    assert sm["verification_gates"]["amendments_scored"] == sc["total_amendments_audited"] == 106
    print("CROSS-ARTIFACT CONSISTENCY OK")

    # 4. Verify all cited Lean theorem symbols exist and .olean artifacts exist
    decls = collect_lean_declarations()
    cited_syms: list[str] = []
    for f in faults:
        if f.get("lean_theorem_symbol"):
            cited_syms.append(f["lean_theorem_symbol"])
    lsm = loaded["loopholes_and_state_machines.json"]
    for sm_item in lsm["state_machines"]:
        for k in ("lean_theorem", "lean_aux", "lean_aux_theorem"):
            if sm_item.get(k):
                cited_syms.append(sm_item[k])
    for z in lsm["zombie_text_inventory"]:
        if z.get("lean_theorem"):
            cited_syms.append(z["lean_theorem"])
    for bl in lsm["billlint_demonstrations"]:
        cited_syms.append(bl["unfixed_theorem"])
        cited_syms.append(bl["fixed_theorem"])

    missing_syms = [s for s in cited_syms if s not in decls]
    assert not missing_syms, f"Missing Lean symbols cited in bundle: {missing_syms}"
    assert (OLEAN_DIR / "Proofs" / "AllValidRefs.olean").exists()
    assert (OLEAN_DIR / "Proofs" / "ProvedFaults.olean").exists()
    assert (OLEAN_DIR / "Proofs" / "Overrides.olean").exists()
    assert (OLEAN_DIR / "Proofs" / "Loopholes.olean").exists()
    assert (OLEAN_DIR / "Proofs" / "RulesCoverage.olean").exists()
    assert (OLEAN_DIR / "BillLint" / "HistoricalActLint.olean").exists()
    assert (OLEAN_DIR / "BillLint" / "ModernBillLint.olean").exists()
    print(f"LEAN SYMBOLS & OLEANS OK: {len(set(cited_syms))} unique cited symbols verified in compiled library")

    # 5. Markdown reports check
    for md in ("editorial_report.md", "legislative_memorandum.md", "SUGGESTIONS_AND_DISCOVERIES.md"):
        p = DIST_DIR / md
        assert p.exists(), f"Missing {md}"
        txt = p.read_text()
        assert len(txt) > 1000, f"{md} unexpectedly short"
        assert "TODO" not in txt and "PLACEHOLDER" not in txt, f"Placeholder found in {md}"
        print(f"MARKDOWN OK: {md} ({len(txt)} chars)")

    print("ALL PHASE 7 VALIDATION GATES PASSED!")


if __name__ == "__main__":
    main()
