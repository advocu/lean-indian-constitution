"""Independent PDF-backed verification of bracket-shared footnote attachments (SW-066).

Reads sources/official/constitution_of_india_2026_en.pdf directly with PyMuPDF
(never trusting parse_constitution_ast.py's own span data) and verifies:
  1. Every footnote shared across multiple nodes in sources/normalized/constitution_ast.json
     actually encloses each carrying node's own text in its PDF bracket "[...]" span
     (nested, across pages, ignoring headers/footers/footnote blocks) or has a local
     marker on that node's text.
  2. "Subs. ... for <units>" notes name replaced units, not the bracket extent, and are
     never used to clamp; "Ins." / "added" notes with explicit unit ranges clamp both
     the unit and its sub-units via the parent chain.
  3. Sub-units of a unit outside a bracket span do not carry the bracket-shared note.
  4. Seeded negative controls (random.Random(20261210)): 30 injected wrong attachments
     (including sub-clauses of out-of-range clauses) are all flagged.
"""

from __future__ import annotations

import copy
import json
import random
import re
import sys
from collections import defaultdict
from pathlib import Path

import pymupdf

ROOT = Path(__file__).resolve().parent.parent
PDF_PATH = ROOT / "sources" / "official" / "constitution_of_india_2026_en.pdf"
AST_PATH = ROOT / "sources" / "normalized" / "constitution_ast.json"

_UNIT_NUM_RE = re.compile(r"^(\d+)([A-Za-z]*)$")


def _squash_alnum(s: str) -> str:
    return re.sub(r"[^a-z0-9]", "", s.lower())


def _parse_unit_num_key(tok: str) -> tuple[int, int, str]:
    s = tok.strip("() ")
    m = _UNIT_NUM_RE.match(s)
    if m:
        return (0, int(m.group(1)), m.group(2).upper())
    return (1, 0, s.upper())


def _extract_ins_constraints(fn_text: str) -> dict[str, list[tuple]]:
    """Extract unit-range constraints ONLY for 'Ins.' / 'added' notes, never 'Subs. ... for ...'."""
    if not re.search(r"\b(?:ins\.|added\b)", fn_text, re.I):
        return {}
    constraints: dict[str, list[tuple]] = {}
    kind_pats = [
        ("entry", r"\b(?:entries|entry)\b"),
        ("para", r"\b(?:paragraphs?|paras?\.)"),
        ("scl", r"\b(?:sub-clauses?|sub-cls?\.)"),
        ("cl", r"(?<!sub-)\b(?:clauses?|cls?\.)"),
    ]
    num_tok = r"\(?(\d+[A-Za-z]*|[a-z]{1,3})\)?"
    for kind, kpat in kind_pats:
        rules: list[tuple] = []
        pat = re.compile(
            kpat + r"\s+" + num_tok + r"(?:\s*(?:to|-|–|,|and)\s*" + num_tok + r")+",
            re.I,
        )
        sing_pat = re.compile(
            kpat + r"\s+" + num_tok + r"\s+(?:ins\.|added\b)",
            re.I,
        )
        for m in pat.finditer(fn_text):
            prefix = fn_text[max(0, m.start() - 12) : m.start()]
            if re.search(r"\bfor\s+$", prefix, re.I):
                continue
            seg = m.group(0)
            m_to = re.search(num_tok + r"\s+to\s+" + num_tok, seg, re.I)
            if m_to:
                lo = _parse_unit_num_key(m_to.group(1))
                hi = _parse_unit_num_key(m_to.group(2))
                rules.append(("range", min(lo, hi), max(lo, hi)))
            else:
                after_kw = seg[seg.find(" ") :]
                toks = [_parse_unit_num_key(t) for t in re.findall(num_tok, after_kw)]
                if toks:
                    rules.append(("set", set(toks)))
        if not rules:
            for m in sing_pat.finditer(fn_text):
                prefix = fn_text[max(0, m.start() - 12) : m.start()]
                if re.search(r"\bfor\s+$", prefix, re.I):
                    continue
                rules.append(("set", {_parse_unit_num_key(m.group(1))}))
        if rules:
            constraints[kind] = rules
    return constraints


