#!/usr/bin/env python3
"""
Emit all 1,759 TypedRules into sharded Lean 4 modules under IndConst/Rules/
with kernel-checked coverage & non-empty quote theorems in IndConst/Proofs/RulesCoverage.lean.
"""

from __future__ import annotations

import json
import math
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
NORM_DIR = ROOT / "sources" / "normalized"
IND_DIR = ROOT / "IndConst"
RULES_DIR = IND_DIR / "Rules"
RULES_DIR.mkdir(parents=True, exist_ok=True)


def lean_str(s: str) -> str:
    s = s.replace("\\", "\\\\").replace('"', '\\"').replace("\n", " ").replace("\r", "")
    return f'"{s}"'


def lean_opt_str(v: str | None) -> str:
    return f"some {lean_str(v)}" if v is not None else "none"


def render_rule(r: dict) -> str:
    nps = ", ".join(
        f"{{ paramKind := {lean_str(p['param_kind'])}, value := {p['value']}, unit := {lean_str(p['unit'])} }}"
        for p in r["numeric_parameters"]
    )
    oes = ", ".join(
        f"{{ kind := .{e['kind']}, target := {lean_str(e['target'])} }}"
        for e in r["override_edges"]
    )
    def_scope = f"some .{r['definition_scope']}" if r.get("definition_scope") else "none"
    return (
        f"  {{ ruleId := {lean_str(r['rule_id'])}, sourceProvision := {lean_str(r['source_provision'])}, "
        f"actor := .{r['actor']}, modality := .{r['modality']}, "
        f"actionSummary := {lean_str(r['action_summary'])}, condition := {lean_opt_str(r.get('condition'))}, "
        f"temporalBound := {lean_opt_str(r.get('temporal_bound'))}, numericParams := [{nps}], "
        f"overrideEdges := [{oes}], definitionTerm := {lean_opt_str(r.get('definition_term'))}, "
        f"definitionScope := {def_scope}, verbatimQuote := {lean_str(r['verbatim_quote'])} }}"
    )


def main() -> None:
    data = json.loads((NORM_DIR / "typed_rules.json").read_text())
    rules: list[dict] = data["rules"]
    batch_size = 50
    n_batches = math.ceil(len(rules) / batch_size)
    batch_mods: list[str] = []

    # Remove stale RulesBatch*.lean files first
    for old in RULES_DIR.glob("RulesBatch*.lean"):
        old.unlink()

    for b in range(n_batches):
        chunk = rules[b * batch_size : (b + 1) * batch_size]
        mod_name = f"RulesBatch{b + 1:02d}"
        ns = f"IndConst.Rules.{mod_name}"
        batch_mods.append(mod_name)
        lines = [
            "/-",
            f"  IndConst/Rules/{mod_name}.lean",
            f"  TypedRule definitions batch {b + 1}/{n_batches} ({len(chunk)} rules).",
            "  NOTE: `actor`, `modality`, and `overrideEdges` are heuristic labels from",
            "  pipeline/extract_typed_rules.py, not checked against the text, and must not",
            "  be relied on by any theorem without a hand check.",
            "-/",
            "import IndConst.Core.IndexData",
            "import IndConst.Core.Rules",
            "",
            f"namespace {ns}",
            "set_option maxRecDepth 2048",
            "",
            "def rules : List TypedRule := [",
            ",\n".join(render_rule(r) for r in chunk),
            "]",
            "",
            "def rulesValid (idx : IndexTree) (rs : List TypedRule) : Bool :=",
            "  rs.all (fun r => idx.contains r.sourceProvision && r.verbatimQuote != \"\")",
            "",
            "/-- each rule's sourceProvision exists in the index and its verbatimQuote is non-empty; nothing about quote fidelity, actor or modality -/",
            "theorem rules_valid_hold : rulesValid constitutionIndex rules = true := by decide +kernel",
            "",
            f"end {ns}",
            "",
        ]
        (RULES_DIR / f"{mod_name}.lean").write_text("\n".join(lines))

    # Master RulesCoverage.lean
    rc_lines = [
        "/-",
        "  IndConst/Proofs/RulesCoverage.lean",
        f"  Master kernel-checked theorem verifying all {len(rules)} TypedRules",
        "  resolve to canonical nodes in constitutionIndex and carry non-empty verbatim quotes.",
        "-/",
    ] + [f"import IndConst.Rules.{m}" for m in batch_mods] + [
        "",
        "namespace IndConst.Proofs",
        "",
        f"def totalTypedRuleCount : Nat :=",
        "  " + " + ".join(f"IndConst.Rules.{m}.rules.length" for m in batch_mods),
        "",
        f"theorem totalTypedRuleCount_eq : totalTypedRuleCount = {len(rules)} := by rfl",
        "",
        "def allRulesValidHold : Bool :=",
        "  " + " &&\n  ".join(f"IndConst.Rules.{m}.rulesValid constitutionIndex IndConst.Rules.{m}.rules" for m in batch_mods),
        "",
        "/-- each rule's sourceProvision exists in the index and its verbatimQuote is non-empty; nothing about quote fidelity, actor or modality -/",
        "theorem allRulesValid_hold : allRulesValidHold = true := by",
        "  simp only [allRulesValidHold, Bool.and_eq_true]",
    ]
    thms = [f"IndConst.Rules.{m}.rules_valid_hold" for m in batch_mods]
    and_p = thms[0]
    for th in thms[1:]:
        and_p = f"⟨{and_p}, {th}⟩"
    rc_lines.append(f"  exact {and_p}")
    rc_lines.append("")
    rc_lines.append("end IndConst.Proofs\n")
    (IND_DIR / "Proofs" / "RulesCoverage.lean").write_text("\n".join(rc_lines))

    # Update IndConst.lean cleanly removing any stale RulesBatch imports
    ind_path = ROOT / "IndConst.lean"
    lines = ind_path.read_text().splitlines()
    is_rule_imp = lambda l: l.startswith("import IndConst.Rules.") or l == "import IndConst.Proofs.RulesCoverage"
    insert_at = next((i for i, l in enumerate(lines) if is_rule_imp(l)), len(lines))
    before = [l for l in lines[:insert_at] if not is_rule_imp(l)]
    after = [l for l in lines[insert_at:] if not is_rule_imp(l)]
    needed = [f"import IndConst.Rules.{m}" for m in batch_mods] + ["import IndConst.Proofs.RulesCoverage"]
    ind_path.write_text("\n".join(before + needed + after) + "\n")
    print(f"Generated {n_batches} rule batches ({len(rules)} TypedRules) and RulesCoverage.lean.")


if __name__ == "__main__":
    main()
