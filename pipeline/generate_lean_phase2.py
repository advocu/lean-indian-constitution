#!/usr/bin/env python3
"""
Generate sharded Lean 4 structural + cross-reference modules (Phase 2):
  - IndConst/Core/IndexData.lean (pre-balanced IndexTree over all canonical ProvisionNodes)
  - IndConst/Parts/Preamble.lean & Part01..Part22 (+ 04A, 07, 09A, 09B, 14A)
  - IndConst/Schedules/Sch01..Sch12
  - IndConst/Appendices/Appendices.lean
  - IndConst/Proofs/AllValidRefs.lean
  - IndConst/Proofs/ProvedFaults.lean
  - IndConst.lean
"""

from __future__ import annotations

import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
NORM_DIR = ROOT / "sources" / "normalized"
IND_DIR = ROOT / "IndConst"

PART_MODULE_NAMES = {
    "part/I": "Part01", "part/II": "Part02", "part/III": "Part03", "part/IV": "Part04",
    "part/IVA": "Part04A", "part/V": "Part05", "part/VI": "Part06", "part/VII": "Part07",
    "part/VIII": "Part08", "part/IX": "Part09", "part/IXA": "Part09A", "part/IXB": "Part09B",
    "part/X": "Part10", "part/XI": "Part11", "part/XII": "Part12", "part/XIII": "Part13",
    "part/XIV": "Part14", "part/XIVA": "Part14A", "part/XV": "Part15", "part/XVI": "Part16",
    "part/XVII": "Part17", "part/XVIII": "Part18", "part/XIX": "Part19", "part/XX": "Part20",
    "part/XXI": "Part21", "part/XXII": "Part22",
}


def lean_str(s: str) -> str:
    s = s.replace("\\", "\\\\").replace('"', '\\"').replace("\n", " ").replace("\r", "")
    return f'"{s}"'


def lean_opt_str(v: str | None) -> str:
    return f"some {lean_str(v)}" if v is not None else "none"


def lean_opt_level(v: str | None) -> str:
    return f"some .{v}" if v is not None else "none"


def lean_provenance(p: dict | None) -> str:
    if not p:
        return '{ originKind := .unknown, amendmentNumber := none, year := 0, amendingSection := "", actionType := .original, effectiveDate := "", rawFootnote := "" }'
    ok = p.get("origin_kind")
    if not ok:
        raw_low = (p.get("raw_footnote_text") or "").lower()
        if p.get("amendment_number"):
            ok = "amendmentAct"
        elif p.get("action_type") == "presidential_order":
            ok = "presidentialOrder"
        elif p.get("action_type") == "judicially_invalidated":
            ok = "judicialInvalidation"
        elif (
            "reorganisation" in raw_low
            or "alteration of" in raw_low
            or "merger of" in raw_low
            or re.search(r"\bact,\s*\d{4}\s*\(\d+\s+of\s+\d{4}\)", raw_low)
        ):
            ok = "statutoryReorganisation"
        else:
            ok = "unknown"
    am = f"some {p['amendment_number']}" if p.get("amendment_number") else "none"
    yr = (
        p["amendment_year"]
        if p.get("amendment_year") is not None
        else (p["year"] if p.get("year") is not None else 0)
    )
    sec = lean_str(p.get("amending_section") or "")
    act_map = {
        "original": "original",
        "inserted": "inserted",
        "substituted": "substituted",
        "omitted": "omitted",
        "repealed": "repealed",
        "renumbered": "renumbered",
        "presidential_order": "presidentialOrder",
        "judicially_invalidated": "judiciallyInvalidated",
    }
    act = act_map.get(p.get("action_type", "original"), "original")
    eff = lean_str(p.get("effective_date") or "")
    raw = lean_str((p.get("raw_footnote_text") or "")[:180])
    return (
        f"{{ originKind := .{ok}, amendmentNumber := {am}, year := {yr}, "
        f"amendingSection := {sec}, actionType := .{act}, effectiveDate := {eff}, rawFootnote := {raw} }}"
    )