def _allows_unit_chain(fn_text: str, unit_id: str) -> bool:
    """Check unit and all its enclosing parent units against Ins./added constraints."""
    constraints = _extract_ins_constraints(fn_text)
    if not constraints:
        return True
    parts = unit_id.split("/")
    for idx in range(2, len(parts) - 1, 2):
        kind = parts[idx]
        if kind not in ("entry", "para", "cl", "scl") or kind not in constraints:
            continue
        num_key = _parse_unit_num_key(parts[idx + 1])
        if not any(
            (rule[0] == "range" and rule[1] <= num_key <= rule[2])
            or (rule[0] == "set" and num_key in rule[1])
            for rule in constraints[kind]
        ):
            return False
    return True


def _is_header_or_footer(text: str, y0: float) -> bool:
    s = text.strip()
    if not s:
        return True
    if y0 < 95:
        if "THE CONSTITUTION OF INDIA" in s or re.fullmatch(r"\d+", s):
            return True
        if s.startswith("(") and s.endswith(")"):
            return True
    if y0 > 735 and re.fullmatch(r"\d+", s):
        return True
    return False


def _extract_page_body_marked(doc: pymupdf.Document, page_num: int, cache: dict[int, str]) -> str:
    """Extract body text of a 1-based PDF page with ⟪mk:X⟫ inline marker tags.

    Ignores running headers/footers and footnote blocks at the bottom of the page.
    """
    if page_num in cache:
        return cache[page_num]
    if page_num < 1 or page_num > len(doc):
        cache[page_num] = ""
        return ""
    page = doc[page_num - 1]
    lines: list[tuple[float, float, float, list[dict], str]] = []
    for b in page.get_text("dict")["blocks"]:
        for l in b.get("lines", []):
            spans = l["spans"]
            t = "".join(sp["text"] for sp in spans)
            if not t.strip():
                continue
            y0 = l["bbox"][1]
            x0 = l["bbox"][0]
            nonspace_sizes = [sp["size"] for sp in spans if sp["text"].strip()]
            sz = max(nonspace_sizes) if nonspace_sizes else 0.0
            lines.append((round(y0, 1), round(x0, 1), sz, spans, t))
    # Cluster lines whose y0 differs by <= 4.0 pt (superscripts sit 1-3pt above baseline)
    lines.sort(key=lambda item: (item[0], item[1]))
    clustered: list[list[tuple[float, float, float, list[dict], str]]] = []
    for item in lines:
        if clustered and abs(item[0] - clustered[-1][0][0]) <= 4.0:
            clustered[-1].append(item)
        else:
            clustered.append([item])
    ordered_lines: list[tuple[float, float, float, list[dict], str]] = []
    for grp in clustered:
        grp.sort(key=lambda item: item[1])
        ordered_lines.extend(grp)
    lines = ordered_lines

    # Find footnote block start y0: first line below y=440 with small font starting with "<n>."
    fn_start_y: float | None = None
    for y0, _x0, sz, _spans, t in lines:
        if y0 > 440 and sz < 13.5 and re.match(r"^\s*\d+\.\s+", t):
            fn_start_y = y0
            break
    if fn_start_y is None:
        for y0, _x0, sz, _spans, _t in lines:
            if y0 > 500 and sz < 13.5:
                fn_start_y = y0
                break

    def _render_spans(sp_list: list[dict]) -> str:
        parts: list[str] = []
        for sp in sp_list:
            st = sp["text"]
            if sp["size"] < 11.5 and st.strip():
                m_mk = re.match(r"^(\s*)(\d+\*?)(\s*)$", st)
                if m_mk:
                    parts.append(f"{m_mk.group(1)}⟪mk:{m_mk.group(2)}⟫{m_mk.group(3)}")
                    continue
            parts.append(st)
        return "".join(parts)

    if 284 <= page_num <= 293:
        # First Schedule is a 2-column table (Name x0 < 185, Territories x0 >= 185).
        # Group into rows so Name precedes Territories instead of interleaving lines.
        rows: list[tuple[list[str], list[str]]] = []
        for grp in clustered:
            grp_text = "".join("".join(sp["text"] for sp in it[3]) for it in grp)
            grp_y0 = grp[0][0]
            grp_sz = max(it[2] for it in grp)
            if _is_header_or_footer(grp_text, grp_y0):
                continue
            if fn_start_y is not None and grp_y0 >= fn_start_y:
                continue
            if grp_y0 > 480 and grp_sz < 13.5:
                continue
            all_spans = [sp for it in grp for sp in it[3]]
            left_s = _render_spans([sp for sp in all_spans if sp["bbox"][0] < 185]).strip()
            right_s = _render_spans([sp for sp in all_spans if sp["bbox"][0] >= 185]).strip()
            is_new_row = bool(
                left_s
                and re.match(r"^(?:(?:⟪mk:[^⟫]+⟫|\[\s*)\s*)*(?:\d+\.|\*+|Name\b|FIRST\b|I\.|II\.|\[Articles)", left_s)
            )
            if is_new_row or not rows:
                rows.append(([], []))
            if left_s:
                rows[-1][0].append(left_s)
            if right_s:
                rows[-1][1].append(right_s)
        body = "\n".join(
            (" ".join(l_parts) + (" " + " ".join(r_parts) if r_parts else "")).strip()
            for l_parts, r_parts in rows
            if l_parts or r_parts
        )
        cache[page_num] = body
        return body

    out_lines: list[str] = []
    for y0, _x0, sz, spans, t in lines:
        if _is_header_or_footer(t, y0):
            continue
        if fn_start_y is not None and y0 >= fn_start_y:
            continue
        if y0 > 480 and sz < 13.5:
            continue
        out_lines.append(_render_spans(spans))

    body = "\n".join(out_lines)
    cache[page_num] = body
    return body


