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
import sys
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
NORM_DIR = ROOT / "sources" / "normalized"
PROVED_FAULTS_LEAN = ROOT / "IndConst" / "Proofs" / "ProvedFaults.lean"

KNOWN_FAULT_KINDS = {
    "danglingRef",
    "inactiveRef",
    "missingSubdivision",
    "duplicateDesignation",
    "designationGap",
    "levelSlip",
    "nestingOrParensFault",
    "missingEnablingAuthority",
    "overrideClash",
    "conflictingThreshold",
    "conflictingDefinition",
    "circularDefinition",
    "vacuousCondition",
    "dutyProhibitionClash",
    "textualSlip",
    "expiredDeadline",
    "uncommencedLimbo",
    "defunctBodyRef",
}


def norm_art(raw: str) -> str:
    return {"243I": "243-I", "243O": "243-O", "243ZI": "243Z-I", "243ZO": "243Z-O", "371I": "371-I"}.get(raw.strip(), raw.strip())


def is_omission_marked(text: str, footnotes: list[dict] | None = None) -> bool:
    if "* * *" in text or "***" in text:
        return True
    for fn in footnotes or []:
        if fn.get("action_type") == "omitted":
            return True
        raw = fn.get("raw_footnote_text", "").lower()
        if "omitted" in raw or "repealed" in raw:
            return True
    return False


def has_unlabelled_first_clause(article: dict) -> bool:
    op = article.get("operative_text", "")
    # Strip article heading ("214. High Courts for States.—")
    body = op.split("—", 1)[1] if "—" in op else op
    before_cl2 = re.split(r"\(\s*2\s*\)", body, maxsplit=1)[0]
    cleaned = before_cl2.replace("* * *", "").replace("***", "").strip()
    return bool(cleaned) and not re.match(r"^\(\s*1\s*\)", cleaned)


