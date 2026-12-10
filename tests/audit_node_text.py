#!/usr/bin/env python3
"""
Node Text Fidelity Audit (SW-079).

For EVERY node with text in sources/normalized/constitution_ast.json, verifies:
  1. Full-text match against the official English PDF
     (sources/official/constitution_of_india_2026_en.pdf) within the node's page span,
     reusing tests/audit_quotes.py's PDF loading, normalisation, and levels (L0..L5).
  2. Sibling position ordering: each node's matched region starts at or after its
     previous sibling's matched region (no overlap or out-of-order swap).
  3. Full-length coverage: the gap between a node's matched end and the next sibling
     (or next article / page-span end) must not contain unconsumed body text.

Outputs sources/normalized/node_text_audit_report.json and gates on unexpected
unmatched nodes, position violations, or truncated matches.
"""

from __future__ import annotations

import json
import re
import sys
from pathlib import Path

_ROOT = Path(__file__).resolve().parent.parent
if str(_ROOT) not in sys.path:
    sys.path.insert(0, str(_ROOT))

from tests.audit_quotes import (
    EXPECTED_PDF_SHA256,
    LEVELS,
    NORM_DIR,
    PDF_PATH,
    _build_l5_corpus,
    _longest_prefix_in,
    _sha256_file,
    build_pdf_pages,
    build_prov_page_map,
    fold_unicode,
    norm_ws,
    squash_alnum,
    strip_markup,
)

# Explicit allowlist of nodes that cannot be matched under the PDF text/layout rules.
KNOWN_UNMATCHED: dict[str, str] = {
    "art/16": "Multi-page article container (pp. 39-40) with reordered line layout across footnote; all child clauses match",
    "art/238": "Omitted article heading not printed in body of 2026 PDF p. 142 (only Part VII heading and omission footnote appear)",
    "art/368": "Article container (pp. 259-260) where PyMuPDF y0 sorting orders title before '368.'; all child clauses match",
    "sch/1": "Multi-page two-column table container (First Schedule, pp. 284-294) with Name | Territories columns and >400-char footnotes",
    "sch/2": "Multi-page schedule container (Second Schedule, pp. 294-300) with page headers and footnote markers",
    "sch/2/part/B": "Omitted Part B heading not printed in body of 2026 PDF (only in footnote on p. 294)",
    "sch/4": "Two-column table container (Fourth Schedule, pp. 304-307) interleaving State and Seat Count columns",
    "sch/6": "Multi-page schedule container (Sixth Schedule, pp. 310-341) with >400-char footnote blocks",
    "sch/7": "Multi-page schedule container (Seventh Schedule, pp. 341-356) with page headers and footnote markers",
    "sch/9": "Multi-page schedule container (Ninth Schedule, pp. 358-376) with page headers and footnote blocks",
    "sch/10/para/3": "Omitted paragraph heading not printed in body of 2026 PDF",
    "app/I": "Multi-page Appendix I container (pp. 382-400) with six-column enclave tables and >400-char footnote blocks",
}


class PageSpanCache:
    """Cached normalized corpora for page spans."""

    def __init__(self, pdf_pages: dict[int, dict]) -> None:
        self.pdf_pages = pdf_pages
        self._cache: dict[tuple[int, ...], dict] = {}

    def get(self, pgs: list[int]) -> dict:
        key = tuple(pgs)
        if key not in self._cache:
            raw = "\n".join(self.pdf_pages[p]["raw_text"] for p in pgs)
            raw_ws = norm_ws(raw)
            raw_fold = fold_unicode(raw)
            raw_sq = squash_alnum(raw)
            l3_sq = squash_alnum(strip_markup(raw_ws))
            body = "\n".join(self.pdf_pages[p]["body_nofn"] for p in pgs)
            body_ws = fold_unicode(strip_markup(norm_ws(body)))
            body_sq_chars: list[str] = []
            body_ws_map: list[int] = []
            for idx, ch in enumerate(body_ws):
                if ch.isalnum():
                    body_sq_chars.append(ch.lower())
                    body_ws_map.append(idx)
            body_sq = "".join(body_sq_chars)
            sch1_sq = ""
            if any(284 <= p <= 293 for p in pgs):
                sch1_text = "\n".join(
                    self.pdf_pages[p]["sch1_rows"] for p in pgs if self.pdf_pages[p]["sch1_rows"]
                )
                sch1_sq = squash_alnum(strip_markup(norm_ws(sch1_text)))
            l5_corpus, l5_mask = _build_l5_corpus(self.pdf_pages, pgs)
            self._cache[key] = {
                "raw_ws": raw_ws,
                "raw_fold": raw_fold,
                "raw_sq": raw_sq,
                "l3_sq": l3_sq,
                "body_ws": body_ws,
                "body_sq": body_sq,
                "body_ws_map": body_ws_map,
                "sch1_sq": sch1_sq,
                "l5_corpus": l5_corpus,
                "l5_mask": l5_mask,
            }
        return self._cache[key]