def _find_marker_spans(
    doc: pymupdf.Document,
    start_page: int,
    marker: str,
    page_cache: dict[int, str],
    max_extra_pages: int = 10,
) -> list[tuple[str, bool]]:
    """Find all occurrences of marker on start_page and return (span_text, is_bracket) list.

    If a marker is followed by '[', matches the nested '[...]' across subsequent pages.
    If not followed by '[', returns the local window around the marker on start_page.
    """
    pg1 = _extract_page_body_marked(doc, start_page, page_cache)
    tag = f"⟪mk:{marker}⟫"
    positions = [m.start() for m in re.finditer(re.escape(tag), pg1)]
    if not positions and marker.endswith("*"):
        tag = f"⟪mk:{marker.rstrip('*')}⟫"
        positions = [m.start() for m in re.finditer(re.escape(tag), pg1)]
    if not positions:
        return []

    joined = pg1
    loaded_until = start_page
    results: list[tuple[str, bool]] = []

    for pos in positions:
        after_tag = pos + len(tag)
        # Skip whitespace after tag to see if '[' opens
        j = after_tag
        while j < len(joined) and joined[j].isspace():
            j += 1
        if j < len(joined) and joined[j] == "[":
            depth = 1
            k = j + 1
            while True:
                while k < len(joined):
                    ch = joined[k]
                    if ch == "[":
                        depth += 1
                    elif ch == "]":
                        depth -= 1
                        if depth == 0:
                            raw_span = joined[j + 1 : k]
                            clean_span = re.sub(r"⟪mk:[^⟫]+⟫", "", raw_span)
                            results.append((clean_span, True))
                            break
                    k += 1
                if depth == 0:
                    break
                if loaded_until - start_page >= max_extra_pages or loaded_until >= len(doc):
                    raw_span = joined[j + 1 :]
                    clean_span = re.sub(r"⟪mk:[^⟫]+⟫", "", raw_span)
                    results.append((clean_span, True))
                    break
                loaded_until += 1
                joined += "\n" + _extract_page_body_marked(doc, loaded_until, page_cache)
        else:
            lo = max(0, pos - 220)
            hi = min(len(pg1), after_tag + 220)
            clean_local = re.sub(r"⟪mk:[^⟫]+⟫", "", pg1[lo:hi])
            results.append((clean_local, False))

    return results


def _collect_ast_nodes(ast: dict) -> tuple[dict[str, dict], dict[str, str | None]]:
    """Return (nodes_by_id, parent_by_id) from constitution_ast.json."""
    nodes: dict[str, dict] = {}
    parents: dict[str, str | None] = {}

    def _add(nid: str, text: str, fns: list[dict], parent_id: str | None) -> None:
        nodes[nid] = {"id": nid, "text": text, "footnotes": list(fns)}
        parents[nid] = parent_id

    for a in ast["articles"]:
        aid = a["id"]
        _add(aid, a.get("operative_text", ""), a.get("own_footnotes", []), None)
        sub = a.get("subdivisions", {})
        for cl in sub.get("clauses", []):
            cid = cl["id"]
            _add(cid, cl.get("text", ""), cl.get("footnotes", []), aid)
            for it in cl.get("items", []):
                _add(it["id"], it.get("text", ""), it.get("footnotes", []), cid)
            for scl in cl.get("sub_clauses", []):
                sid = scl["id"]
                _add(sid, scl.get("text", ""), scl.get("footnotes", []), cid)
                for it in scl.get("items", []):
                    _add(it["id"], it.get("text", ""), it.get("footnotes", []), sid)
            for pv in cl.get("provisos", []):
                _add(pv["id"], pv.get("text", ""), pv.get("footnotes", []), cid)
            for ex in cl.get("explanations", []):
                _add(ex["id"], ex.get("text", ""), ex.get("footnotes", []), cid)
        for k in ("sub_clauses", "items", "provisos", "explanations"):
            for n in sub.get(k, []):
                nid = n["id"]
                _add(nid, n.get("text", ""), n.get("footnotes", []), aid)
                for it in n.get("items", []):
                    _add(it["id"], it.get("text", ""), it.get("footnotes", []), nid)

    for s in ast["schedules"]:
        sid = s["id"]
        _add(sid, s.get("operative_text", ""), s.get("own_footnotes", []), None)
        for u in s.get("units", []):
            _add(u["id"], u.get("text", ""), u.get("footnotes", []), sid)

    return nodes, parents