def parse_lean_faults(lean_txt: str) -> set[tuple[str, str, str]]:
    lean_triples: set[tuple[str, str, str]] = set()
    for lineno, line in enumerate(lean_txt.splitlines(), start=1):
        if "faultKind :=" not in line and "faultId :=" not in line:
            continue
        fk_m = re.search(r"faultKind\s*:=\s*\.(\w+)", line)
        if not fk_m:
            print(f"ERROR: Missing faultKind on line {lineno} of ProvedFaults.lean: {line}", file=sys.stderr)
            sys.exit(1)
        fk = fk_m.group(1)
        if fk not in KNOWN_FAULT_KINDS:
            print(f"ERROR: Unknown faultKind '.{fk}' on line {lineno} of ProvedFaults.lean", file=sys.stderr)
            sys.exit(1)

        ev_m = re.search(r"evidence\s*:=\s*\.(\w+)\s+(.*)", line)
        if not ev_m:
            print(f"ERROR: Could not parse evidence for '.{fk}' on line {lineno} of ProvedFaults.lean", file=sys.stderr)
            sys.exit(1)
        ev_ctor = ev_m.group(1)
        ev_args = ev_m.group(2)
        q = re.findall(r'"([^"]*)"', ev_args)

        if ev_ctor in ("danglingTarget", "inactiveTarget", "levelMismatch") and len(q) >= 2:
            lean_triples.add((fk, q[0], q[1]))
        elif ev_ctor == "missingSubdiv" and len(q) >= 3:
            # arg1 is source, arg2 is parentTarget, arg3 is missingChild
            lean_triples.add((fk, q[0], q[2]))
        elif ev_ctor == "duplicateDesig" and len(q) >= 4:
            # arg1 is parentId, arg2 is designation, arg3 is firstId, arg4 is secondId
            lean_triples.add((fk, q[0], f"{q[1]}:{q[2]}:{q[3]}"))
        elif ev_ctor == "gapDesig" and len(q) >= 4:
            # arg1 is parentId, arg4 is missingDesig
            lean_triples.add((fk, q[0], q[3]))
        elif ev_ctor == "brokenEnablingAuthority" and len(q) >= 2:
            lean_triples.add((fk, q[0], q[1]))
        elif ev_ctor == "structuralSyntax" and len(q) >= 2:
            lean_triples.add((fk, q[0], q[1]))
        else:
            print(f"ERROR: Unhandled evidence '.{ev_ctor}' for '.{fk}' on line {lineno} of ProvedFaults.lean", file=sys.stderr)
            sys.exit(1)

    return lean_triples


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

            # clause (X) of that article -> resolve to last cited article in same text
            for m in re.finditer(r"\bclause\s*\((\d+[A-Z]*)\)\s+of\s+that\s+article\b", masked, re.I):
                preceding = masked[: m.start()]
                prev_arts = list(re.finditer(r"\barticle\s+(\d{1,3}[A-Z]*(?:-[A-Z]+)?)\b", preceding, re.I))
                if prev_arts:
                    target_art = norm_art(prev_arts[-1].group(1))
                    tgt = f"art/{target_art}/cl/{m.group(1)}"
                    if tgt not in status_of:
                        recomputed.add(("missingSubdivision", src_id, tgt))
                    elif status_of[tgt] != "inForce":
                        recomputed.add(("inactiveRef", src_id, tgt))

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

    # 2b. Independently recompute designationGap and duplicateDesignation faults from AST
    def check_duplicate_siblings(parent_id: str, nodes: list[dict], key_field: str = "label") -> None:
        by_desig: dict[str, list[str]] = defaultdict(list)
        for node in nodes:
            desig = (node.get(key_field) or "").strip()
            nid = node.get("id", "")
            if desig and nid and nid not in by_desig[desig]:
                by_desig[desig].append(nid)
        for desig, ids in by_desig.items():
            if len(ids) >= 2:
                ids_sorted = sorted(ids)
                recomputed.add(("duplicateDesignation", parent_id, f"{desig}:{ids_sorted[0]}:{ids_sorted[1]}"))

    def check_subclause_gaps(parent_id: str, parent_text: str, parent_fns: list[dict], scls: list[dict]) -> None:
        letters: list[tuple[int, dict]] = []
        for scl in scls:
            m = re.match(r"^\(([a-z])\)$", (scl.get("label") or "").strip())
            if not m:
                continue
            scl_txt = scl.get("text", "")
            # Ignore cross-reference split artifacts (e.g. "sub-clauses (d) and (e) of the said clause")
            if re.match(r"^\([a-z]\)\s+(?:and\b|of\s+(?:the\s+said\s+clause|clause\b))", scl_txt, re.I):
                continue
            letters.append((ord(m.group(1)) - ord("a"), scl))
        if not letters:
            return
        if letters[0][0] > 0:
            first_scl = letters[0][1]
            # Check if (a) is inline in parent_text (e.g. "(2)(a)")
            has_inline_a = bool(re.search(r"\(\d+\)\s*\(a\)", parent_text))
            if not has_inline_a and not is_omission_marked(parent_text, parent_fns) and not is_omission_marked(first_scl.get("text", ""), first_scl.get("footnotes", [])):
                for k in range(0, letters[0][0]):
                    recomputed.add(("designationGap", parent_id, f"{parent_id}/scl/{chr(97 + k)}"))
        for i in range(len(letters) - 1):
            n1, s1 = letters[i]
            n2, s2 = letters[i + 1]
            if n2 - n1 > 1:
                if is_omission_marked(parent_text, parent_fns) or is_omission_marked(s1.get("text", ""), s1.get("footnotes", [])) or is_omission_marked(s2.get("text", ""), s2.get("footnotes", [])):
                    continue
                for k in range(n1 + 1, n2):
                    recomputed.add(("designationGap", parent_id, f"{parent_id}/scl/{chr(97 + k)}"))

    check_duplicate_siblings("constitution", ast["articles"], key_field="article")
    check_duplicate_siblings("constitution", ast["parts"], key_field="id")
    check_duplicate_siblings("constitution", ast["schedules"], key_field="id")

    art_nums: list[tuple[int, dict]] = []
    for a in ast["articles"]:
        m = re.match(r"^(\d+)$", a.get("article", ""))
        if m:
            art_nums.append((int(m.group(1)), a))
    art_nums.sort(key=lambda x: x[0])
    for i in range(len(art_nums) - 1):
        n1, a1 = art_nums[i]
        n2, a2 = art_nums[i + 1]
        if n2 - n1 > 1:
            if is_omission_marked(a1.get("operative_text", ""), a1.get("own_footnotes", [])) or is_omission_marked(a2.get("operative_text", ""), a2.get("own_footnotes", [])):
                continue
            for k in range(n1 + 1, n2):
                recomputed.add(("designationGap", "constitution", f"art/{k}"))

    for a in ast["articles"]:
        aid = a["id"]
        if a["status"] in ("omitted", "repealed"):
            continue
        cls = a["subdivisions"]["clauses"]
        check_duplicate_siblings(aid, cls)
        check_duplicate_siblings(aid, a["subdivisions"]["sub_clauses"])
        check_subclause_gaps(aid, a.get("operative_text", ""), a.get("own_footnotes", []), a["subdivisions"]["sub_clauses"])

        cl_nums: list[tuple[int, dict]] = []
        for cl in cls:
            check_duplicate_siblings(cl["id"], cl["sub_clauses"])
            check_duplicate_siblings(cl["id"], cl.get("items", []))
            check_subclause_gaps(cl["id"], cl.get("text", ""), cl.get("footnotes", []), cl["sub_clauses"])
            for scl in cl["sub_clauses"]:
                check_duplicate_siblings(scl["id"], scl.get("items", []))
            m = re.match(r"^\((\d+)\)$", (cl.get("label") or "").strip())
            if m:
                cl_nums.append((int(m.group(1)), cl))

        if cl_nums:
            if cl_nums[0][0] > 1:
                first_cl = cl_nums[0][1]
                for k in range(1, cl_nums[0][0]):
                    if k == 1 and has_unlabelled_first_clause(a):
                        continue
                    if is_omission_marked(a.get("operative_text", ""), a.get("own_footnotes", [])) or is_omission_marked(first_cl.get("text", ""), first_cl.get("footnotes", [])):
                        continue
                    recomputed.add(("designationGap", aid, f"{aid}/cl/{k}"))
            for i in range(len(cl_nums) - 1):
                n1, c1 = cl_nums[i]
                n2, c2 = cl_nums[i + 1]
                if n2 - n1 > 1:
                    if is_omission_marked(a.get("operative_text", ""), a.get("own_footnotes", [])) or is_omission_marked(c1.get("text", ""), c1.get("footnotes", [])) or is_omission_marked(c2.get("text", ""), c2.get("footnotes", [])):
                        continue
                    for k in range(n1 + 1, n2):
                        recomputed.add(("designationGap", aid, f"{aid}/cl/{k}"))

    # 3. Parse ProvedFaults.lean directly to compare against Lean's kernel-proved list
    lean_triples = parse_lean_faults(PROVED_FAULTS_LEAN.read_text())

    matched = len(lean_triples & recomputed)
    only_lean = sorted(lean_triples - recomputed)
    only_cleanroom = sorted(recomputed - lean_triples)
    agreement_pct = round(100.0 * matched / len(lean_triples), 2) if lean_triples else 100.0

    all_kinds = sorted({k for k, _, _ in lean_triples} | {k for k, _, _ in recomputed})
    counts_by_kind = {
        kind: {
            "lean": sum(1 for k, _, _ in lean_triples if k == kind),
            "cleanroom": sum(1 for k, _, _ in recomputed if k == kind),
            "matched": sum(1 for k, _, _ in (lean_triples & recomputed) if k == kind),
        }
        for kind in all_kinds
    }

    report = {
        "lean_kernel_faults_count": len(lean_triples),
        "cleanroom_recomputed_count": len(recomputed),
        "exact_matches": matched,
        "agreement_pct": agreement_pct,
        "counts_by_kind": counts_by_kind,
        "only_in_lean": only_lean,
        "only_in_cleanroom": only_cleanroom,
        "gate_passed": len(only_lean) == 0 and len(only_cleanroom) == 0,
    }
    (NORM_DIR / "recheck_faults_report.json").write_text(json.dumps(report, indent=2))
    print("Clean-room Proved Faults Re-Check:", json.dumps(report, indent=2))
    if not report["gate_passed"]:
        sys.exit(1)


if __name__ == "__main__":
    main()