def _find_in_ws(needle: str, hay: str, min_l3_start: int) -> tuple[int, int] | None:
    pos = 0
    while True:
        idx = hay.find(needle, pos)
        if idx < 0:
            return None
        sq_before = len(squash_alnum(strip_markup(hay[:idx])))
        if sq_before >= min_l3_start:
            sq_end = len(squash_alnum(strip_markup(hay[: idx + len(needle)])))
            return sq_before, sq_end
        pos = idx + 1


def _find_in_sq(needle: str, hay: str, min_start: int) -> tuple[int, int] | None:
    idx = hay.find(needle, min_start)
    if idx < 0:
        return None
    return idx, idx + len(needle)


def _map_anchor_to_l3(sq: str, l3_sq: str, min_l3_start: int) -> tuple[int, int] | None:
    k = min(24, len(sq))
    s_idx = l3_sq.find(sq[:k], min_l3_start)
    if s_idx < 0:
        s_idx = l3_sq.find(sq[: min(12, len(sq))], min_l3_start)
    if s_idx < 0 and min_l3_start == 0 and len(sq) >= 36:
        mid_idx = l3_sq.find(sq[12:36], min_l3_start)
        if mid_idx >= 12:
            s_idx = mid_idx - 12
    if s_idx >= 0:
        # Avoid jumping far ahead on very short omitted entries (e.g. "87", "92")
        # whose bracketed text was stripped from l3_sq.
        if len(sq) < 8 and s_idx - min_l3_start > 200:
            return None
        search_from = max(s_idx, s_idx + len(sq) - k - 50)
        search_to = min(len(l3_sq), s_idx + len(sq) + 200)
        e_idx = l3_sq.find(sq[-k:], search_from, search_to)
        end_pos = (e_idx + k) if e_idx >= 0 else (s_idx + len(sq))
        return s_idx, end_pos
    return None


def _gap_tolerant_span(
    sq: str,
    corpus: str,
    mask: bytearray,
    min_start: int = 0,
    max_gap: int = 400,
) -> tuple[int, int] | None:
    if not sq:
        return None
    k = _longest_prefix_in(sq, corpus[min_start:])
    if k < min(12, len(sq)):
        return None
    anchor = sq[:k]
    pos = min_start
    while True:
        start = corpus.find(anchor, pos)
        if start < 0:
            return None
        pos = start + 1
        i, e = k, start + k
        ok = True
        while i < len(sq):
            n = 0
            while i + n < len(sq) and e + n < len(corpus) and sq[i + n] == corpus[e + n]:
                n += 1
            i += n
            e += n
            if i == len(sq):
                break
            probe = sq[i : i + min(24, len(sq) - i)]
            window = corpus[e : e + max_gap + len(probe)]
            search_pos = 0
            matched_gap = False
            while True:
                j = window.find(probe, search_pos)
                if j < 0 or j > max_gap:
                    break
                search_pos = j + 1
                if not all(mask[e : e + j]):
                    continue
                e += j + len(probe)
                i += len(probe)
                matched_gap = True
                break
            if not matched_gap:
                ok = False
                break
        if ok:
            return start, e


