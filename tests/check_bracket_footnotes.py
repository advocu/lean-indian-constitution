"""Independent PDF-backed bidirectional verification of bracket footnotes (SW-076).

Reads sources/official/constitution_of_india_2026_en.pdf directly with PyMuPDF
(never trusting parse_constitution_ast.py's own span data) and verifies:
  1. Every footnote marker N[...] printed in the PDF body (pages 33..381) with its
     bracket span (opening "N[" to matching "]", across pages).
  2. Every AST node whose own text lies inside that span, located in the PDF body
     text using both its first ~40 and last ~40 normalised alnum characters.
  3. Bidirectional correspondence:
       - Forward (MISSING): every node lying inside a bracket span carries that note.
       - Backward (EXTRA): every node carrying a bracketed note either lies inside
         that note's bracket span or is the innermost node enclosing that span.
  4. Seeded negative controls (>= 16: drop, add, move-to-sibling) all flagged.
  5. Historical control: art/352 footnote attachment from commit bab909c flagged
     for losing the p239 note on art/352 clauses (4)-(8).
"""

from __future__ import annotations

import bisect
import copy
import json
import random
import re
import sys
from collections import defaultdict
from dataclasses import dataclass
from pathlib import Path

import pymupdf

ROOT = Path(__file__).resolve().parent.parent
PDF_PATH = ROOT / "sources" / "official" / "constitution_of_india_2026_en.pdf"
AST_PATH = ROOT / "sources" / "normalized" / "constitution_ast.json"
TRIAGE_PATH = ROOT / "tests" / "bracket_footnote_triage.json"
BAB909C_FIXTURE_PATH = ROOT / "tests" / "fixtures" / "bab909c_art352_footnotes.json"

BODY_START_PAGE = 33
BODY_END_PAGE = 381
PROBE_LEN = 40
MIN_LOCATE_ALNUM = 5

# Known real data errors in constitution_ast.json (each with page and reason).
# The test exits 0 only when all remaining violations are in this allowlist.
KNOWN_DATA_ERRORS: dict[tuple[str, str, int, str], dict[str, object]] = {
    ("MISSING", "art/31", 47, "2"): {
        "reason": "Sub-heading 'Right to Property' footnote (p47 fn2) at art/31 boundary not attached to art/31",
    },
    ("MISSING", "part/VI", 101, "1"): {
        "reason": "PART VI heading footnote (p101 fn1) missing from part/VI provenance",
    },
    ("EXTRA", "art/304/scl/a", 202, "1"): {
        "reason": "raw_footnote_text has stray printed page number '171' appended",
    },
    ("EXTRA", "art/332A", 223, "1"): {
        "reason": "raw_footnote_text has scrambled trailing line 'notified). (date yet to be'",
    },
    ("EXTRA", "art/332A/cl/1", 223, "1"): {
        "reason": "raw_footnote_text has scrambled trailing line 'notified). (date yet to be'",
    },
    ("EXTRA", "art/332A/cl/2", 223, "1"): {
        "reason": "raw_footnote_text has scrambled trailing line 'notified). (date yet to be'",
    },
    ("EXTRA", "art/332A/cl/3", 223, "1"): {
        "reason": "raw_footnote_text has scrambled trailing line 'notified). (date yet to be'",
    },
    ("EXTRA", "art/366/cl/25", 257, "4"): {
        "reason": "p257 fn4 ('Cl. (29A) ins. by...') attached to art/366/cl/25 outside unit range",
    },
    ("EXTRA", "art/370", 262, "1"): {
        "reason": "raw_footnote_text includes separate '*' footnote ('*Now \"Governor\".')",
    },
}


def _squash_alnum(s: str) -> str:
    return re.sub(r"[^a-z0-9]", "", s.lower())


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