def render_tree(sorted_nodes: list[dict], indent: int = 2) -> str:
    if not sorted_nodes:
        return ".leaf"
    mid = len(sorted_nodes) // 2
    n = sorted_nodes[mid]
    left = render_tree(sorted_nodes[:mid], indent + 2)
    right = render_tree(sorted_nodes[mid + 1:], indent + 2)
    pad = " " * indent
    if left == ".leaf" and right == ".leaf":
        return f".node {lean_str(n['id'])} .{n['status']} .{n['level']} .leaf .leaf"
    return (
        f".node {lean_str(n['id'])} .{n['status']} .{n['level']}\n"
        f"{pad}({left})\n"
        f"{pad}({right})"
    )


def render_node(n: dict) -> str:
    return (
        f"  {{ id := {lean_str(n['id'])}, level := .{n['level']}, "
        f"parentId := {lean_opt_str(n['parent_id'])}, designation := {lean_str(n['designation'])}, "
        f"title := {lean_str(n['title'][:120])}, status := .{n['status']}, "
        f"partId := {lean_opt_str(n.get('part_id'))}, provenance := {lean_provenance(n.get('provenance'))} }}"
    )


def render_ref(r: dict) -> str:
    return (
        f"  {{ refId := {lean_str(r['ref_id'])}, sourceProvision := {lean_str(r['source_provision'])}, "
        f"targetProvision := {lean_str(r['target_provision'])}, rawText := {lean_str(r['raw_text'])}, "
        f"refKind := .{r['ref_kind']}, citedLevel := {lean_opt_level(r.get('cited_level'))} }}"
    )


def render_fault(f: dict) -> str:
    ev = f["evidence"]
    k = ev["kind"]
    if k == "danglingTarget":
        ev_s = f".danglingTarget {lean_str(ev['source'])} {lean_str(ev['target'])} {lean_str(ev['quote'])}"
    elif k == "inactiveTarget":
        ev_s = f".inactiveTarget {lean_str(ev['source'])} {lean_str(ev['target'])} .{ev['actual_status']} {lean_str(ev['quote'])}"
    elif k == "missingSubdiv":
        ev_s = f".missingSubdiv {lean_str(ev['source'])} {lean_str(ev['parent_target'])} {lean_str(ev['missing_child'])} {lean_str(ev['quote'])}"
    elif k == "levelMismatch":
        ev_s = f".levelMismatch {lean_str(ev['source'])} {lean_str(ev['target'])} .{ev['cited_level']} .{ev['actual_level']} {lean_str(ev['quote'])}"
    elif k == "gapDesig":
        ev_s = f".gapDesig {lean_str(ev['parent_id'])} {lean_str(ev['prev_desig'])} {lean_str(ev['next_desig'])} {lean_str(ev['missing_id'])}"
    elif k == "brokenEnablingAuthority":
        ev_s = f".brokenEnablingAuthority {lean_str(ev['schedule_id'])} {lean_str(ev['cited_article'])} {lean_str(ev['reason'])}"
    else:
        ev_s = f".structuralSyntax {lean_str(f['primary_culprit'])} {lean_str(k)} {lean_str('')}"
    aff = "[" + ", ".join(lean_str(x) for x in f["affected"]) + "]"
    return (
        f"  {{ faultId := {lean_str(f['fault_id'])}, faultClass := .{f['fault_class']}, "
        f"faultKind := .{f['fault_kind']}, severity := .{f['severity']}, "
        f"primaryCulprit := {lean_str(f['primary_culprit'])}, affected := {aff}, evidence := {ev_s} }}"
    )