def match_node_text(
    text: str,
    pgs: list[int],
    cache: PageSpanCache,
    min_l3_start: int = 0,
    min_sch1_start: int = 0,
) -> tuple[str | None, tuple[int, int] | None, str]:
    """Match full node text against pgs at L0..L5 starting at min_l3_start."""
    txt = norm_ws(text)
    if not txt or not pgs:
        return None, None, ""

    data = cache.get(pgs)
    l3_sq = data["l3_sq"]

    span = _find_in_ws(txt, data["raw_ws"], min_l3_start)
    if span is not None:
        return "L0", span, "l3"

    span = _find_in_ws(fold_unicode(txt), data["raw_fold"], min_l3_start)
    if span is not None:
        return "L1", span, "l3"

    sq = squash_alnum(txt)
    if not sq:
        return None, None, ""

    span = _find_in_sq(sq, data["raw_sq"], min_l3_start)
    if span is not None:
        mapped = _map_anchor_to_l3(sq, l3_sq, min_l3_start)
        if mapped is not None:
            return "L2", mapped, "l3"
        if len(sq) < 8:
            return "L2", (min_l3_start, min_l3_start), "l3"

    span = _find_in_sq(sq, l3_sq, min_l3_start)
    if span is not None:
        return "L3", span, "l3"

    if data["sch1_sq"]:
        span = _find_in_sq(sq, data["sch1_sq"], min_sch1_start)
        if span is not None:
            return "L4", span, "sch1"

    if sq in data["body_sq"]:
        mapped = _map_anchor_to_l3(sq, l3_sq, min_l3_start)
        if mapped is not None:
            return "L4", mapped, "l3"

    l5_span = _gap_tolerant_span(sq, data["l5_corpus"], data["l5_mask"], min_start=min_l3_start)
    if l5_span is not None:
        mapped = _map_anchor_to_l3(sq, l3_sq, min_l3_start)
        if mapped is not None:
            return "L5", mapped, "l3"

    return None, None, ""


# Art. 368(2) proviso ratification tail (printed pp. 228-229 / physical pp. 259-260)
# shared after sub-clause (e) when checking end-of-parent gap on art/368/cl/2/scl/e.
_ART368_CL2_RATIFICATION_TAIL = (
    "theamendmentshallalsorequiretoberatifiedbythelegislaturesofnotlessthanonehalfofthestates"
    "byresolutionstothateffectpassedbythoselegislaturesbeforethebillmakingprovisionforsuch"
    "amendmentispresentedtothepresidentforassent"
)


def _has_unexpected_alpha(
    gap_str: str,
    allowed_snippets: tuple[str, ...] = (),
    exact_allowed: tuple[str, ...] = (),
) -> bool:
    """Return True if gap_str contains alphabetic text not explained by allowed_snippets."""
    if not re.search(r"[a-zA-Z]", gap_str):
        return False
    if gap_str in exact_allowed:
        return False
    for snip in allowed_snippets:
        if snip and (snip[:30] in gap_str or gap_str.startswith(snip)):
            return False
    return True


def _check_start_boundary(txt: str, body_ws: str, ws_idx: int, min_ws_idx: int = 0) -> bool:
    """Return False if body_ws immediately before ws_idx indicates a cut start."""
    if ws_idx <= min_ws_idx:
        return True
    before = body_ws[min_ws_idx:ws_idx].rstrip()
    if not before:
        return True
    if before[-1].isalpha():
        return False
    t_clean = norm_ws(strip_markup(txt))
    if not t_clean.startswith("(") and re.search(r"\([0-9a-zA-Z]+\)$", before):
        return False
    return True


def _check_body_gap(
    text: str,
    pgs: list[int],
    cache: PageSpanCache,
    next_text: str | None = None,
    min_body_start: int = 0,
    max_allowed: int = 20,
) -> tuple[bool, int]:
    """Verify no large unconsumed body text remains between node end and next_text (or page end)."""
    data = cache.get(pgs)
    body_sq = data["body_sq"]
    sq = squash_alnum(text)
    idx = body_sq.find(sq, min_body_start)
    if idx < 0:
        return True, min_body_start
    end = idx + len(sq)

    if next_text:
        next_sq = squash_alnum(next_text)
        n_idx = body_sq.find(next_sq[: min(30, len(next_sq))], end)
        if n_idx < 0:
            return True, end
        gap = n_idx - end
        if gap > max_allowed:
            return False, end
    else:
        gap = len(body_sq) - end
        if gap > 65:
            return False, end
    return True, end


