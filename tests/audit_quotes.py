#!/usr/bin/env python3
"""
Mechanical Test Module 4: Quote Fidelity Audit.
Verifies every `verbatim_quote` in sources/normalized/typed_rules.json AND every `verbatimQuote`
in IndConst/Rules/RulesBatch*.lean word-for-word against the official Legislative Department 2026 text.
"""

from __future__ import annotations

import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
NORM_DIR = ROOT / "sources" / "normalized"
RULES_DIR = ROOT / "IndConst" / "Rules"


def norm_ws(s: str) -> str:
    return re.sub(r"\s+", " ", s).strip()


def main() -> None:
    ast = json.loads((NORM_DIR / "constitution_ast.json").read_text())
    rules_data = json.loads((NORM_DIR / "typed_rules.json").read_text())
    rules = rules_data["rules"]

    # Build lookup map from ProvisionId -> authoritative operative text from official PDF AST
    prov_text_map: dict[str, str] = {"preamble": norm_ws(ast["preamble"]["operative_text"])}
    for a in ast["articles"]:
        prov_text_map[a["id"]] = norm_ws(a["operative_text"])
        for cl in a["subdivisions"]["clauses"]:
            prov_text_map[cl["id"]] = norm_ws(cl["text"])
            for scl in cl["sub_clauses"]:
                prov_text_map[scl["id"]] = norm_ws(scl["text"])
    for s in ast["schedules"]:
        prov_text_map[s["id"]] = norm_ws(s["operative_text"])
        for u in s["units"]:
            prov_text_map[u["id"]] = norm_ws(u["text"])
    for ap in ast["appendices"]:
        prov_text_map[ap["id"]] = norm_ws(ap["operative_text"])

    exact_matches = 0
    mismatches: list[dict] = []
    placeholders = 0

    for r in rules:
        q = norm_ws(r["verbatim_quote"])
        if not q or "TODO" in q or "PLACEHOLDER" in q or "..." == q:
            placeholders += 1
        src = prov_text_map.get(r["source_provision"], "")
        if q and q in src:
            exact_matches += 1
        else:
            mismatches.append({
                "rule_id": r["rule_id"],
                "source_provision": r["source_provision"],
                "quote": q[:120],
                "source_preview": src[:120],
            })

    # Verify Lean rule files contain exact matching verbatimQuote counts
    lean_quotes_checked = 0
    lean_mismatches = 0
    rule_quote_by_id = {r["rule_id"]: r["verbatim_quote"] for r in rules}
    for p in sorted(RULES_DIR.glob("RulesBatch*.lean")):
        txt = p.read_text()
        for m in re.finditer(r'ruleId := "(R-\d+)".*?verbatimQuote := "((?:[^"\\]|\\.)*)"', txt):
            lean_quotes_checked += 1
            rid = m.group(1)
            lq = m.group(2).replace('\\"', '"').replace("\\\\", "\\")
            if rule_quote_by_id.get(rid) != lq:
                lean_mismatches += 1

    pct = round(100.0 * exact_matches / len(rules), 4) if rules else 0.0
    report = {
        "total_rules": len(rules),
        "exact_verbatim_matches": exact_matches,
        "verbatim_match_pct": pct,
        "placeholders": placeholders,
        "mismatches_count": len(mismatches),
        "mismatches": mismatches[:20],
        "lean_quotes_checked": lean_quotes_checked,
        "lean_mismatches": lean_mismatches,
        "gate_passed": pct >= 99.8 and placeholders == 0 and lean_mismatches == 0 and lean_quotes_checked == len(rules),
    }
    (NORM_DIR / "quote_audit_report.json").write_text(json.dumps(report, indent=2, ensure_ascii=False))
    print("Quote Fidelity Audit:", json.dumps({k: v for k, v in report.items() if k != "mismatches"}, indent=2))
    assert report["gate_passed"], "Quote Fidelity Gate FAILED!"


if __name__ == "__main__":
    main()