def write_shard(path: Path, ns: str, mod_doc: str, nodes: list[dict], valid_refs: list[dict], extra_refs: list[dict]) -> None:
    all_refs = valid_refs + extra_refs
    failing_ids = [r["ref_id"] for r in extra_refs]
    failing_ids_str = "[" + ", ".join(lean_str(rid) for rid in failing_ids) + "]"
    internal_count = sum(1 for r in all_refs if r["ref_kind"] == "internal")
    lines = [
        f"/-",
        f"  {mod_doc}",
        f"  Auto-generated from official Legislative Department 2026 Constitution AST.",
        f"-/",
        f"import IndConst.Core.IndexData",
        f"import IndConst.Core.Reference",
        f"",
        f"namespace {ns}",
        f"",
        f"def nodes : List ProvisionNode := [",
        ",\n".join(render_node(n) for n in nodes),
        f"]",
        f"",
        f"def validRefs : List CrossRef := [",
        ",\n".join(render_ref(r) for r in valid_refs),
        f"]",
        f"",
        f"def nonInternalOrFlaggedRefs : List CrossRef := [",
        ",\n".join(render_ref(r) for r in extra_refs),
        f"]",
        f"",
        f"/-- the index agrees with the refs the pipeline classified valid -/",
        f"theorem validRefs_hold : allValidRefs constitutionIndex validRefs = true := by decide",
        f"",
        f"def allRefs : List CrossRef := validRefs ++ nonInternalOrFlaggedRefs",
        f"",
        f"def failingRefIds : List String := {failing_ids_str}",
        f"",
        f"/-- Exact list of refIds in `allRefs` that fail `isValidActiveRef constitutionIndex`. -/",
        f"theorem refs_exceptions_exact :",
        f"    (allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId) = failingRefIds := by",
        f"  decide",
        f"",
        f"/-- Exact count of internal refs in `allRefs`. -/",
        f"theorem internalRefs_count :",
        f"    (allRefs.filter (fun r => r.refKind == .internal)).length = {internal_count} := by",
        f"  decide",
        f"",
        f"end {ns}",
        f"",
    ]
    path.write_text("\n".join(lines))