def _collect_ast_groups(
    ast: dict,
    prov_pages: dict[str, list[int]],
) -> tuple[list[tuple[str, list[int], str]], list[tuple[str, list[int], list[tuple[str, str]]]]]:
    """Return (standalone_nodes, sibling_groups) covering every AST node with text."""
    standalone: list[tuple[str, list[int], str]] = []
    groups: list[tuple[str, list[int], list[tuple[str, str]]]] = []

    pre_txt = norm_ws(ast["preamble"].get("operative_text") or "")
    if pre_txt:
        standalone.append(("preamble", [32], pre_txt))

    def add_group(group_name: str, pgs: list[int], items: list[dict]) -> None:
        pairs = [(x["id"], norm_ws(x.get("text") or "")) for x in items if norm_ws(x.get("text") or "")]
        if pairs:
            groups.append((group_name, pgs, pairs))

    for a in ast["articles"]:
        ps = list(range(a["page_start"], a["page_end"] + 1))
        a_txt = norm_ws(a.get("operative_text") or "")
        if a_txt:
            standalone.append((a["id"], ps, a_txt))
        sub = a["subdivisions"]
        add_group(f"{a['id']}.clauses", ps, sub.get("clauses", []))
        for cl in sub.get("clauses", []):
            add_group(f"{cl['id']}.sub_clauses", ps, cl.get("sub_clauses", []))
            for scl in cl.get("sub_clauses", []):
                add_group(f"{scl['id']}.items", ps, scl.get("items", []))
            add_group(f"{cl['id']}.items", ps, cl.get("items", []))
            add_group(f"{cl['id']}.provisos", ps, cl.get("provisos", []))
            add_group(f"{cl['id']}.explanations", ps, cl.get("explanations", []))
        add_group(f"{a['id']}.sub_clauses", ps, sub.get("sub_clauses", []))
        for scl in sub.get("sub_clauses", []):
            add_group(f"{scl['id']}.items", ps, scl.get("items", []))
        add_group(f"{a['id']}.items", ps, sub.get("items", []))
        add_group(f"{a['id']}.provisos", ps, sub.get("provisos", []))
        add_group(f"{a['id']}.explanations", ps, sub.get("explanations", []))

    for s in ast["schedules"]:
        sp = prov_pages[s["id"]]
        s_txt = norm_ws(s.get("operative_text") or "")
        if s_txt:
            standalone.append((s["id"], sp, s_txt))
        add_group(f"{s['id']}.units", sp, s.get("units", []))

    for ap in ast["appendices"]:
        ps = list(range(ap["page_start"], ap["page_end"] + 1))
        ap_txt = norm_ws(ap.get("operative_text") or "")
        if ap_txt:
            standalone.append((ap["id"], ps, ap_txt))

    return standalone, groups