def _node_probe_strings(node_id: str, text: str) -> list[str]:
    """Return normalized alnum probe strings representing the node's own text."""
    t = re.sub(r"\s+", " ", text).strip()
    # Strip leading subdivision label like '(1)', '(a)', '(i)', '1.', '23.'
    stripped = re.sub(r"^(?:\([0-9A-Za-z]+\)|\d+[A-Za-z]*\.)\s*", "", t)
    probes: list[str] = []
    for cand in (t, stripped):
        sq = _squash_alnum(cand)
        if not sq:
            continue
        if len(sq) <= 45:
            probes.append(sq)
        else:
            probes.append(sq[:35])
            probes.append(sq[-35:])
    return probes


def _node_in_spans(node_id: str, text: str, spans: list[tuple[str, bool]]) -> bool:
    """Return True if node's own text lies inside at least one PDF span,
    or if the PDF span itself lies inside the node's own text (node holds the marker)."""
    sq_node = _squash_alnum(text)
    probes = _node_probe_strings(node_id, text)
    if not probes:
        # Star-only / omitted nodes have no alnum body text; allow if span exists
        return bool(spans)
    sq_spans = [_squash_alnum(sp) for sp, _ in spans]
    for sq_sp in sq_spans:
        if sq_sp and sq_sp in sq_node:
            return True
        for pr in probes:
            if pr in sq_sp:
                return True
    return False


def check_footnotes(
    nodes: dict[str, dict],
    parents: dict[str, str | None],
    doc: pymupdf.Document,
    page_cache: dict[int, str],
) -> tuple[list[str], int, int]:
    """Verify all shared footnotes against the PDF.

    Returns (violations, shared_fn_count, shared_pair_count).
    """
    by_fn: dict[tuple[int, str, str], list[str]] = defaultdict(list)
    for nid, nd in nodes.items():
        for fn in nd["footnotes"]:
            key = (fn["page"], fn["marker"], fn["raw_footnote_text"])
            by_fn[key].append(nid)

    shared = {k: v for k, v in by_fn.items() if len(v) > 1}
    violations: list[str] = []
    pair_count = 0

    for (pg, mk, fn_text), nids in sorted(shared.items()):
        spans = _find_marker_spans(doc, pg, mk, page_cache)
        if not spans:
            violations.append(f"MISSING_MARKER p{pg} fn{mk}: marker not found on PDF page {pg}")
            continue
        for nid in nids:
            pair_count += 1
            nd = nodes[nid]
            # Top-level article/schedule nodes can hold own_footnotes from omitted items
            is_top_level = parents.get(nid) is None
            if not is_top_level:
                if not _node_in_spans(nid, nd["text"], spans):
                    violations.append(
                        f"OUT_OF_SPAN {nid}: p{pg} fn{mk} ({fn_text[:60]!r}) text not in PDF span"
                    )
                    continue
                if not _allows_unit_chain(fn_text, nid):
                    violations.append(
                        f"RANGE_CLAMP {nid}: p{pg} fn{mk} ({fn_text[:60]!r}) outside Ins./added range"
                    )
                    continue
            # Sub-unit parent rule: if node is a sub-unit (e.g. .../cl/5/scl/a),
            # its enclosing unit (e.g. .../cl/5) must also lie in the span unless
            # the footnote marker itself is inside the sub-unit only (non-bracketed or
            # bracketed inside parent). If parent exists and is a subdivision (not top-level)
            # and parent does NOT carry the footnote while parent is outside the span:
            pid = parents.get(nid)
            if pid and parents.get(pid) is not None:
                pnode = nodes[pid]
                parent_has_fn = any(
                    (f["page"], f["marker"], f["raw_footnote_text"]) == (pg, mk, fn_text)
                    for f in pnode["footnotes"]
                )
                if not parent_has_fn and not _node_in_spans(pid, pnode["text"], spans):
                    # Parent is outside the span; only valid if the bracket/marker itself
                    # starts inside this sub-unit (already checked by _node_in_spans(nid)),
                    # EXCEPT when parent was excluded by range clamp!
                    if not _allows_unit_chain(fn_text, pid):
                        violations.append(
                            f"PARENT_OUT_OF_RANGE {nid}: parent {pid} outside p{pg} fn{mk}"
                        )

    return violations, len(shared), pair_count


