#!/usr/bin/env python3
"""
Mechanical Test Module 2: Clean-Room Proved Faults Re-Check.
Independently recomputes structural, reference, and designation faults directly
from sources/normalized/constitution_ast.json (without reading references_and_nodes.json
or IndConst/Proofs/ProvedFaults.lean), then compares 1-to-1 against ProvedFaults.lean.
"""

from __future__ import annotations

import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
NORM_DIR = ROOT / "sources" / "normalized"
PROVED_FAULTS_LEAN = ROOT / "IndConst" / "Proofs" / "ProvedFaults.lean"


def norm_art(raw: str) -> str:
    return {"243I": "243-I", "243O": "243-O", "243ZI": "243Z-I", "243ZO": "243Z-O", "371I": "371-I"}.get(raw.strip(), raw.strip())


def main() -> None:
    ast = json.loads((NORM_DIR / "constitution_ast.json").read_text())

    # 1. Independently index every node status & level from AST
    status_of: dict[str, str] = {"preamble": "inForce"}
    level_of: dict[str, str] = {"preamble": "preamble"}
    for p in ast["parts"]:
        status_of[p["id"]] = p["status"]
        level_of[p["id"]] = "part"
    for c in ast["chapters"]:
        status_of[c["id"]] = "inForce"
        level_of[c["id"]] = "chapter"
    for a in ast["articles"]:
        status_of[a["id"]] = a["status"]
        level_of[a["id"]] = "article"
        for cl in a["subdivisions"]["clauses"]:
            st = cl.get("status", a["status"])
            status_of[cl["id"]] = st
            level_of[cl["id"]] = "clause"
            for it in cl.get("items", []):
                status_of[it["id"]] = st
                level_of[it["id"]] = "item"
            for scl in cl["sub_clauses"]:
                sst = scl.get("status", st)
                status_of[scl["id"]] = sst
                level_of[scl["id"]] = "subClause"
                for it in scl.get("items", []):
                    status_of[it["id"]] = sst
                    level_of[it["id"]] = "item"
        for scl in a["subdivisions"]["sub_clauses"]:
            sst = scl.get("status", a["status"])
            status_of[scl["id"]] = sst
            level_of[scl["id"]] = "subClause"
    for s in ast["schedules"]:
        status_of[s["id"]] = s["status"]
        level_of[s["id"]] = "schedule"
        for u in s["units"]:
            status_of[u["id"]] = u.get("status", "inForce")
            level_of[u["id"]] = "schedulePara" if "/para/" in u["id"] else "scheduleEntry"
    for ap in ast["appendices"]:
        status_of[ap["id"]] = ap["status"]
        level_of[ap["id"]] = "appendix"

    # 2. Independently recompute (kind, source, target) faults from raw article text
    recomputed: set[tuple[str, str, str]] = set()
    for a in ast["articles"]:
        if a["status"] in ("omitted", "repealed"):
            continue
        units = [(c["id"], c["text"]) for c in a["subdivisions"]["clauses"]]
        if not units:
            units = [(a["id"], a["operative_text"])]
        else:
            intro = a["operative_text"].split("(1)", 1)[0]
            units = [(a["id"], intro)] + units

        for src_id, txt in units:
            if status_of.get(src_id) != "inForce":
                continue
            masked = re.sub(r"\bArticles?\s+[^.;:]+?(?:\s+of\s+the\s+(?:agreement|protocol)|:\s*ENCLAVES)\b", "EXT", txt, flags=re.I)
            masked = re.sub(r"\b(?:sub-)?sections?\s+[\d\(\)a-zA-Z,\s]+of\s+(?:the\s+)?[A-Z][A-Za-z\s\(\),\-]+Act,\s*\d{4}", "EXT", masked)

            # sub-clause (x) of clause (Y) of article Z
            for m in re.finditer(r"\bsub-clause\s*\(([a-z]{1,2})\)\s+of\s+clause\s*\((\d+[A-Z]*)\)\s+of\s+article\s+(\d{1,3}[A-Z]*(?:-[A-Z]+)?)", masked, re.I):
                scl, cl, art = m.group(1), m.group(2), norm_art(m.group(3))
                item_id = f"art/{art}/cl/{cl}/item/{scl}"
                scl_id = f"art/{art}/cl/{cl}/scl/{scl}"
                if item_id in status_of and scl_id not in status_of:
                    recomputed.add(("levelSlip", src_id, item_id))

            # clause (x) of article Y
            for m in re.finditer(r"\bclause\s*\(([0-9A-Za-z]+)\)\s+of\s+article\s+(\d{1,3}[A-Z]*(?:-[A-Z]+)?)", masked, re.I):
                cl, art = m.group(1), norm_art(m.group(2))
                if cl.isdigit() or re.match(r"^\d+[A-Z]+$", cl):
                    tgt = f"art/{art}/cl/{cl}"
                    if tgt not in status_of:
                        recomputed.add(("missingSubdivision", src_id, tgt))
                    elif status_of[tgt] != "inForce":
                        recomputed.add(("inactiveRef", src_id, tgt))
                else:
                    scl_tgt = f"art/{art}/scl/{cl}"
                    if scl_tgt in status_of:
                        recomputed.add(("levelSlip", src_id, scl_tgt))

            # articles lists
            for m in re.finditer(r"\barticles?\s+((?:\d{1,3}[A-Z]*(?:-[A-Z]+)?(?:\s*\([^)]+\))?(?:\s*,\s*|\s+and\s+|\s+or\s+)?)+)", masked, re.I):
                span = re.sub(r"\([^)]*\)", "", m.group(1))
                for am in re.finditer(r"\b(\d{1,3}[A-Z]*(?:-[A-Z]+)?)\b", span):
                    art = norm_art(am.group(1))
                    if 1 <= int(re.match(r"^\d+", art).group(0)) <= 395:
                        tgt = f"art/{art}"
                        if tgt in status_of and status_of[tgt] != "inForce":
                            recomputed.add(("inactiveRef", src_id, tgt))

            # intra-article clause (N)
            base_art = "/".join(src_id.split("/")[:2])
            for m in re.finditer(r"\bclause\s*\((\d+[A-Z]*)\)(?!\s*(?:,\s*|\s+and\s+|\s+or\s+)?(?:of\s+(?:article|section|paragraph|this\s+Schedule|sub-paragraph|that\s+article|the\s+(?:said|last|preceding))))", masked, re.I):
                tail = masked[m.end() : m.end() + 45]
                if re.match(r"^(?:\s*(?:,|and|or)\s*(?:clause\s*)?\(\d+[A-Z]*\))*\s+of\s+(?:article|that\s+article|the\s+last|the\s+preceding|the\s+said)", tail, re.I):
                    continue
                tgt = f"{base_art}/cl/{m.group(1)}"
                if tgt in status_of and status_of[tgt] != "inForce":
                    recomputed.add(("inactiveRef", src_id, tgt))

    # 3. Parse ProvedFaults.lean directly to compare against Lean's kernel-proved list
    lean_txt = PROVED_FAULTS_LEAN.read_text()
    lean_triples: set[tuple[str, str, str]] = set()
    for line in lean_txt.splitlines():
        if "faultKind := ." not in line:
            continue
        fk = re.search(r"faultKind := \.(\w+)", line).group(1)
        src_m = re.search(r'\.(?:danglingTarget|inactiveTarget|missingSubdiv|levelMismatch)\s+"([^"]+)"\s+"([^"]+)"(?:\s+"([^"]+)")?', line)
        if src_m:
            src = src_m.group(1)
            # For missingSubdiv, arg2 is parent and arg3 is missing_child
            if "missingSubdiv" in line:
                tgt = src_m.group(3)
            else:
                tgt = src_m.group(2)
            lean_triples.add((fk, src, tgt))

    matched = len(lean_triples & recomputed)
    only_lean = sorted(lean_triples - recomputed)
    only_cleanroom = sorted(recomputed - lean_triples)
    agreement_pct = round(100.0 * matched / len(lean_triples), 2) if lean_triples else 100.0

    report = {
        "lean_kernel_faults_count": len(lean_triples),
        "cleanroom_recomputed_count": len(recomputed),
        "exact_matches": matched,
        "agreement_pct": agreement_pct,
        "only_in_lean": only_lean,
        "only_in_cleanroom": only_cleanroom,
        "gate_passed": agreement_pct >= 99.0 and len(only_lean) == 0 and len(only_cleanroom) == 0,
    }
    (NORM_DIR / "recheck_faults_report.json").write_text(json.dumps(report, indent=2))
    print("Clean-room Proved Faults Re-Check:", json.dumps(report, indent=2))
    assert report["gate_passed"], "Clean-room recheck discrepancy detected!"


if __name__ == "__main__":
    main()