def audit_ast(
    ast: dict,
    pages_clean: list[dict],
    pdf_pages: dict[int, dict],
) -> dict:
    """Run full-text, sibling-position, and full-length checks on every AST node with text."""
    prov_pages, _, _ = build_prov_page_map(ast, pages_clean)
    cache = PageSpanCache(pdf_pages)
    standalone, groups = _collect_ast_groups(ast, prov_pages)

    level_counts: dict[str, int] = {lv: 0 for lv in LEVELS}
    level_counts["unmatched"] = 0
    node_levels: dict[str, str] = {}
    unmatched: list[dict] = []
    position_violations: list[dict] = []
    truncation_failures: list[dict] = []

    # Map article_id -> next article's operative_text if sharing page_end
    articles = ast["articles"]
    next_art_text: dict[str, str | None] = {}
    for idx, a in enumerate(articles):
        if idx + 1 < len(articles) and articles[idx + 1]["page_start"] <= a["page_end"]:
            next_art_text[a["id"]] = norm_ws(articles[idx + 1].get("operative_text") or "")
        else:
            next_art_text[a["id"]] = None

    for nid, pgs, txt in standalone:
        lv, _, _ = match_node_text(txt, pgs, cache, min_l3_start=0)
        if lv is None:
            level_counts["unmatched"] += 1
            node_levels[nid] = "unmatched"
            unmatched.append({
                "node_id": nid,
                "page_span": [pgs[0], pgs[-1]],
                "reason": KNOWN_UNMATCHED.get(nid, "unexpected_unmatched"),
                "known": nid in KNOWN_UNMATCHED,
            })
        else:
            level_counts[lv] += 1
            node_levels[nid] = lv
            if "*" not in txt and nid.startswith("art/"):
                art_num = nid.split("/", 1)[1]
                t_clean = norm_ws(strip_markup(txt))
                if not t_clean.startswith((f"{art_num}.", f"{art_num.replace('-', '')}.")):
                    truncation_failures.append({
                        "node_id": nid,
                        "page_span": [pgs[0], pgs[-1]],
                        "reason": "cut_start_before_node",
                    })
            if nid in next_art_text:
                ok_gap, _ = _check_body_gap(
                    txt,
                    pgs,
                    cache,
                    next_text=next_art_text[nid],
                    max_allowed=65,
                )
                if not ok_gap:
                    truncation_failures.append({
                        "node_id": nid,
                        "page_span": [pgs[0], pgs[-1]],
                        "reason": "unconsumed_body_text_after_node",
                    })

    # Precompute parent body_sq spans and interleaved proviso/explanation snippets
    # so repeated labels (e.g., art/197/cl/2/scl/a) and last siblings anchor cleanly.
    parent_body_span: dict[str, tuple[int, int]] = {}
    parent_interp_sqs: dict[str, tuple[str, ...]] = {}
    for a in articles:
        ps = list(range(a["page_start"], a["page_end"] + 1))
        body_sq = cache.get(ps)["body_sq"]
        sub = a["subdivisions"]
        a_sq = squash_alnum(a.get("operative_text") or "")
        a_idx = body_sq.find(a_sq) if a_sq else -1
        if a_idx >= 0:
            parent_body_span[a["id"]] = (a_idx, a_idx + len(a_sq))
        parent_interp_sqs[a["id"]] = tuple(
            squash_alnum(x.get("text") or "")
            for k in ("provisos", "explanations")
            for x in sub.get(k, [])
            if x.get("text")
        )
        pos = a_idx if a_idx >= 0 else 0
        for cl in sub.get("clauses", []):
            cl_sq = squash_alnum(cl.get("text") or "")
            cl_idx = body_sq.find(cl_sq, pos) if cl_sq else -1
            if cl_idx >= 0:
                parent_body_span[cl["id"]] = (cl_idx, cl_idx + len(cl_sq))
                pos = cl_idx + len(cl_sq)
            parent_interp_sqs[cl["id"]] = tuple(
                squash_alnum(x.get("text") or "")
                for k in ("provisos", "explanations")
                for x in cl.get(k, [])
                if x.get("text")
            )
            scl_pos = cl_idx if cl_idx >= 0 else pos
            for scl in cl.get("sub_clauses", []):
                scl_sq = squash_alnum(scl.get("text") or "")
                scl_idx = body_sq.find(scl_sq, scl_pos) if scl_sq else -1
                if scl_idx >= 0:
                    parent_body_span[scl["id"]] = (scl_idx, scl_idx + len(scl_sq))
                    scl_pos = scl_idx + len(scl_sq)
        scl_pos = a_idx if a_idx >= 0 else 0
        for scl in sub.get("sub_clauses", []):
            scl_sq = squash_alnum(scl.get("text") or "")
            scl_idx = body_sq.find(scl_sq, scl_pos) if scl_sq else -1
            if scl_idx >= 0:
                parent_body_span[scl["id"]] = (scl_idx, scl_idx + len(scl_sq))
                scl_pos = scl_idx + len(scl_sq)

    for gname, pgs, pairs in groups:
        prev_end = 0
        prev_sch1_end = 0
        parent_id = gname.rsplit(".", 1)[0]
        p_span = parent_body_span.get(parent_id)
        min_body_start = p_span[0] if p_span else 0
        p_end = p_span[1] if p_span else None
        interps = parent_interp_sqs.get(parent_id, ())
        is_schedule_group = gname.startswith("sch/")
        prev_body_end: int | None = None
        for idx, (nid, txt) in enumerate(pairs):
            lv, span, coord = match_node_text(
                txt, pgs, cache, min_l3_start=prev_end, min_sch1_start=prev_sch1_end
            )
            if lv is None:
                # Check if it matches from 0 (position violation) vs completely unmatched
                lv0, span0, _ = match_node_text(
                    txt, pgs, cache, min_l3_start=0, min_sch1_start=0
                )
                level_counts["unmatched"] += 1
                node_levels[nid] = "unmatched"
                if lv0 is not None:
                    position_violations.append({
                        "node_id": nid,
                        "group": gname,
                        "page_span": [pgs[0], pgs[-1]],
                        "prev_end": prev_end,
                        "matched_from_0": list(span0) if span0 else None,
                        "known": nid in KNOWN_UNMATCHED,
                    })
                unmatched.append({
                    "node_id": nid,
                    "page_span": [pgs[0], pgs[-1]],
                    "reason": KNOWN_UNMATCHED.get(
                        nid,
                        "position_violation" if lv0 is not None else "unexpected_unmatched",
                    ),
                    "known": nid in KNOWN_UNMATCHED,
                })
                prev_body_end = None
            else:
                level_counts[lv] += 1
                node_levels[nid] = lv
                if coord == "sch1":
                    prev_sch1_end = span[1]
                else:
                    prev_end = span[1]
                # Start & end anchoring in body_sq (non-schedule groups, non-omitted nodes)
                if not is_schedule_group and "*" not in txt:
                    data = cache.get(pgs)
                    body_sq = data["body_sq"]
                    sq = squash_alnum(txt)
                    s_idx = body_sq.find(sq, min_body_start) if sq else -1
                    if s_idx >= 0:
                        e_idx = s_idx + len(sq)
                        if idx > 0 and prev_body_end is not None:
                            if _has_unexpected_alpha(body_sq[prev_body_end:s_idx], interps):
                                truncation_failures.append({
                                    "node_id": nid,
                                    "group": gname,
                                    "page_span": [pgs[0], pgs[-1]],
                                    "reason": "unconsumed_body_text_before_node",
                                })
                        else:
                            p_ws_idx = data["body_ws_map"][p_span[0]] if p_span else 0
                            if not _check_start_boundary(
                                txt, data["body_ws"], data["body_ws_map"][s_idx], p_ws_idx
                            ):
                                truncation_failures.append({
                                    "node_id": nid,
                                    "group": gname,
                                    "page_span": [pgs[0], pgs[-1]],
                                    "reason": "cut_start_before_node",
                                })

                        if idx + 1 < len(pairs) and "*" not in pairs[idx + 1][1]:
                            next_sq = squash_alnum(pairs[idx + 1][1])
                            n_idx = body_sq.find(next_sq[: min(30, len(next_sq))], e_idx)
                            if n_idx >= 0 and _has_unexpected_alpha(
                                body_sq[e_idx:n_idx], interps
                            ):
                                truncation_failures.append({
                                    "node_id": nid,
                                    "group": gname,
                                    "page_span": [pgs[0], pgs[-1]],
                                    "reason": "unconsumed_body_text_before_next_sibling",
                                })
                        elif idx == len(pairs) - 1:
                            if p_end is not None:
                                exact_tail = (
                                    (_ART368_CL2_RATIFICATION_TAIL,)
                                    if nid == "art/368/cl/2/scl/e"
                                    else ()
                                )
                                if _has_unexpected_alpha(
                                    body_sq[e_idx:p_end], interps, exact_allowed=exact_tail
                                ):
                                    truncation_failures.append({
                                        "node_id": nid,
                                        "group": gname,
                                        "page_span": [pgs[0], pgs[-1]],
                                        "reason": "unconsumed_body_text_before_parent_end",
                                    })
                            elif parent_id in next_art_text and next_art_text[parent_id]:
                                next_sq = squash_alnum(next_art_text[parent_id])
                                n_idx = body_sq.find(next_sq[: min(30, len(next_sq))], e_idx)
                                if n_idx >= 0 and _has_unexpected_alpha(
                                    body_sq[e_idx:n_idx], ("part", "chapter")
                                ):
                                    truncation_failures.append({
                                        "node_id": nid,
                                        "group": gname,
                                        "page_span": [pgs[0], pgs[-1]],
                                        "reason": "unconsumed_body_text_before_next_article",
                                    })
                        prev_body_end = e_idx
                        min_body_start = e_idx
                    else:
                        prev_body_end = None
                else:
                    prev_body_end = None

    unexpected_unmatched = [u for u in unmatched if not u["known"]]
    gate_passed = len(unexpected_unmatched) == 0 and len(truncation_failures) == 0

    total_nodes = sum(level_counts.values())
    return {
        "total_nodes": total_nodes,
        "matched_nodes": total_nodes - level_counts["unmatched"],
        "level_counts": level_counts,
        "known_unmatched_count": len(unmatched) - len(unexpected_unmatched),
        "unexpected_unmatched_count": len(unexpected_unmatched),
        "position_violations_count": len(position_violations),
        "truncation_failures_count": len(truncation_failures),
        "unmatched": unmatched,
        "position_violations": position_violations,
        "truncation_failures": truncation_failures,
        "node_levels": node_levels,
        "gate_passed": gate_passed,
    }