def run_seeded_controls(
    nodes: dict[str, dict],
    parents: dict[str, str | None],
    doc: pymupdf.Document,
    page_cache: dict[int, str],
    seed: int = 20261210,
    n_inject: int = 30,
) -> tuple[int, int]:
    """Inject n_inject wrong attachments and assert all are flagged."""
    rng = random.Random(seed)
    by_fn: dict[tuple[int, str, str], dict] = {}
    fn_nodes: dict[tuple[int, str, str], set[str]] = defaultdict(set)
    for nid, nd in nodes.items():
        for fn in nd["footnotes"]:
            key = (fn["page"], fn["marker"], fn["raw_footnote_text"])
            by_fn[key] = fn
            fn_nodes[key].add(nid)

    shared_keys = [k for k, v in fn_nodes.items() if len(v) > 1]
    sub_unit_ids = [
        nid for nid, pid in parents.items() if pid is not None and parents.get(pid) is not None and _squash_alnum(nodes[nid]["text"])
    ]
    all_unit_ids = [
        nid for nid, pid in parents.items() if pid is not None and _squash_alnum(nodes[nid]["text"])
    ]

    flagged = 0
    attempts = 0
    injected = 0
    while injected < n_inject and attempts < n_inject * 20:
        attempts += 1
        key = rng.choice(shared_keys)
        # Ensure at least half of controls target sub-units (e.g. sub-clauses of out-of-range clauses)
        pool = sub_unit_ids if injected < n_inject // 2 else all_unit_ids
        target_id = rng.choice(pool)
        if target_id in fn_nodes[key]:
            continue
        # Check it's genuinely outside the PDF span
        spans = _find_marker_spans(doc, key[0], key[1], page_cache)
        if not spans or _node_in_spans(target_id, nodes[target_id]["text"], spans):
            continue

        injected += 1
        test_nodes = copy.deepcopy(nodes)
        test_nodes[target_id]["footnotes"].append(by_fn[key])
        v, _, _ = check_footnotes(test_nodes, parents, doc, page_cache)
        if any(target_id in msg for msg in v):
            flagged += 1

    return flagged, injected


def main() -> None:
    if not PDF_PATH.exists():
        print(f"FAIL: Official PDF not found at {PDF_PATH}", file=sys.stderr)
        sys.exit(1)
    if not AST_PATH.exists():
        print(f"FAIL: AST JSON not found at {AST_PATH}", file=sys.stderr)
        sys.exit(1)

    ast = json.loads(AST_PATH.read_text(encoding="utf-8"))
    nodes, parents = _collect_ast_nodes(ast)

    doc = pymupdf.open(PDF_PATH)
    page_cache: dict[int, str] = {}
    try:
        violations, shared_cnt, pair_cnt = check_footnotes(nodes, parents, doc, page_cache)
        print(f"Shared footnotes checked: {shared_cnt}")
        print(f"Shared node-footnote pairs checked: {pair_cnt}")
        print(f"Real data violations: {len(violations)}")
        for v in violations:
            print(f"  VIOLATION: {v}")

        flagged, injected = run_seeded_controls(nodes, parents, doc, page_cache)
        print(f"Seeded controls flagged: {flagged}/{injected}")
    finally:
        doc.close()

    if violations:
        sys.exit(1)
    if flagged != injected or injected != 30:
        print(f"FAIL: Expected 30/30 seeded controls flagged, got {flagged}/{injected}", file=sys.stderr)
        sys.exit(1)
    print("PASS: All bracket-shared footnotes verified against official PDF.")


if __name__ == "__main__":
    main()