def main() -> None:
    data = json.loads((NORM_DIR / "references_and_nodes.json").read_text())
    nodes: list[dict] = data["nodes"]
    refs: list[dict] = data["refs"]
    faults: list[dict] = data["proved_faults_candidates"]

    node_map = {n["id"]: n for n in nodes}
    sorted_nodes = sorted(nodes, key=lambda n: n["id"])

    # 1. IndexData.lean
    idx_code = "\n".join([
        "/-",
        "  IndConst/Core/IndexData.lean",
        f"  Pre-balanced IndexTree of all {len(sorted_nodes):,} canonical ProvisionNodes.",
        "-/",
        "import IndConst.Core.Structure",
        "",
        "namespace IndConst",
        "",
        "def constitutionIndex : IndexTree :=",
        "  " + render_tree(sorted_nodes, 2),
        "",
        f"theorem constitutionIndex_size : constitutionIndex.size = {len(sorted_nodes)} := by rfl",
        "",
        "end IndConst",
        "",
    ])
    (IND_DIR / "Core" / "IndexData.lean").write_text(idx_code)

    # Identify which refs are valid active internal refs vs flagged/non-internal
    def is_valid_active_ref(r: dict) -> bool:
        if r["ref_kind"] != "internal":
            return True
        tgt = node_map.get(r["target_provision"])
        if not tgt or tgt["status"] != "inForce":
            return False
        if r.get("cited_level") and r["cited_level"] != tgt["level"]:
            return False
        return True

    # Partition nodes & refs into Preamble, 26 Parts, 12 Schedules, Appendices
    imports: list[str] = [
        "IndConst.Core.Types",
        "IndConst.Core.Structure",
        "IndConst.Core.IndexData",
        "IndConst.Core.Reference",
        "IndConst.Core.Rules",
        "IndConst.Core.Faults",
    ]
    shard_ns_list: list[tuple[str, str]] = []

    # Preamble
    pre_nodes = [n for n in nodes if n["id"] == "preamble"]
    pre_refs = [r for r in refs if r["source_provision"] == "preamble"]
    write_shard(
        IND_DIR / "Parts" / "Preamble.lean",
        "IndConst.Parts.Preamble",
        "IndConst/Parts/Preamble.lean",
        pre_nodes,
        [r for r in pre_refs if is_valid_active_ref(r)],
        [r for r in pre_refs if not is_valid_active_ref(r)],
    )
    imports.append("IndConst.Parts.Preamble")
    shard_ns_list.append(("IndConst.Parts.Preamble", "preamble"))

    # Parts
    for part_id, mod_name in PART_MODULE_NAMES.items():
        p_nodes = [n for n in nodes if n.get("part_id") == part_id]
        p_node_ids = {n["id"] for n in p_nodes}
        p_refs = [r for r in refs if r["source_provision"] in p_node_ids]
        write_shard(
            IND_DIR / "Parts" / f"{mod_name}.lean",
            f"IndConst.Parts.{mod_name}",
            f"IndConst/Parts/{mod_name}.lean",
            p_nodes,
            [r for r in p_refs if is_valid_active_ref(r)],
            [r for r in p_refs if not is_valid_active_ref(r)],
        )
        imports.append(f"IndConst.Parts.{mod_name}")
        shard_ns_list.append((f"IndConst.Parts.{mod_name}", mod_name))

    # Schedules 1..12
    for sn in range(1, 13):
        mod_name = f"Sch{sn:02d}"
        s_nodes = [n for n in nodes if n["id"] == f"sch/{sn}" or n["id"].startswith(f"sch/{sn}/")]
        s_node_ids = {n["id"] for n in s_nodes}
        s_refs = [r for r in refs if r["source_provision"] in s_node_ids]
        write_shard(
            IND_DIR / "Schedules" / f"{mod_name}.lean",
            f"IndConst.Schedules.{mod_name}",
            f"IndConst/Schedules/{mod_name}.lean",
            s_nodes,
            [r for r in s_refs if is_valid_active_ref(r)],
            [r for r in s_refs if not is_valid_active_ref(r)],
        )
        imports.append(f"IndConst.Schedules.{mod_name}")
        shard_ns_list.append((f"IndConst.Schedules.{mod_name}", mod_name))

    # Appendices
    ap_nodes = [n for n in nodes if n["id"].startswith("app/")]
    ap_ids = {n["id"] for n in ap_nodes}
    ap_refs = [r for r in refs if r["source_provision"] in ap_ids]
    write_shard(
        IND_DIR / "Appendices" / "Appendices.lean",
        "IndConst.Appendices",
        "IndConst/Appendices/Appendices.lean",
        ap_nodes,
        [r for r in ap_refs if is_valid_active_ref(r)],
        [r for r in ap_refs if not is_valid_active_ref(r)],
    )
    imports.append("IndConst.Appendices.Appendices")
    shard_ns_list.append(("IndConst.Appendices", "appendices"))

    # AllValidRefs.lean
    all_failing_ids: list[str] = []
    for r in pre_refs + [r for part_id in PART_MODULE_NAMES for r in refs if r["source_provision"] in {n["id"] for n in nodes if n.get("part_id") == part_id}] + [r for sn in range(1, 13) for r in refs if r["source_provision"] in {n["id"] for n in nodes if n["id"] == f"sch/{sn}" or n["id"].startswith(f"sch/{sn}/")}] + ap_refs:
        if not is_valid_active_ref(r):
            all_failing_ids.append(r["ref_id"])

    avr_lines = [
        "/-",
        "  IndConst/Proofs/AllValidRefs.lean",
        "  Master kernel-checked theorem aggregating all valid cross-reference proofs",
        "  and exact failing-reference exceptions across Preamble, all 26 Parts,",
        "  all 12 Schedules, and all 3 Appendices.",
        "-/",
    ] + [f"import {imp}" for imp in imports if imp.startswith(("IndConst.Parts", "IndConst.Schedules", "IndConst.Appendices"))] + [
        "",
        "namespace IndConst.Proofs",
        "",
        "def allValidModulesHold : Bool :=",
        "  " + " &&\n  ".join(f"allValidRefs constitutionIndex {ns}.validRefs" for ns, _ in shard_ns_list),
        "",
        "theorem allValidConstitutionRefs_hold : allValidModulesHold = true := by",
        "  simp only [allValidModulesHold, Bool.and_eq_true]",
    ]
    # Construct left-nested And.intro cleanly to match Bool.and_eq_true left-associativity
    theorems_list = [f"{ns}.validRefs_hold" for ns, _ in shard_ns_list]
    and_proof = theorems_list[0]
    for th in theorems_list[1:]:
        and_proof = f"⟨{and_proof}, {th}⟩"
    avr_lines.append(f"  exact {and_proof}")
    avr_lines += [
        "",
        "def allFailingRefIds : List String := [",
        "  " + ",\n  ".join(lean_str(rid) for rid in all_failing_ids),
        "]",
        "",
        "/-- Exact list of refIds across all shards that fail `isValidActiveRef constitutionIndex`. -/",
        "theorem allFailingRefIds_exact :",
        "    " + " ++\n    ".join(
            f"({ns}.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId)"
            for ns, _ in shard_ns_list
        ) + " = allFailingRefIds := by",
        "  rw [",
        "    " + ",\n    ".join(f"{ns}.refs_exceptions_exact" for ns, _ in shard_ns_list),
        "  ]",
        "  rfl",
        "",
        "/-- Total number of refs across all shards that fail `isValidActiveRef constitutionIndex`. -/",
        f"theorem allFailingRefIds_count :",
        "    (" + " ++\n     ".join(
            f"({ns}.allRefs.filter (fun r => !isValidActiveRef constitutionIndex r)).map (·.refId)"
            for ns, _ in shard_ns_list
        ) + f").length = {len(all_failing_ids)} := by",
        "  rw [allFailingRefIds_exact]",
        "  rfl",
        "",
        "end IndConst.Proofs",
        "",
    ]
    (IND_DIR / "Proofs" / "AllValidRefs.lean").write_text("\n".join(avr_lines))
    imports.append("IndConst.Proofs.AllValidRefs")

    # ProvedFaults.lean
    pf_lines = [
        "/-",
        "  IndConst/Proofs/ProvedFaults.lean",
        "  Kernel-checked failure theorems proving every structural, reference,",
        "  and designation fault against `constitutionIndex`.",
        "-/",
        "import IndConst.Core.IndexData",
        "import IndConst.Core.Faults",
        "",
        "namespace IndConst.Proofs",
        "",
        "def provedFaults : List ProvedFault := [",
        ",\n".join(render_fault(f) for f in faults),
        "]",
        "",
        "theorem provedFaults_hold : allFaultsHold constitutionIndex provedFaults = true := by decide",
        "",
    ]
    for idx, f in enumerate(faults):
        sym = f"fault_{f['fault_id'].replace('-', '_')}_holds"
        pf_lines.append(f"def {f['fault_id'].replace('-', '_')} : ProvedFault := provedFaults[{idx}]")
        pf_lines.append(f"theorem {sym} : checkFaultEvidence constitutionIndex ({f['fault_id'].replace('-', '_')}).evidence = true := by decide")
        pf_lines.append("")
    pf_lines.append("end IndConst.Proofs\n")
    (IND_DIR / "Proofs" / "ProvedFaults.lean").write_text("\n".join(pf_lines))
    imports.append("IndConst.Proofs.ProvedFaults")

    # Root IndConst.lean (preserve Rules and hand-authored imports)
    ind_path = ROOT / "IndConst.lean"
    phase2_lines = [f"import {imp}" for imp in imports]
    extra_lines: list[str] = []
    if ind_path.exists():
        phase2_prefixes = (
            "import IndConst.Core.",
            "import IndConst.Parts.",
            "import IndConst.Schedules.",
            "import IndConst.Appendices.",
        )
        phase2_exact = {
            "import IndConst.Proofs.AllValidRefs",
            "import IndConst.Proofs.ProvedFaults",
        }
        extra_lines = [
            l for l in ind_path.read_text().splitlines()
            if l.strip() and not l.startswith(phase2_prefixes) and l not in phase2_exact
        ]
    ind_path.write_text("\n".join(phase2_lines + extra_lines) + "\n")
    print(f"Generated {len(shard_ns_list)} sharded modules, IndexData ({len(sorted_nodes)} nodes), AllValidRefs, and ProvedFaults ({len(faults)} faults).")


if __name__ == "__main__":
    main()