def main() -> None:
    if not PDF_PATH.exists():
        print(f"official English PDF not found at {PDF_PATH}")
        raise SystemExit(1)

    actual_sha256 = _sha256_file(PDF_PATH)
    if actual_sha256 != EXPECTED_PDF_SHA256:
        print(f"PDF sha256 mismatch: expected {EXPECTED_PDF_SHA256}, got {actual_sha256}")
        raise SystemExit(1)

    ast = json.loads((NORM_DIR / "constitution_ast.json").read_text())
    pages_clean = json.loads((NORM_DIR / "pages_clean.json").read_text())
    pdf_pages = build_pdf_pages(PDF_PATH, pages_clean)

    report = audit_ast(ast, pages_clean, pdf_pages)
    (NORM_DIR / "node_text_audit_report.json").write_text(
        json.dumps(report, indent=2, ensure_ascii=False)
    )

    lc = report["level_counts"]
    print("Node Text Fidelity Audit Summary")
    print("=" * 64)
    print(f"Total AST nodes with text:       {report['total_nodes']}")
    print(f"Matched nodes:                   {report['matched_nodes']}/{report['total_nodes']}")
    print("Level breakdown:")
    for lv in LEVELS:
        print(f"  {lv}:                            {lc[lv]}")
    print(f"  unmatched:                     {lc['unmatched']} (known: {report['known_unmatched_count']}, unexpected: {report['unexpected_unmatched_count']})")
    print(f"  position_violations:           {report['position_violations_count']}")
    print(f"  truncation_failures:           {report['truncation_failures_count']}")
    print("=" * 64)
    print(f"Gate passed: {report['gate_passed']}")

    if report["unmatched"]:
        print("Unmatched nodes:")
        for u in report["unmatched"]:
            tag = "KNOWN" if u["known"] else "UNEXPECTED"
            print(f"  [{tag}] {u['node_id']} (pp. {u['page_span'][0]}-{u['page_span'][1]}): {u['reason']}")

    if not report["gate_passed"]:
        if report["truncation_failures"]:
            print("Truncation / unconsumed body text failures:")
            for tf in report["truncation_failures"]:
                print(f"  {tf['node_id']} (pp. {tf['page_span'][0]}-{tf['page_span'][1]}): {tf['reason']}")
        raise SystemExit(1)


if __name__ == "__main__":
    main()