def _extract_page_body_marked(
    doc: pymupdf.Document,
    page_num: int,
    cache: dict[int, str],
    fn_texts: dict[tuple[int, str], str] | None = None,
) -> str:
    """Extract body text of a 1-based PDF page with ⟪mk:X⟫ inline marker tags.

    Ignores running headers/footers and footnote blocks at the bottom of the page.
    Optionally populates fn_texts[(page_num, marker)] from the footnote area.
    """
    if page_num in cache:
        return cache[page_num]
    if page_num < 1 or page_num > len(doc):
        cache[page_num] = ""
        return ""
    page = doc[page_num - 1]
    lines: list[tuple[float, float, float, float, list[dict], str]] = []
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
            min_sz = min(nonspace_sizes) if nonspace_sizes else 0.0
            lines.append((round(y0, 1), round(x0, 1), sz, min_sz, spans, t))

    # Cluster lines whose y0 differs by <= 4.0 pt (superscripts sit 1-3pt above baseline).
    lines.sort(key=lambda item: (item[0], item[1]))
    clustered: list[list[tuple[float, float, float, float, list[dict], str]]] = []
    for item in lines:
        if clustered and abs(item[0] - clustered[-1][0][0]) <= 4.0:
            clustered[-1].append(item)
        else:
            clustered.append([item])
    ordered_lines: list[tuple[float, float, float, float, list[dict], str]] = []
    for grp in clustered:
        grp.sort(key=lambda item: item[1])
        ordered_lines.extend(grp)
    lines = ordered_lines

    # Find footnote block start y0: prefer full-width horizontal separator rule above small-font notes.
    fn_rule_y: float | None = None
    for d in page.get_drawings():
        r = d["rect"]
        if r.height <= 3.0 and r.width >= 400.0 and r.y0 > 300:
            has_fn_below = any(
                r.y0 - 2 <= ly0 <= r.y0 + 25 and lsz < 13.5
                and re.match(r"^\s*(?:\d+[\.\s]|[\*\uf02a])", lt)
                for ly0, _lx0, lsz, _lmin_sz, _lspans, lt in lines
            )
            if has_fn_below and (fn_rule_y is None or r.y0 < fn_rule_y):
                fn_rule_y = r.y0

    fn_start_y: float | None = fn_rule_y
    if fn_start_y is None:
        for y0, _x0, _sz, min_sz, _spans, t in lines:
            if y0 > 440 and min_sz < 13.5 and re.match(r"^\s*\d+\.\s+", t):
                fn_start_y = y0
                break
    if fn_start_y is None:
        for y0, _x0, _sz, min_sz, _spans, _t in lines:
            if y0 > 500 and min_sz < 13.5:
                fn_start_y = y0
                break

    if fn_texts is not None and fn_start_y is not None:
        cur_mk: str | None = None
        cur_parts: list[str] = []
        fn_kw_pat = re.compile(
            r"^\s*(\d+)\s+((?:Ins\.|Subs\.|Omitted|The\b|For\b|Cl\.|Cls\.|Art\.|Arts\.|"
            r"Paragraph|Entry|Entries|See\b|In\b|Now\b|Sub-clause|Proviso|Explanation|"
            r"Bracket|Certain|Added|Section|Schedule|First|Second|Third|Fourth|Fifth|"
            r"Sixth|Seventh|Eighth|Ninth|Tenth|Eleventh|Twelfth).*)"
        )
        for y0, x0, _sz, min_sz, _spans, t in lines:
            if y0 < fn_start_y - 1:
                continue
            if y0 > 725 and x0 > 200 and re.fullmatch(r"\d+", t.strip()):
                continue
            t_norm = t.replace("\uf02a", "*")
            m_fn = re.match(r"^\s*(\d+)\.\s*(.*)", t_norm)
            if not m_fn:
                m_fn = fn_kw_pat.match(t_norm)
            if not m_fn:
                m_fn = re.match(r"^\s*(\*+)\s*(.*)", t_norm)
            if m_fn and min_sz < 13.5:
                if cur_mk is not None:
                    fn_texts[(page_num, cur_mk)] = " ".join(cur_parts)
                cur_mk = m_fn.group(1)
                cur_parts = [m_fn.group(2).strip()]
            elif cur_mk is not None:
                cur_parts.append(t_norm.strip())
        if cur_mk is not None:
            fn_texts[(page_num, cur_mk)] = " ".join(cur_parts)

    def _render_spans(sp_list: list[dict]) -> str:
        parts: list[str] = []
        for sp in sp_list:
            st = sp["text"]
            if sp["size"] < 11.5 and st.strip():
                m_mk = re.match(r"^(\s*)(\d+)(\*+)(\s*)$", st)
                if m_mk:
                    parts.append(f"{m_mk.group(1)}⟪mk:{m_mk.group(2)}⟫{m_mk.group(3)}{m_mk.group(4)}")
                    continue
                m_mk2 = re.match(r"^(\s*)(\d+)(\s*)$", st)
                if m_mk2:
                    parts.append(f"{m_mk2.group(1)}⟪mk:{m_mk2.group(2)}⟫{m_mk2.group(3)}")
                    continue
                m_star = re.match(r"^(\s*)([\*\uf02a]+)(\s*)$", st)
                if m_star:
                    stars = m_star.group(2).replace("\uf02a", "*")
                    parts.append(f"{m_star.group(1)}⟪mk:{stars}⟫{m_star.group(3)}")
                    continue
            parts.append(st)
        return "".join(parts)

    if 284 <= page_num <= 293:
        # First Schedule is a 2-column table (Name x0 < 185, Territories x0 >= 185).
        rows: list[tuple[list[str], list[str]]] = []
        for grp in clustered:
            grp_text = "".join("".join(sp["text"] for sp in it[4]) for it in grp)
            grp_y0 = grp[0][0]
            if _is_header_or_footer(grp_text, grp_y0):
                continue
            if fn_start_y is not None and grp_y0 >= fn_start_y - 1:
                continue
            all_spans = [sp for it in grp for sp in it[4]]
            left_s = _render_spans([sp for sp in all_spans if sp["bbox"][0] < 185]).strip()
            right_s = _render_spans([sp for sp in all_spans if sp["bbox"][0] >= 185]).strip()
            is_new_row = bool(
                left_s
                and re.match(
                    r"^(?:(?:⟪mk:[^⟫]+⟫|\[\s*)\s*)*(?:\d+\.|\*+|Name\b|FIRST\b|I\.|II\.|\[Articles)",
                    left_s,
                )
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
    for y0, _x0, _sz, _min_sz, spans, t in lines:
        if _is_header_or_footer(t, y0):
            continue
        if fn_start_y is not None and y0 >= fn_start_y - 1:
            continue
        out_lines.append(_render_spans(spans))

    body = "\n".join(out_lines)
    cache[page_num] = body
    return body


@dataclass(frozen=True)
class PdfIndex:
    """Precomputed PDF body text, normalised alnum index, and closed bracket spans."""

    clean_sq: str
    page_sq: dict[int, tuple[int, int]]
    bracket_spans: dict[tuple[int, str], list[tuple[int, int]]]
    unclosed_markers: list[tuple[int, str]]
    unclosed_positions: dict[tuple[int, str], list[int]]
    unclosed_ranges: dict[tuple[int, str], list[tuple[int, int]]]
    non_bracket_positions: dict[tuple[int, str], list[int]]
    fn_texts: dict[tuple[int, str], str]
    sq_contexts: dict[int, str]


def build_pdf_index(doc: pymupdf.Document, max_extra_pages: int = 20) -> PdfIndex:
    """Extract PDF body (pages 33..381), build alnum index, and find all N[...] spans."""
    cache: dict[int, str] = {}
    fn_texts: dict[tuple[int, str], str] = {}
    marked_parts: list[str] = []
    page_ranges: dict[int, tuple[int, int]] = {}
    offset = 0
    for p in range(BODY_START_PAGE, BODY_END_PAGE + 1):
        t = _extract_page_body_marked(doc, p, cache, fn_texts)
        if marked_parts:
            marked_parts.append("\n")
            offset += 1
        start = offset
        marked_parts.append(t)
        offset += len(t)
        page_ranges[p] = (start, offset)
    marked_doc = "".join(marked_parts)

    sq_chars: list[str] = []
    m2sq = [0] * (len(marked_doc) + 1)
    i = 0
    n = len(marked_doc)
    while i < n:
        m2sq[i] = len(sq_chars)
        if marked_doc.startswith("⟪mk:", i):
            end_tag = marked_doc.find("⟫", i)
            if end_tag != -1:
                for k in range(i, end_tag + 1):
                    m2sq[k] = len(sq_chars)
                i = end_tag + 1
                continue
        ch = marked_doc[i].lower()
        if ("a" <= ch <= "z") or ("0" <= ch <= "9"):
            sq_chars.append(ch)
        i += 1
    m2sq[n] = len(sq_chars)
    clean_sq = "".join(sq_chars)
    page_sq = {p: (m2sq[s], m2sq[e]) for p, (s, e) in page_ranges.items()}

    page_starts = [page_ranges[p][0] for p in range(BODY_START_PAGE, BODY_END_PAGE + 1)]

    def page_of(off: int) -> int:
        idx = bisect.bisect_right(page_starts, off) - 1
        return BODY_START_PAGE + max(0, idx)

    bracket_spans: dict[tuple[int, str], list[tuple[int, int]]] = defaultdict(list)
    unclosed_markers: list[tuple[int, str]] = []
    unclosed_positions: dict[tuple[int, str], list[int]] = defaultdict(list)
    unclosed_ranges: dict[tuple[int, str], list[tuple[int, int]]] = defaultdict(list)
    non_bracket_positions: dict[tuple[int, str], list[int]] = defaultdict(list)
    sq_contexts: dict[int, str] = {}
    for m in re.finditer(r"⟪mk:([^⟫]+)⟫\s*\[", marked_doc):
        mk = m.group(1)
        pg = page_of(m.start())
        depth = 1
        k = m.end()
        max_off = page_ranges[min(BODY_END_PAGE, pg + max_extra_pages)][1]
        while k < max_off:
            ch = marked_doc[k]
            if ch == "[":
                depth += 1
            elif ch == "]":
                depth -= 1
                if depth == 0:
                    break
            k += 1
        sq_start = m2sq[m.end()]
        if sq_start not in sq_contexts:
            raw_ctx = re.sub(r"⟪mk:[^⟫]+⟫", "", marked_doc[max(0, m.start() - 10) : min(n, m.start() + 120)])
            sq_contexts[sq_start] = re.sub(r"\s+", " ", raw_ctx).strip()[:80]
        if depth == 0:
            bracket_spans[(pg, mk)].append((sq_start, m2sq[k]))
        else:
            unclosed_markers.append((pg, mk))
            unclosed_positions[(pg, mk)].append(sq_start)
            unclosed_ranges[(pg, mk)].append((sq_start, m2sq[max_off]))

    for m in re.finditer(r"⟪mk:([^⟫]+)⟫(?!\s*\[)", marked_doc):
        mk = m.group(1)
        pg = page_of(m.start())
        if (pg, mk) in fn_texts:
            sq_pos = m2sq[m.end()]
            if sq_pos not in sq_contexts:
                raw_ctx = re.sub(r"⟪mk:[^⟫]+⟫", "", marked_doc[max(0, m.start() - 10) : min(n, m.start() + 120)])
                sq_contexts[sq_pos] = re.sub(r"\s+", " ", raw_ctx).strip()[:80]
            non_bracket_positions[(pg, mk)].append(sq_pos)

    return PdfIndex(
        clean_sq=clean_sq,
        page_sq=page_sq,
        bracket_spans=dict(bracket_spans),
        unclosed_markers=unclosed_markers,
        unclosed_positions=dict(unclosed_positions),
        unclosed_ranges=dict(unclosed_ranges),
        non_bracket_positions=dict(non_bracket_positions),
        fn_texts=fn_texts,
        sq_contexts=sq_contexts,
    )


def _parse_unit_num_key(raw: str) -> tuple:
    """Parse a unit number ('20', '20A', '12AA', 'ba') into a comparable sort key."""
    s = raw.strip().strip("()").upper()
    m = re.match(r"^(\d+)([A-Z]*)$", s)
    if m:
        return (0, int(m.group(1)), m.group(2))
    return (1, 0, s)


def _extract_fn_unit_constraints(fn_text: str) -> dict[str, list[tuple]]:
    """Extract explicit unit-range or unit-list constraints from PDF footnote text."""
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


def _footnote_allows_unit_range(fn_text: str, unit_id: str) -> bool:
    """Return True if unit_id is within any explicit unit-range constraint in fn_text."""
    parts = unit_id.split("/")
    if len(parts) < 4:
        return True
    constraints = _extract_fn_unit_constraints(fn_text)
    if not constraints:
        return True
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


def _collect_ast_nodes(
    ast: dict,
) -> tuple[dict[str, dict], dict[str, str | None], dict[str, tuple[int, int]]]:
    """Return (nodes_by_id, parent_by_id, top_pages_by_id) from constitution_ast.json."""
    nodes: dict[str, dict] = {}
    parents: dict[str, str | None] = {}
    top_pages: dict[str, tuple[int, int]] = {}

    def _add(nid: str, text: str, fns: list[dict], parent_id: str | None) -> None:
        nodes[nid] = {"id": nid, "text": text, "footnotes": list(fns)}
        parents[nid] = parent_id

    for a in ast["articles"]:
        aid = a["id"]
        top_pages[aid] = (a["page_start"], a["page_end"])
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
        top_pages[sid] = (284, BODY_END_PAGE)
        _add(sid, s.get("operative_text", ""), s.get("own_footnotes", []), None)
        for u in s.get("units", []):
            _add(u["id"], u.get("text", ""), u.get("footnotes", []), sid)

    return nodes, parents, top_pages


def locate_nodes(
    nodes: dict[str, dict],
    parents: dict[str, str | None],
    top_pages: dict[str, tuple[int, int]],
    pdf_idx: PdfIndex,
) -> dict[str, tuple[int, int]]:
    """Locate each node's full text in clean_sq using first & last ~40 alnum chars.

    Top-level nodes are located within their article/schedule page range; child nodes
    are located within their parent's located range so identical clauses in adjacent
    articles cannot cross-match.
    """
    located: dict[str, tuple[int, int]] = {}
    clean_sq = pdf_idx.clean_sq

    def _find_in_range(sq: str, lo: int, hi: int) -> tuple[int, int] | None:
        if len(sq) <= PROBE_LEN:
            pos = clean_sq.find(sq, lo, hi)
            if pos != -1:
                return (pos, pos + len(sq))
            return None
        head = sq[:PROBE_LEN]
        tail = sq[-PROBE_LEN:]
        hpos = clean_sq.find(head, lo, hi)
        if hpos == -1:
            return None
        target_end = hpos + len(sq)
        best_tpos: int | None = None
        best_dist: int | None = None
        cur = hpos
        while True:
            tpos = clean_sq.find(tail, cur, hi)
            if tpos == -1:
                break
            dist = abs((tpos + len(tail)) - target_end)
            if best_dist is None or dist < best_dist:
                best_dist = dist
                best_tpos = tpos
            cur = tpos + 1
        if best_tpos is not None:
            return (hpos, best_tpos + len(tail))
        return None

    # Order nodes by depth (number of '/' segments) so parents are located before children.
    ordered_ids = sorted(nodes.keys(), key=lambda nid: (nid.count("/"), nid))
    for nid in ordered_ids:
        sq = _squash_alnum(nodes[nid]["text"])
        pid = parents.get(nid)
        if pid is not None and pid in located:
            lo, hi = located[pid]
        elif pid is None:
            p0, p1 = top_pages.get(nid, (BODY_START_PAGE, BODY_END_PAGE))
            lo = pdf_idx.page_sq[max(BODY_START_PAGE, p0 - 1)][0]
            hi = pdf_idx.page_sq[min(BODY_END_PAGE, p1 + 1)][1]
        else:
            tid = "/".join(nid.split("/")[:2])
            p0, p1 = top_pages.get(tid, (BODY_START_PAGE, BODY_END_PAGE))
            lo = pdf_idx.page_sq[max(BODY_START_PAGE, p0 - 1)][0]
            hi = pdf_idx.page_sq[min(BODY_END_PAGE, p1 + 1)][1]
        if len(sq) < MIN_LOCATE_ALNUM:
            if len(sq) >= 4 and clean_sq.count(sq, lo, hi) == 1:
                pos = clean_sq.find(sq, lo, hi)
                located[nid] = (pos, pos + len(sq))
            continue
        span = _find_in_range(sq, lo, hi)
        if span is not None:
            located[nid] = span
    return located


def _collect_part_context(
    ast: dict,
    pdf_idx: PdfIndex,
) -> tuple[dict[str, tuple[int, int]], dict[str, set[str]], dict[str, set[tuple[int, str]]], dict[str, str]]:
    """Locate Part headings and map Part -> article IDs, footnotes, and next schedule unit."""
    part_arts: dict[str, set[str]] = defaultdict(set)
    for a in ast["articles"]:
        if a.get("part"):
            part_arts[a["part"]].add(a["id"])
    part_fns = {
        p["id"]: {(f["page"], f["marker"]) for f in p.get("provenance", [])}
        for p in ast.get("parts", [])
    }
    part_located: dict[str, tuple[int, int]] = {}
    for p in ast.get("parts", []):
        pid = p["id"]
        pg = p.get("page", BODY_START_PAGE)
        lo = pdf_idx.page_sq[max(BODY_START_PAGE, pg - 1)][0]
        hi = pdf_idx.page_sq[min(BODY_END_PAGE, pg + 1)][1]
        sq = _squash_alnum(f"PART {p['part']} {p['title']}")
        pos = pdf_idx.clean_sq.find(sq, lo, hi)
        if pos != -1:
            part_located[pid] = (pos, pos + len(sq))

    next_sched_unit: dict[str, str] = {}
    for s in ast["schedules"]:
        if s["id"] in ("sch/2", "sch/6"):
            units = s.get("units", [])
            for idx in range(len(units) - 1):
                next_sched_unit[units[idx]["id"]] = units[idx + 1]["id"]

    return part_located, dict(part_arts), part_fns, next_sched_unit


def check_footnotes(
    nodes: dict[str, dict],
    parents: dict[str, str | None],
    located: dict[str, tuple[int, int]],
    pdf_idx: PdfIndex,
    part_located: dict[str, tuple[int, int]] | None = None,
    part_arts: dict[str, set[str]] | None = None,
    part_fns: dict[str, set[tuple[int, str]]] | None = None,
    next_sched_unit: dict[str, str] | None = None,
    backward_stats: dict[str, object] | None = None,
) -> tuple[list[str], list[str]]:
    """Bidirectional check between PDF bracket/non-bracket footnotes and AST node footnotes.

    Mirrors parse_constitution_ast.py's bracket/footnote-sharing policy and
    explicit unit-range constraints from the PDF's own footnote text.
    Returns (missing_violations, extra_violations).
    """
    node_fn_keys: dict[str, set[tuple[int, str]]] = {
        nid: {(f["page"], f["marker"]) for f in nd["footnotes"]}
        for nid, nd in nodes.items()
    }
    children: dict[str, list[str]] = defaultdict(list)
    for nid, pid in parents.items():
        if pid is not None:
            children[pid].append(nid)

    def _ext_ne(nid: str) -> int:
        ne = located[nid][1]
        if next_sched_unit and nid in next_sched_unit:
            nxt = next_sched_unit[nid]
            if nxt in located and located[nxt][0] > ne:
                return located[nxt][0]
        return ne

    unlocated_holders: dict[tuple[str, int, str], list[str]] = defaultdict(list)
    for nid, fkeys in node_fn_keys.items():
        if nid not in located:
            tid = "/".join(nid.split("/")[:2])
            for pg, mk in fkeys:
                unlocated_holders[(tid, pg, mk)].append(nid)

    # Forward: every node whose located text lies inside a bracket span must carry (pg, mk),
    # unless an enclosing Part/parent/sibling-proviso already owns it or fn_text restricts units.
    missing: list[str] = []
    for (pg, mk), sp_list in sorted(pdf_idx.bracket_spans.items()):
        fn_text = pdf_idx.fn_texts.get((pg, mk)) or (
            pdf_idx.fn_texts.get((pg, mk.rstrip("*")), "") if mk.rstrip("*") else ""
        )
        for sq_s, sq_e in sp_list:
            if sq_e <= sq_s:
                continue
            covered_arts: set[str] = set()
            if part_located and part_arts and part_fns:
                for pid, (ps, pe) in part_located.items():
                    if sq_s <= ps and pe <= sq_e:
                        covered_arts |= part_arts.get(pid, set())
                        if (pg, mk) not in part_fns.get(pid, set()):
                            missing.append(f"MISSING {pid}: inside p{pg} fn{mk} span")

            inside = [nid for nid, (ns, ne) in located.items() if sq_s <= ns and ne <= sq_e]
            inside_set = set(inside)
            owners_enclosing = [
                eid
                for eid, (es, ee) in located.items()
                if es <= sq_s and sq_e <= ee and (pg, mk) in node_fn_keys[eid]
            ]

            for nid in sorted(inside):
                art_id = "/".join(nid.split("/")[:2])
                if art_id in covered_arts:
                    continue
                ns, ne = located[nid]
                anc = parents.get(nid)
                has_anc_inside = False
                while anc is not None:
                    if anc in inside_set:
                        has_anc_inside = True
                        break
                    anc = parents.get(anc)
                if has_anc_inside:
                    continue
                if any(
                    eid != nid and located[eid][0] <= ns and ne <= located[eid][1]
                    for eid in owners_enclosing
                ):
                    continue
                if fn_text and not _footnote_allows_unit_range(fn_text, nid):
                    continue
                if (pg, mk) not in node_fn_keys[nid]:
                    missing.append(f"MISSING {nid}: inside p{pg} fn{mk} span")

    # Forward for non-bracket markers (star markers and plain superscripts without "[").
    for (pg, mk), pos_list in sorted(pdf_idx.non_bracket_positions.items()):
        if (pg, mk) in pdf_idx.bracket_spans:
            continue
        fn_text = pdf_idx.fn_texts.get((pg, mk), "")
        for pos in pos_list:
            if part_located and part_fns:
                matched_part = False
                for pid, (ps, pe) in part_located.items():
                    if ps - 10 <= pos <= pe + 10:
                        matched_part = True
                        if (pg, mk) not in part_fns.get(pid, set()):
                            missing.append(f"MISSING {pid}: at p{pg} fn{mk} marker")
                        break
                if matched_part:
                    continue
            covering = [
                nid for nid, (ns, _ne) in located.items() if ns <= pos <= _ext_ne(nid)
            ]
            if not covering:
                continue
            inner = min(covering, key=lambda nid: (located[nid][1] - located[nid][0], -nid.count("/")))
            if any((pg, mk) in node_fn_keys[cid] for cid in covering):
                continue
            tid = "/".join(inner.split("/")[:2])
            if (tid, pg, mk) in unlocated_holders:
                continue
            if fn_text and not _footnote_allows_unit_range(fn_text, inner):
                continue
            missing.append(f"MISSING {inner}: at p{pg} fn{mk} marker")

    # Backward: check every node-held footnote for text match, unit-range, and PDF span/marker position.
    extra: list[str] = []
    total_held = 0
    checked_backward = 0
    unchecked_notes: list[dict[str, object]] = []

    for nid, nd in sorted(nodes.items()):
        for f in nd["footnotes"]:
            total_held += 1
            pg, mk = f["page"], f["marker"]
            fn_text = pdf_idx.fn_texts.get((pg, mk))
            if fn_text is not None:
                raw_t = f.get("raw_footnote_text", "")
                if _squash_alnum(raw_t) != _squash_alnum(fn_text):
                    extra.append(f"EXTRA {nid}: carries p{pg} fn{mk} text mismatch")
            if fn_text and not _footnote_allows_unit_range(fn_text, nid):
                extra.append(f"EXTRA {nid}: carries p{pg} fn{mk} outside footnote unit range")
                checked_backward += 1
                continue
            if nid not in located:
                unchecked_notes.append(
                    {"node_id": nid, "page": pg, "marker": mk, "reason": "node unlocated"}
                )
                continue
            ns, _ne = located[nid]
            ext_ne = _ext_ne(nid)
            sp_list = pdf_idx.bracket_spans.get((pg, mk))
            unclosed_pos = pdf_idx.unclosed_positions.get((pg, mk), [])
            unclosed_rng = pdf_idx.unclosed_ranges.get((pg, mk), [])
            nb_pos = pdf_idx.non_bracket_positions.get((pg, mk), [])
            if sp_list or unclosed_pos:
                checked_backward += 1
                in_span = bool(sp_list and any(sq_s <= ns and ext_ne <= sq_e for sq_s, sq_e in sp_list))
                if in_span:
                    continue
                starts_in_span = bool(
                    sp_list and any(sq_s <= ns < sq_e for sq_s, sq_e in sp_list if sq_e > sq_s)
                )
                if starts_in_span:
                    continue
                in_unclosed = any(ns <= pos <= ext_ne for pos in unclosed_pos) or any(
                    us <= ns and ext_ne <= ue for us, ue in unclosed_rng
                )
                if in_unclosed:
                    continue
                local_in_nid = False
                for sq_s, sq_e in sp_list or []:
                    if sq_e > sq_s:
                        enclosed = ns <= sq_s and sq_e <= ext_ne
                        child_has = any(
                            cid in located and located[cid][0] <= sq_s and sq_e <= located[cid][1]
                            for cid in children[nid]
                        )
                    else:
                        enclosed = ns <= sq_s <= ext_ne
                        child_has = any(
                            cid in located and located[cid][0] < sq_s < located[cid][1]
                            for cid in children[nid]
                        )
                    if enclosed and not child_has:
                        local_in_nid = True
                        break
                if not local_in_nid:
                    extra.append(f"EXTRA {nid}: carries p{pg} fn{mk} outside PDF span")
            elif nb_pos:
                checked_backward += 1
                at_self = any(ns - 20 <= pos <= ext_ne + 20 for pos in nb_pos)
                if not at_self:
                    anc = parents.get(nid)
                    at_anc = False
                    while anc is not None:
                        if anc in located and (pg, mk) in node_fn_keys[anc]:
                            ans, _ane = located[anc]
                            aext = _ext_ne(anc)
                            if any(ans - 20 <= pos <= aext + 20 for pos in nb_pos):
                                at_anc = True
                                break
                        anc = parents.get(anc)
                    if not at_anc:
                        extra.append(f"EXTRA {nid}: carries p{pg} fn{mk} outside PDF marker position")
            else:
                unchecked_notes.append(
                    {"node_id": nid, "page": pg, "marker": mk, "reason": "no PDF marker on page"}
                )

    if backward_stats is not None:
        backward_stats["total_node_held_notes"] = total_held
        backward_stats["checked_backward"] = checked_backward
        backward_stats["unchecked_backward"] = unchecked_notes

    return missing, extra


def run_seeded_controls(
    nodes: dict[str, dict],
    parents: dict[str, str | None],
    located: dict[str, tuple[int, int]],
    pdf_idx: PdfIndex,
    part_located: dict[str, tuple[int, int]] | None = None,
    part_arts: dict[str, set[str]] | None = None,
    part_fns: dict[str, set[tuple[int, str]]] | None = None,
    next_sched_unit: dict[str, str] | None = None,
    seed: int = 20261210,
) -> tuple[int, int]:
    """Run 30 seeded negative controls (10 drop, 10 add, 10 move-to-sibling)."""
    rng = random.Random(seed)
    children: dict[str, list[str]] = defaultdict(list)
    for nid, pid in parents.items():
        if pid is not None:
            children[pid].append(nid)

    fn_proto: dict[tuple[int, str], dict] = {}
    for nd in nodes.values():
        for f in nd["footnotes"]:
            fn_proto[(f["page"], f["marker"])] = f

    node_fn_keys: dict[str, set[tuple[int, str]]] = {
        nid: {(f["page"], f["marker"]) for f in nd["footnotes"]}
        for nid, nd in nodes.items()
    }

    # Collect valid (pg, mk, nid) pairs where nid is expected by Forward check and carries (pg, mk).
    inside_carrying: list[tuple[int, str, str]] = []
    for (pg, mk), sp_list in sorted(pdf_idx.bracket_spans.items()):
        if (pg, mk) not in fn_proto:
            continue
        fn_text = pdf_idx.fn_texts.get((pg, mk)) or pdf_idx.fn_texts.get((pg, mk.rstrip("*")), "")
        for sq_s, sq_e in sp_list:
            if sq_e <= sq_s:
                continue
            covered_arts: set[str] = set()
            if part_located and part_arts:
                for pid, (ps, pe) in part_located.items():
                    if sq_s <= ps and pe <= sq_e:
                        covered_arts |= part_arts.get(pid, set())
            inside = [nid for nid, (ns, ne) in located.items() if sq_s <= ns and ne <= sq_e]
            inside_set = set(inside)
            owners_enclosing = [
                eid
                for eid, (es, ee) in located.items()
                if es <= sq_s and sq_e <= ee and (pg, mk) in node_fn_keys[eid]
            ]
            for nid in inside:
                if "/".join(nid.split("/")[:2]) in covered_arts:
                    continue
                ns, ne = located[nid]
                anc = parents.get(nid)
                has_anc = False
                while anc is not None:
                    if anc in inside_set:
                        has_anc = True
                        break
                    anc = parents.get(anc)
                if has_anc:
                    continue
                if any(
                    eid != nid and located[eid][0] <= ns and ne <= located[eid][1]
                    for eid in owners_enclosing
                ):
                    continue
                if fn_text and not _footnote_allows_unit_range(fn_text, nid):
                    continue
                if (pg, mk) in node_fn_keys[nid]:
                    inside_carrying.append((pg, mk, nid))

    rng.shuffle(inside_carrying)
    flagged = 0
    total = 0

    # 1. Drop a note from a node inside the span (10 controls).
    for pg, mk, nid in inside_carrying[:10]:
        total += 1
        test_nodes = copy.deepcopy(nodes)
        test_nodes[nid]["footnotes"] = [
            f for f in test_nodes[nid]["footnotes"] if (f["page"], f["marker"]) != (pg, mk)
        ]
        missing, _ = check_footnotes(
            test_nodes, parents, located, pdf_idx, part_located, part_arts, part_fns, next_sched_unit
        )
        if any(f"MISSING {nid}: inside p{pg} fn{mk}" in m for m in missing):
            flagged += 1

    # 2. Add a note to a node outside its span (10 controls).
    all_located_ids = sorted(nid for nid in located if parents.get(nid) is not None)
    bracket_keys = sorted(k for k in pdf_idx.bracket_spans if k in fn_proto)
    added = 0
    attempts = 0
    while added < 10 and attempts < 500:
        attempts += 1
        pg, mk = rng.choice(bracket_keys)
        nid = rng.choice(all_located_ids)
        if any((f["page"], f["marker"]) == (pg, mk) for f in nodes[nid]["footnotes"]):
            continue
        ns, ne = located[nid]
        sp_list = pdf_idx.bracket_spans[(pg, mk)]
        if any((sq_s <= ns and ne <= sq_e) or (ns <= sq_s and sq_e <= ne) for sq_s, sq_e in sp_list):
            continue
        if any(sq_s <= ns < sq_e for sq_s, sq_e in sp_list if sq_e > sq_s):
            continue
        added += 1
        total += 1
        test_nodes = copy.deepcopy(nodes)
        test_nodes[nid]["footnotes"].append(fn_proto[(pg, mk)])
        _, extra = check_footnotes(
            test_nodes, parents, located, pdf_idx, part_located, part_arts, part_fns, next_sched_unit
        )
        if any(f"EXTRA {nid}: carries p{pg} fn{mk}" in e for e in extra):
            flagged += 1

    # 3. Move a note from a node inside the span to a sibling outside the span (10 controls).
    moved = 0
    for pg, mk, src_nid in inside_carrying[10:]:
        if moved >= 10:
            break
        pid = parents.get(src_nid)
        if not pid:
            continue
        sp_list = pdf_idx.bracket_spans[(pg, mk)]
        sibs = [
            s
            for s in children[pid]
            if s != src_nid
            and s in located
            and not any((f["page"], f["marker"]) == (pg, mk) for f in nodes[s]["footnotes"])
            and not any(
                (sq_s <= located[s][0] and located[s][1] <= sq_e)
                or (located[s][0] <= sq_s and sq_e <= located[s][1])
                or (sq_e > sq_s and sq_s <= located[s][0] < sq_e)
                for sq_s, sq_e in sp_list
            )
        ]
        if not sibs:
            continue
        dst_nid = sibs[0]
        moved += 1
        total += 1
        test_nodes = copy.deepcopy(nodes)
        test_nodes[src_nid]["footnotes"] = [
            f for f in test_nodes[src_nid]["footnotes"] if (f["page"], f["marker"]) != (pg, mk)
        ]
        test_nodes[dst_nid]["footnotes"].append(fn_proto[(pg, mk)])
        missing, extra = check_footnotes(
            test_nodes, parents, located, pdf_idx, part_located, part_arts, part_fns, next_sched_unit
        )
        src_flagged = any(f"MISSING {src_nid}: inside p{pg} fn{mk}" in m for m in missing)
        dst_flagged = any(f"EXTRA {dst_nid}: carries p{pg} fn{mk}" in e for e in extra)
        if src_flagged and dst_flagged:
            flagged += 1

    # 4. Star note moved to another article (10 controls).
    star_carrying = [
        (f["page"], f["marker"], nid)
        for nid in sorted(located)
        for f in nodes[nid]["footnotes"]
        if "*" in f["marker"]
        and (f["page"], f["marker"]) in pdf_idx.non_bracket_positions
        and (f["page"], f["marker"]) not in pdf_idx.bracket_spans
    ]
    rng.shuffle(star_carrying)
    star_moved = 0
    for pg, mk, src_nid in star_carrying:
        if star_moved >= 10:
            break
        src_top = "/".join(src_nid.split("/")[:2])
        nb_pos = pdf_idx.non_bracket_positions[(pg, mk)]
        dst_cands = [
            d
            for d in all_located_ids
            if "/".join(d.split("/")[:2]) != src_top
            and (pg, mk) not in node_fn_keys[d]
            and not any(located[d][0] - 20 <= pos <= located[d][1] + 20 for pos in nb_pos)
        ]
        if not dst_cands:
            continue
        dst_nid = rng.choice(dst_cands)
        star_moved += 1
        total += 1
        test_nodes = copy.deepcopy(nodes)
        test_nodes[src_nid]["footnotes"] = [
            f for f in test_nodes[src_nid]["footnotes"] if (f["page"], f["marker"]) != (pg, mk)
        ]
        test_nodes[dst_nid]["footnotes"].append(fn_proto[(pg, mk)])
        missing, extra = check_footnotes(
            test_nodes, parents, located, pdf_idx, part_located, part_arts, part_fns, next_sched_unit
        )
        dst_flagged = any(f"EXTRA {dst_nid}: carries p{pg} fn{mk}" in e for e in extra)
        if dst_flagged:
            flagged += 1

    # 5. Range note put on an out-of-range unit inside the span (10 controls).
    range_cands: list[tuple[int, str, str]] = []
    for (pg, mk), sp_list in sorted(pdf_idx.bracket_spans.items()):
        if (pg, mk) not in fn_proto:
            continue
        fn_text = pdf_idx.fn_texts.get((pg, mk), "")
        if not fn_text or not _extract_fn_unit_constraints(fn_text):
            continue
        for sq_s, sq_e in sp_list:
            if sq_e <= sq_s:
                continue
            for nid, (ns, ne) in located.items():
                if sq_s <= ns and ne <= sq_e and (pg, mk) not in node_fn_keys[nid]:
                    if not _footnote_allows_unit_range(fn_text, nid):
                        range_cands.append((pg, mk, nid))
    rng.shuffle(range_cands)
    seen_range: set[tuple[int, str, str]] = set()
    range_added = 0
    for pg, mk, dst_nid in range_cands:
        if range_added >= 10:
            break
        if (pg, mk, dst_nid) in seen_range:
            continue
        seen_range.add((pg, mk, dst_nid))
        range_added += 1
        total += 1
        test_nodes = copy.deepcopy(nodes)
        test_nodes[dst_nid]["footnotes"].append(fn_proto[(pg, mk)])
        _, extra = check_footnotes(
            test_nodes, parents, located, pdf_idx, part_located, part_arts, part_fns, next_sched_unit
        )
        if any(f"EXTRA {dst_nid}: carries p{pg} fn{mk} outside footnote unit range" in e for e in extra):
            flagged += 1

    # 6. Note text swapped between two notes (10 controls).
    text_cands: list[tuple[str, int, str, str]] = []
    for nid in sorted(nodes):
        for f in nodes[nid]["footnotes"]:
            pg, mk = f["page"], f["marker"]
            pdf_t = pdf_idx.fn_texts.get((pg, mk))
            raw_t = f.get("raw_footnote_text", "")
            if pdf_t is not None and _squash_alnum(raw_t) == _squash_alnum(pdf_t):
                text_cands.append((nid, pg, mk, raw_t))
    rng.shuffle(text_cands)
    swapped = 0
    for idx in range(len(text_cands)):
        if swapped >= 10:
            break
        nid1, pg1, mk1, raw1 = text_cands[idx]
        other = next(
            (
                t
                for t in text_cands
                if _squash_alnum(t[3]) != _squash_alnum(raw1)
            ),
            None,
        )
        if other is None:
            continue
        swapped += 1
        total += 1
        test_nodes = copy.deepcopy(nodes)
        for f in test_nodes[nid1]["footnotes"]:
            if (f["page"], f["marker"]) == (pg1, mk1):
                f["raw_footnote_text"] = other[3]
                break
        _, extra = check_footnotes(
            test_nodes, parents, located, pdf_idx, part_located, part_arts, part_fns, next_sched_unit
        )
        if any(f"EXTRA {nid1}: carries p{pg1} fn{mk1} text mismatch" in e for e in extra):
            flagged += 1

    return flagged, total


def run_historical_control_bab909c(
    nodes: dict[str, dict],
    parents: dict[str, str | None],
    located: dict[str, tuple[int, int]],
    pdf_idx: PdfIndex,
    part_located: dict[str, tuple[int, int]] | None = None,
    part_arts: dict[str, set[str]] | None = None,
    part_fns: dict[str, set[tuple[int, str]]] | None = None,
    next_sched_unit: dict[str, str] | None = None,
) -> tuple[bool, list[str]]:
    """Rebuild art/352 footnote attachment from commit bab909c fixture and assert p239 fn4 loss on cls (4)-(8) is flagged."""
    old_art352_fns = json.loads(BAB909C_FIXTURE_PATH.read_text(encoding="utf-8"))

    test_nodes = copy.deepcopy(nodes)
    for nid in list(test_nodes):
        if nid == "art/352" or nid.startswith("art/352/"):
            if nid in old_art352_fns:
                test_nodes[nid]["footnotes"] = copy.deepcopy(old_art352_fns[nid])

    missing, _ = check_footnotes(
        test_nodes, parents, located, pdf_idx, part_located, part_arts, part_fns, next_sched_unit
    )
    expected = [f"art/352/cl/{c}" for c in ("4", "5", "6", "7", "8")]
    missed_clauses = [
        cid for cid in expected if any(f"MISSING {cid}: inside p239 fn4" in m for m in missing)
    ]
    return len(missed_clauses) == len(expected), missed_clauses


def _categorize_unlocated(nid: str, text: str) -> str:
    """Categorize why an AST node was not located in the PDF body."""
    sq = _squash_alnum(text)
    if len(sq) < MIN_LOCATE_ALNUM:
        return "too short"
    if nid.startswith("sch/1/") or nid.startswith("sch/4/"):
        return "table cell"
    if "Omitted" in text or "omitted" in text:
        return "text not in PDF body"
    return "other"


def _parse_violation(v: str) -> tuple[str, str, int, str]:
    """Parse 'MISSING <nid>: inside/at p<pg> fn<mk> ...' or 'EXTRA <nid>: carries p<pg> fn<mk> ...'."""
    m = re.match(r"^(MISSING|EXTRA)\s+(\S+):\s+(?:inside|carries|at)\s+p(\d+)\s+fn(\S+)", v)
    if not m:
        raise ValueError(f"Unrecognized violation format: {v}")
    return m.group(1), m.group(2), int(m.group(3)), m.group(4)


def _pdf_context_80(pdf_idx: PdfIndex, pg: int, mk: str, nid: str, located: dict[str, tuple[int, int]]) -> str:
    """Return 80 chars of PDF context for a violation."""
    sp_list = pdf_idx.bracket_spans.get((pg, mk), [])
    if sp_list:
        sq_s = sp_list[0][0]
        if sq_s in pdf_idx.sq_contexts:
            return pdf_idx.sq_contexts[sq_s]
        return pdf_idx.clean_sq[max(0, sq_s - 10) : sq_s + 70]
    if nid in located:
        ns, _ = located[nid]
        return pdf_idx.clean_sq[ns : ns + 80]
    return ""


def main() -> None:
    if not PDF_PATH.exists():
        print(f"FAIL: Official PDF not found at {PDF_PATH}", file=sys.stderr)
        sys.exit(1)
    if not AST_PATH.exists():
        print(f"FAIL: AST JSON not found at {AST_PATH}", file=sys.stderr)
        sys.exit(1)

    ast = json.loads(AST_PATH.read_text(encoding="utf-8"))
    nodes, parents, top_pages = _collect_ast_nodes(ast)

    doc = pymupdf.open(PDF_PATH)
    try:
        pdf_idx = build_pdf_index(doc)
    finally:
        doc.close()

    located = locate_nodes(nodes, parents, top_pages, pdf_idx)
    part_located, part_arts, part_fns, next_sched_unit = _collect_part_context(ast, pdf_idx)
    backward_stats: dict[str, object] = {}
    missing, extra = check_footnotes(
        nodes,
        parents,
        located,
        pdf_idx,
        part_located,
        part_arts,
        part_fns,
        next_sched_unit,
        backward_stats=backward_stats,
    )

    # Categorize unlocated nodes
    unlocated_counts: dict[str, int] = defaultdict(int)
    unlocated_records: list[dict[str, object]] = []
    for nid in sorted(nodes):
        if nid not in located:
            txt = nodes[nid]["text"]
            cat = _categorize_unlocated(nid, txt)
            unlocated_counts[cat] += 1
            unlocated_records.append(
                {
                    "node_id": nid,
                    "reason_category": cat,
                    "alnum_len": len(_squash_alnum(txt)),
                    "text_preview": txt[:80],
                }
            )

    # Triage violations against KNOWN_DATA_ERRORS
    real_data_errors: list[dict[str, object]] = []
    unexpected_violations: list[str] = []
    for v in missing + extra:
        key = _parse_violation(v)
        kind, nid, pg, mk = key
        if key in KNOWN_DATA_ERRORS:
            real_data_errors.append(
                {
                    "kind": kind,
                    "node_id": nid,
                    "page": pg,
                    "marker": mk,
                    "reason": KNOWN_DATA_ERRORS[key]["reason"],
                    "pdf_context": _pdf_context_80(pdf_idx, pg, mk, nid, located),
                }
            )
        else:
            unexpected_violations.append(v)

    triage_payload = {
        "summary": {
            "closed_pdf_bracket_markers": len(pdf_idx.bracket_spans),
            "unclosed_pdf_bracket_markers": len(pdf_idx.unclosed_markers),
            "located_nodes": len(located),
            "total_nodes": len(nodes),
            "unlocated_nodes": len(nodes) - len(located),
            "unlocated_by_reason": dict(sorted(unlocated_counts.items())),
            "missing_violations": len(missing),
            "extra_violations": len(extra),
            "real_data_errors": len(real_data_errors),
            "unexpected_violations": len(unexpected_violations),
            "backward_total_node_held_notes": backward_stats.get("total_node_held_notes", 0),
            "backward_checked": backward_stats.get("checked_backward", 0),
            "backward_unchecked": len(backward_stats.get("unchecked_backward", [])),
        },
        "real_data_errors": real_data_errors,
        "unexpected_violations": unexpected_violations,
        "backward_unchecked_notes": backward_stats.get("unchecked_backward", []),
        "unlocated": {
            "counts": dict(sorted(unlocated_counts.items())),
            "nodes": unlocated_records,
        },
    }
    TRIAGE_PATH.write_text(json.dumps(triage_payload, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")

    print(f"Closed PDF bracket markers: {len(pdf_idx.bracket_spans)}")
    print(f"Unclosed PDF bracket markers: {len(pdf_idx.unclosed_markers)}")
    print(f"Non-bracket PDF markers: {len(pdf_idx.non_bracket_positions)}")
    print(f"Located AST nodes: {len(located)}/{len(nodes)} (unlocated: {len(nodes) - len(located)}: {dict(sorted(unlocated_counts.items()))})")
    bw_total = backward_stats.get("total_node_held_notes", 0)
    bw_checked = backward_stats.get("checked_backward", 0)
    bw_unchecked = backward_stats.get("unchecked_backward", [])
    print(f"Node-held notes checked backward: {bw_checked}/{bw_total} (unchecked: {len(bw_unchecked)})")
    for u in bw_unchecked:
        print(f"  UNCHECKED_BACKWARD: {u['node_id']} p{u['page']} fn{u['marker']} ({u['reason']})")
    print(f"Triage summary: MISSING={len(missing)}, EXTRA={len(extra)}, known_real_data_errors={len(real_data_errors)}, unexpected={len(unexpected_violations)}")
    for err in real_data_errors:
        print(f"  REAL_DATA_ERROR [{err['kind']}] {err['node_id']} p{err['page']} fn{err['marker']} | ctx={err['pdf_context']!r}")
    for v in unexpected_violations:
        print(f"  UNEXPECTED_VIOLATION: {v}")

    flagged, total = run_seeded_controls(
        nodes, parents, located, pdf_idx, part_located, part_arts, part_fns, next_sched_unit
    )
    print(f"Seeded controls flagged: {flagged}/{total}")

    hist_ok, hist_clauses = run_historical_control_bab909c(
        nodes, parents, located, pdf_idx, part_located, part_arts, part_fns, next_sched_unit
    )
    print(f"Historical control (bab909c art/352 cls 4-8): {'PASS' if hist_ok else 'FAIL'} ({len(hist_clauses)}/5 flagged)")

    ok = True
    if flagged != total or total < 16:
        print(f"FAIL: Expected >=16 and all seeded controls flagged, got {flagged}/{total}", file=sys.stderr)
        ok = False
    if not hist_ok:
        print("FAIL: Historical control bab909c did not flag all of art/352 clauses (4)-(8)", file=sys.stderr)
        ok = False
    if unexpected_violations:
        print(f"FAIL: {len(unexpected_violations)} unexpected violation(s) not in KNOWN_DATA_ERRORS", file=sys.stderr)
        ok = False

    if not ok:
        sys.exit(1)
    print(f"PASS: Bracket footnotes verified ({len(real_data_errors)} known real data errors allowlisted; triage written to {TRIAGE_PATH.name}).")


if __name__ == "__main__":
    main()
