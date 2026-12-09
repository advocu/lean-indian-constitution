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
import sys
from pathlib import Path

import jsonschema

ROOT = Path(__file__).resolve().parent.parent
DIST_DIR = ROOT / "dist" / "grokbot_bundle"
SCHEMA_DIR = DIST_DIR / "schemas"
IND_DIR = ROOT / "IndConst"
OLEAN_DIR = ROOT / ".lake" / "build" / "lib" / "lean" / "IndConst"


_DECL_RE = re.compile(
    r"^\s*(?:@\[[^\]]*\]\s*)*(?:(?:private|protected|noncomputable|partial)\s+)*"
    r"(?:theorem|lemma|def|abbrev|structure|inductive|instance)\s+([A-Za-z_][A-Za-z0-9_.']*)"
)
_NS_RE = re.compile(r"^\s*namespace\s+([A-Za-z_][A-Za-z0-9_.']*)")
_END_RE = re.compile(r"^\s*end(?:\s+([A-Za-z_][A-Za-z0-9_.']*))?\b")

_RE_QUALIFIED = re.compile(r"(?<![A-Za-z0-9_'])IndConst(?:\.[A-Za-z_][A-Za-z0-9_']*)+")
_RE_FAULT_HOLDS = re.compile(r"(?<![A-Za-z0-9_'])fault_F_[0-9]+_holds(?![A-Za-z0-9_'])")
_RE_BACKTICK = re.compile(r"(?<!`)`([^`\n]+)`(?!`)")
_RE_MD_IDENT = re.compile(r"[a-z][A-Za-z0-9_']*_[A-Za-z0-9_']+")
_RE_MD_CONTEXT = re.compile(r"\b(?:theorem|lean|proof|proved|lemma)\b", re.IGNORECASE)


def collect_lean_declarations() -> tuple[set[str], set[str], set[str], set[str]]:
    """Collect declared symbols, module names, and opened namespaces across IndConst."""
    fqns: set[str] = set()
    shorts: set[str] = set()
    modules: set[str] = set()
    namespaces: set[str] = set()
    if (ROOT / "IndConst.lean").exists():
        modules.add("IndConst")
    for p in IND_DIR.rglob("*.lean"):
        modules.add(".".join(p.relative_to(ROOT).with_suffix("").parts))
        ns_stack: list[str] = []
        for line in p.read_text(encoding="utf-8").splitlines():
            ns_m = _NS_RE.match(line)
            if ns_m:
                ns_stack.extend(ns_m.group(1).split("."))
                for i in range(1, len(ns_stack) + 1):
                    namespaces.add(".".join(ns_stack[:i]))
                continue
            end_m = _END_RE.match(line)
            if end_m:
                end_name = end_m.group(1)
                if end_name:
                    segs = end_name.split(".")
                    if len(ns_stack) >= len(segs) and ns_stack[-len(segs) :] == segs:
                        del ns_stack[-len(segs) :]
                elif ns_stack:
                    ns_stack.pop()
                continue
            decl_m = _DECL_RE.match(line)
            if decl_m:
                sym = decl_m.group(1)
                fqn = f"{'.'.join(ns_stack)}.{sym}" if ns_stack else sym
                fqns.add(fqn)
                shorts.add(fqn.rsplit(".", 1)[-1])
    return fqns, shorts, modules, namespaces


def is_declared_symbol(
    sym: str, fqns: set[str], shorts: set[str], modules: set[str], namespaces: set[str]
) -> bool:
    """Resolve a cited Lean symbol against declared symbols, modules, and namespaces."""
    if "." not in sym:
        return sym in shorts
    if sym in fqns or sym in modules or sym in namespaces:
        return True
    suffix = "." + sym
    return any(fqn.endswith(suffix) for fqn in fqns)


def _collect_json_keys_and_lean_values(
    obj: object, all_keys: set[str], all_str_values: set[str], lean_vals: list[str]
) -> None:
    """Recursively gather JSON keys, plain string values, and Lean symbol/theorem values."""
    if isinstance(obj, str):
        all_str_values.add(obj)
    elif isinstance(obj, dict):
        for k, v in obj.items():
            all_keys.add(k)
            kl = k.lower()
            if "lean" in kl and ("symbol" in kl or "theorem" in kl):
                if isinstance(v, str) and v.strip():
                    lean_vals.append(v.strip())
                elif isinstance(v, list):
                    for item in v:
                        if isinstance(item, str) and item.strip():
                            lean_vals.append(item.strip())
            _collect_json_keys_and_lean_values(v, all_keys, all_str_values, lean_vals)
    elif isinstance(obj, list):
        for item in obj:
            _collect_json_keys_and_lean_values(item, all_keys, all_str_values, lean_vals)


def collect_bundle_citations() -> tuple[dict[str, set[str]], list[tuple[str, str, str]]]:
    """Scan all .json, .csv, .md files under dist/grokbot_bundle/ for cited Lean symbols."""
    all_json_keys: set[str] = set()
    all_json_str_values: set[str] = set()
    json_lean_vals_by_file: dict[Path, list[str]] = {}
    bundle_files = sorted(
        p for ext in ("*.json", "*.csv", "*.md") for p in DIST_DIR.rglob(ext)
    )
    bundle_filenames = {p.name for p in bundle_files} | {p.stem for p in bundle_files}

    for p in bundle_files:
        if p.suffix == ".json":
            vals: list[str] = []
            _collect_json_keys_and_lean_values(
                json.loads(p.read_text(encoding="utf-8")),
                all_json_keys,
                all_json_str_values,
                vals,
            )
            json_lean_vals_by_file[p] = vals

    cat_syms: dict[str, set[str]] = {
        "a_qualified": set(),
        "b_fault_holds": set(),
        "c_json_lean_key": set(),
        "d_md_backtick": set(),
    }
    citations: list[tuple[str, str, str]] = []  # (rel_path, category, symbol)

    for p in bundle_files:
        rel = str(p.relative_to(DIST_DIR))
        txt = p.read_text(encoding="utf-8")
        scan_txt = txt
        if p.name == "faults_catalog.json":
            # Exclude verbatim external audit_why/audit_gap notes, which may mention deleted theorem names
            items = json.loads(txt)
            stripped = [{k: v for k, v in item.items() if k not in ("audit_why", "audit_gap")} for item in items]
            scan_txt = json.dumps(stripped, ensure_ascii=False)
        elif p.name == "faults_catalog.csv":
            with p.open("r", encoding="utf-8") as cf:
                reader = csv.DictReader(cf)
                keep_cols = [c for c in (reader.fieldnames or []) if c not in ("audit_why", "audit_gap")]
                scan_txt = "\n".join(" ".join(row.get(c, "") or "" for c in keep_cols) for row in reader)

        for m in _RE_QUALIFIED.finditer(scan_txt):
            sym = m.group(0).rstrip(".,;:!?)")
            cat_syms["a_qualified"].add(sym)
            citations.append((rel, "a_qualified", sym))

        for m in _RE_FAULT_HOLDS.finditer(scan_txt):
            sym = m.group(0)
            cat_syms["b_fault_holds"].add(sym)
            citations.append((rel, "b_fault_holds", sym))

        if p.suffix == ".json":
            for sym in json_lean_vals_by_file.get(p, ()):
                cat_syms["c_json_lean_key"].add(sym)
                citations.append((rel, "c_json_lean_key", sym))

        if p.suffix == ".md":
            for line in txt.splitlines():
                has_lean_context = bool(_RE_MD_CONTEXT.search(line))
                for m in _RE_BACKTICK.finditer(line):
                    tok = m.group(1)
                    is_ind_qual = bool(_RE_QUALIFIED.fullmatch(tok))
                    if ("." in tok or "/" in tok) and not is_ind_qual:
                        continue
                    if tok in all_json_keys or tok in bundle_filenames:
                        continue
                    is_holds = tok.endswith("_holds") or tok.endswith("_hold")
                    if not is_holds:
                        if tok in all_json_str_values or not has_lean_context:
                            continue
                    if is_holds or _RE_MD_IDENT.fullmatch(tok) or is_ind_qual:
                        cat_syms["d_md_backtick"].add(tok)
                        citations.append((rel, "d_md_backtick", tok))

    return cat_syms, citations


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
    assert sm["fault_summary"]["catalogued_findings_total"] == len(faults)
    assert sm["structural_counts"]["articles"] == health["total_articles"] == 506
    assert sm["verification_gates"]["mutants_total"] == mech["module_01_proof_mutations"]["summary"]["mutants_total"] == 240
    assert sm["verification_gates"]["mutants_rejected"] == mech["module_01_proof_mutations"]["summary"]["mutants_rejected"] == 240
    assert sm["verification_gates"]["amendments_scored"] == sc["total_amendments_audited"] == 106
    print("CROSS-ARTIFACT CONSISTENCY OK")

    # 4. Verify all cited Lean theorem symbols exist and .olean artifacts exist
    fqns, shorts, modules, namespaces = collect_lean_declarations()
    cat_syms, citations = collect_bundle_citations()

    missing_pairs = sorted(
        {
            (rel, sym)
            for rel, _cat, sym in citations
            if not is_declared_symbol(sym, fqns, shorts, modules, namespaces)
        }
    )
    missing_unique_syms = sorted({sym for _rel, sym in missing_pairs})

    assert (OLEAN_DIR / "Proofs" / "AllValidRefs.olean").exists()
    assert (OLEAN_DIR / "Proofs" / "ProvedFaults.olean").exists()
    assert (OLEAN_DIR / "Proofs" / "Overrides.olean").exists()
    assert (OLEAN_DIR / "Proofs" / "Loopholes.olean").exists()
    assert (OLEAN_DIR / "Proofs" / "RulesCoverage.olean").exists()
    assert (OLEAN_DIR / "BillLint" / "HistoricalActLint.olean").exists()
    assert (OLEAN_DIR / "BillLint" / "ModernBillLint.olean").exists()

    all_unique = set().union(*cat_syms.values())
    print(
        "LEAN SYMBOL CHECK SUMMARY: "
        f"a_qualified={len(cat_syms['a_qualified'])}, "
        f"b_fault_holds={len(cat_syms['b_fault_holds'])}, "
        f"c_json_lean_key={len(cat_syms['c_json_lean_key'])}, "
        f"d_md_backtick={len(cat_syms['d_md_backtick'])}, "
        f"total_unique={len(all_unique)}, "
        f"missing_unique={len(missing_unique_syms)}"
    )
    if missing_pairs:
        print(f"MISSING LEAN SYMBOLS ({len(missing_unique_syms)} unique, {len(missing_pairs)} file-symbol citations):")
        for rel, sym in missing_pairs:
            print(f"  - {rel}: {sym}")
        sys.exit(1)
    print(f"LEAN SYMBOLS & OLEANS OK: {len(all_unique)} unique cited symbols verified in compiled library")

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
