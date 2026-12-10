#!/usr/bin/env python3
"""
Mechanical Test Module 4: Quote Fidelity Audit.

Verifies every `verbatim_quote` in sources/normalized/typed_rules.json AND every
`verbatimQuote` in IndConst/Rules/RulesBatch*.lean against:
  1. ast_check:  AST source node operative text (or node footnote/provenance text).
  2. lean_check: Exact equality between Lean `verbatimQuote` and JSON `verbatim_quote`.
  3. pdf_check:  Official English PDF (sources/official/constitution_of_india_2026_en.pdf),
                 scoped to the source node's body page span (plus note pages for note quotes).

PDF normalization levels (first hit wins):
  +--------------------+--------------------------------------------------------------------------+------------------------+
  | Level              | Normalization / Matching Rule                                            | Classification         |
  +--------------------+--------------------------------------------------------------------------+------------------------+
  | flagged_unverifiable | "quote_unverifiable": true in typed_rules.json (excluded from matched &| flagged_unverifiable   |
  |                    | L0 counts; disclosed with rule_id; does not fail gate)                   |                        |
  | short_whole_unit   | Quote < 12 chars or numerals/stars/brackets only, AND (a) equals whole   | short_whole_unit       |
  |                    | AST source node text (norm_ws), (b) matches at L0-L3 on node page span,  | (in matched, not L0)   |
  |                    | (c) has >= 1 alphabetic word of 3+ letters                               |                        |
  | unverifiable_short | Short quote failing short_whole_unit criteria (fails gate)               | unverifiable_short     |
  | L0                 | Whitespace-only (\\s+ -> ' ')                                             | verbatim               |
  | L1                 | L0 + Unicode fold (NFKC, curly quotes/dashes -> ASCII, drop soft-hyphen) | words in order (folded)|
  | L2                 | Letters + digits lowercase only                                          | words in order (alnum) |
  | L3                 | L2 with amendment markup removed from PDF text (N[, N*, *N, [, ])        | words in order (markup)|
  | L4                 | L3 with headers/footers/footnotes/superscripts removed + Sch 1 columns   | words in order (body)  |
  | L5                 | Gap-tolerant: skips capped and restricted to PDF-only material           | words in order (gapped)|
  +--------------------+--------------------------------------------------------------------------+------------------------+
"""

from __future__ import annotations

import difflib
import hashlib
import json
import re
import unicodedata
from pathlib import Path

import pymupdf

ROOT = Path(__file__).resolve().parent.parent
NORM_DIR = ROOT / "sources" / "normalized"
RULES_DIR = ROOT / "IndConst" / "Rules"
PDF_PATH = ROOT / "sources" / "official" / "constitution_of_india_2026_en.pdf"
EXPECTED_PDF_SHA256 = "c2e0f5f7a670d362038190d6792a688a37c25b3918b62f924cb7fe7444ae2608"

LEVELS = ("L0", "L1", "L2", "L3", "L4", "L5")
# Explicit allowlist for rules that fall back to page-span matching: rule_id -> reason.
SCOPE_FALLBACK_ALLOWLIST: dict[str, str] = {}

_FOLD_TABLE = {
    0x2018: 39,
    0x2019: 39,
    0x201C: 34,
    0x201D: 34,
    0x2013: 45,
    0x2014: 45,
    0x2212: 45,
    0x00AD: None,
    0x200B: None,
    0x200C: None,
    0x200D: None,
    0x00A0: 32,
}


def norm_ws(s: str) -> str:
    return re.sub(r"\s+", " ", s).strip()


def fold_unicode(s: str) -> str:
    s = unicodedata.normalize("NFKC", s).translate(_FOLD_TABLE)
    return norm_ws(s)


def squash_alnum(s: str) -> str:
    folded = fold_unicode(s).lower()
    parts = re.split(r"(\.{3,})", folded)
    return "".join(
        part if i % 2 == 1 else re.sub(r"[^0-9a-z]", "", part)
        for i, part in enumerate(parts)
    )


def strip_markup(s: str, strip_clause_fn: bool = False) -> str:
    """Remove amendment brackets and footnote markers attached to brackets or star runs."""
    s = re.sub(r"(?<![\w.])\d{1,3}\s*\[", "[", s)
    s = re.sub(
        r"(?<![\w.])\d{1,3}(?=\s*\*)",
        lambda m: m.group(0)
        if re.search(r"(?i)(?:article|clause|section)\s+$", s[: m.start()])
        else "",
        s,
    )
    s = re.sub(r"(?<=\*)\s*\d{1,3}(?![\w.])", "", s)
    s = s.replace("[", "").replace("]", "")
    if strip_clause_fn:
        s = re.sub(r"(?<![\w.])\d{1,3}(?=\(\w{1,4}\))", "", s)
    return s


def is_unverifiable_short(quote: str) -> bool:
    """Return True for quotes < 12 chars or consisting only of numerals/stars/brackets."""
    q = norm_ws(quote)
    if len(q) < 12:
        return True
    if re.fullmatch(r"[\d\s*\[\]().,;:\-—]+", q):
        return True
    return False


def _sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1024 * 1024), b""):
            h.update(chunk)
    return h.hexdigest()


def _collect_node_footnotes(node: dict) -> str:
    texts: list[str] = []
    for key in ("provenance", "own_footnotes", "footnotes"):
        for item in node.get(key) or []:
            if isinstance(item, dict):
                txt = item.get("raw_footnote_text") or ""
                if txt:
                    texts.append(norm_ws(txt))
    return " ".join(texts)


def _collect_node_note_pages(node: dict) -> list[int]:
    pages: set[int] = set()
    for key in ("provenance", "own_footnotes", "footnotes"):
        for item in node.get(key) or []:
            if isinstance(item, dict) and isinstance(item.get("page"), int):
                pages.add(item["page"])
    return sorted(pages)


def _is_header_or_footer(t: str, y0: float) -> bool:
    if y0 < 100 and (
        re.match(r"^\s*(\(?[ivxlc]+\)?|\d+)\s*$", t)
        or "THE CONSTITUTION OF INDIA" in t
        or re.match(
            r"^\s*\((Part|Chapter|PART|Sch|SCH|Appendix|APPENDIX|THE|The|"
            r"First|Second|Third|Fourth|Fifth|Sixth|Seventh|Eighth|Ninth|Tenth|Eleventh|Twelfth)",
            t,
        )
        or "Contents" in t
        or t.strip() == "ARTICLES"
    ):
        return True
    if y0 > 730 and re.match(r"^\s*(\(?[ivxlc]+\)?|\d+)\s*$", t):
        return True
    return False


def _clean_superscript_span(sp: dict) -> tuple[str, bool]:
    """Return (cleaned_text, is_pdf_only) for a single PyMuPDF span."""
    txt = sp["text"]
    if sp["size"] <= 11.0:
        stripped = txt.strip()
        if re.fullmatch(r"\d{1,3}", stripped):
            return "", True
        if re.fullmatch(r"\d{1,3}(\s*\*)+", stripped):
            return re.sub(r"^\d{1,3}", "", txt), True
    return txt, False


def build_pdf_pages(pdf_path: Path, pages_clean: list[dict] | None = None) -> dict[int, dict]:
    """Extract per-page text and tagged segments from the official PDF."""
    y_cut_by_page: dict[int, float | None] = {}
    if pages_clean:
        for p in pages_clean:
            y_cut_by_page[p["page"]] = p.get("y_cut")

    doc = pymupdf.open(pdf_path)
    pages_data: dict[int, dict] = {}
    try:
        for idx, page in enumerate(doc):
            pg = idx + 1
            raw_text = page.get_text("text")
            y_cut = y_cut_by_page.get(pg)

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
            lines.sort(key=lambda item: (item[0], item[1]))

            body_nofn: list[str] = []
            all_sorted: list[str] = []
            col_items: list[tuple[float, float, str]] = []
            # Tagged segments for L5: (squashed_alnum_text, is_pdf_only)
            l5_segments: list[tuple[str, bool]] = []

            for y0, x0, sz, spans, t in lines:
                if _is_header_or_footer(t, y0):
                    sq_h = squash_alnum(t)
                    if sq_h:
                        l5_segments.append((sq_h, True))
                    continue

                is_fn_block = (y_cut is not None and y0 >= y_cut) or (y0 > 480 and sz < 12.6)
                is_small_inline = sz < 13.5

                cleaned_parts: list[str] = []
                for sp in spans:
                    c_txt, was_sup = _clean_superscript_span(sp)
                    cleaned_parts.append(c_txt)
                    sq_sp = squash_alnum(sp["text"])
                    if sq_sp:
                        l5_segments.append((sq_sp, bool(is_fn_block or is_small_inline or was_sup)))

                t_nofn = "".join(cleaned_parts)
                all_sorted.append(t_nofn)
                if not is_fn_block:
                    body_nofn.append(t_nofn)
                    if 284 <= pg <= 293:
                        col_items.append((y0, x0, t_nofn))

            sch1_rows_text = ""
            if 284 <= pg <= 293 and col_items:
                # Pair Name (x0 < 185) and Territories (x0 >= 185) by entry start y0
                entry_ys = [
                    y0 for y0, x0, t in col_items
                    if x0 < 185 and re.match(r"^\s*\[*\d{1,2}\.", t)
                ]
                if entry_ys:
                    rows: list[tuple[list[str], list[str]]] = [([], []) for _ in range(len(entry_ys) + 1)]
                    for y0, x0, t in col_items:
                        r_idx = 0
                        for ey in entry_ys:
                            if y0 >= ey - 3.0:
                                r_idx += 1
                            else:
                                break
                        if x0 < 185:
                            rows[r_idx][0].append(t)
                        else:
                            rows[r_idx][1].append(t)
                    sch1_rows_text = "\n".join(
                        " ".join(l_parts + r_parts) for l_parts, r_parts in rows if l_parts or r_parts
                    )
                else:
                    left_only = [t for _, x0, t in col_items if x0 < 185]
                    right_only = [t for _, x0, t in col_items if x0 >= 185]
                    sch1_rows_text = "\n".join(left_only + right_only)

            pages_data[pg] = {
                "raw_text": raw_text,
                "body_nofn": "\n".join(body_nofn),
                "all_sorted": "\n".join(all_sorted),
                "sch1_rows": sch1_rows_text,
                "l5_segments": l5_segments,
            }
    finally:
        doc.close()
    return pages_data


def build_prov_page_map(
    ast: dict,
    pages_clean: list[dict],
) -> tuple[dict[str, list[int]], dict[str, list[int]], dict[str, str]]:
    """Derive body page spans and note pages for every AST provision."""
    page_sq: dict[int, tuple[str, str, str]] = {}
    for p in pages_clean:
        pg = p["page"]
        body = " ".join(l["clean"] for l in p["body_lines"])
        if any("col_left" in l for l in p["body_lines"]):
            left = " ".join(l.get("col_left", "") for l in p["body_lines"])
            right = " ".join(l.get("col_right", "") for l in p["body_lines"])
            page_sq[pg] = (squash_alnum(body), squash_alnum(left), squash_alnum(right))
        else:
            page_sq[pg] = (squash_alnum(body), "", "")

    prov_pages: dict[str, list[int]] = {"preamble": [32]}
    prov_note_pages: dict[str, list[int]] = {}
    prov_fn_text: dict[str, str] = {}

    def register_notes(nid: str, node: dict) -> None:
        prov_note_pages[nid] = _collect_node_note_pages(node)
        prov_fn_text[nid] = _collect_node_footnotes(node)

    register_notes("preamble", ast["preamble"])
    for a in ast["articles"]:
        ps = list(range(a["page_start"], a["page_end"] + 1))
        prov_pages[a["id"]] = ps
        register_notes(a["id"], a)
        for cl in a["subdivisions"]["clauses"]:
            prov_pages[cl["id"]] = ps
            register_notes(cl["id"], cl)
            for scl in cl["sub_clauses"]:
                prov_pages[scl["id"]] = ps
                register_notes(scl["id"], scl)
    for ap in ast["appendices"]:
        prov_pages[ap["id"]] = list(range(ap["page_start"], ap["page_end"] + 1))
        register_notes(ap["id"], ap)

    sch_pages = [p["page"] for p in pages_clean if 284 <= p["page"] <= 381]
    max_page = max(page_sq) if page_sq else 402

    def find_text_pages(text: str, candidate_pages: list[int]) -> list[int]:
        s = squash_alnum(text)
        if not s:
            return []
        probes = [s[:40], s[:25], s[-40:]] if len(s) >= 40 else [s]
        found: list[int] = []
        for pg in candidate_pages:
            b, l, r = page_sq[pg]
            if any(pr in b or (l and pr in l) or (r and pr in r) for pr in probes if pr):
                found.append(pg)
            elif l and r and len(s) >= 35 and s[-35:] in r:
                found.append(pg)
        if found:
            return list(range(found[0], min(found[-1] + 2, max_page + 1)))
        return []

    for s in ast["schedules"]:
        sp = find_text_pages(s["operative_text"], sch_pages)
        prov_pages[s["id"]] = sp or sch_pages
        register_notes(s["id"], s)
        cand = sp or sch_pages
        for u in s["units"]:
            up = find_text_pages(u["text"], cand) or find_text_pages(u["text"], sch_pages)
            prov_pages[u["id"]] = up or cand
            register_notes(u["id"], u)

    return prov_pages, prov_note_pages, prov_fn_text


def build_prov_text_maps(
    ast: dict,
) -> tuple[dict[str, str], dict[str, str], dict[str, str]]:
    """Build ProvisionId -> (operative text, node footnotes, parent ProvisionId) maps."""
    prov_text_map: dict[str, str] = {}
    prov_footnote_map: dict[str, str] = {}
    prov_parent_map: dict[str, str] = {}

    def register_node(node_id: str, text: str, node: dict, parent_id: str = "") -> None:
        prov_text_map[node_id] = norm_ws(text)
        prov_footnote_map[node_id] = _collect_node_footnotes(node)
        if parent_id:
            prov_parent_map[node_id] = parent_id

    register_node("preamble", ast["preamble"]["operative_text"], ast["preamble"])
    for a in ast["articles"]:
        register_node(a["id"], a["operative_text"], a)
        for cl in a["subdivisions"]["clauses"]:
            register_node(cl["id"], cl["text"], cl, a["id"])
            for scl in cl["sub_clauses"]:
                register_node(scl["id"], scl["text"], scl, cl["id"])
    for s in ast["schedules"]:
        register_node(s["id"], s["operative_text"], s)
        for u in s["units"]:
            register_node(u["id"], u["text"], u, s["id"])
    for ap in ast["appendices"]:
        register_node(ap["id"], ap["operative_text"], ap)

    return prov_text_map, prov_footnote_map, prov_parent_map


def _longest_prefix_in(s: str, corpus: str) -> int:
    lo, hi = 0, len(s)
    while lo < hi:
        mid = (lo + hi + 1) // 2
        if s[:mid] in corpus:
            lo = mid
        else:
            hi = mid - 1
    return lo


def _match_from(
    sq_quote: str,
    i: int,
    corpus: str,
    e: int,
    pdf_only_mask: bytearray | None,
    max_gap: int,
) -> bool:
    while i < len(sq_quote):
        n = 0
        while i + n < len(sq_quote) and e + n < len(corpus) and sq_quote[i + n] == corpus[e + n]:
            n += 1
        i += n
        e += n
        if i == len(sq_quote):
            return True

        probe = sq_quote[i : i + min(24, len(sq_quote) - i)]
        window = corpus[e : e + max_gap + len(probe)]
        search_pos = 0
        matched_gap = False
        while True:
            j = window.find(probe, search_pos)
            if j < 0:
                break
            search_pos = j + 1
            if j > max_gap:
                break
            if pdf_only_mask is not None and not all(pdf_only_mask[e : e + j]):
                continue
            e += j + len(probe)
            i += len(probe)
            matched_gap = True
            break
        if not matched_gap:
            return False
    return True


def _gap_tolerant_match(
    sq_quote: str,
    corpus: str,
    max_gap: int = 400,
    pdf_only_mask: bytearray | None = None,
) -> bool:
    """Match sq_quote in corpus trying every occurrence of the longest prefix.

    When pdf_only_mask is provided, any skipped slice in corpus must be
    strictly PDF-only material and at most max_gap chars.
    """
    if not sq_quote:
        return False
    k = _longest_prefix_in(sq_quote, corpus)
    if k < min(12, len(sq_quote)):
        return False
    anchor = sq_quote[:k]
    pos = 0
    while True:
        start = corpus.find(anchor, pos)
        if start < 0:
            return False
        pos = start + 1
        if _match_from(sq_quote, k, corpus, start + k, pdf_only_mask, max_gap):
            return True


def _build_l5_corpus(pages_data: dict[int, dict], pgs: list[int]) -> tuple[str, bytearray]:
    parts: list[str] = []
    mask = bytearray()
    for p in pgs:
        for seg_text, is_pdf_only in pages_data[p]["l5_segments"]:
            parts.append(seg_text)
            mask.extend((1 if is_pdf_only else 0,) * len(seg_text))
    return "".join(parts), mask


def _locate_window_bounds(
    node_norm: str,
    corpus_norm: str,
    parent_norm: str = "",
) -> tuple[int, int] | None:
    """Locate [start, end) of node_norm inside corpus_norm, optionally anchored after parent_norm."""
    if not node_norm or not corpus_norm:
        return None

    min_start = 0
    if parent_norm and parent_norm != node_norm:
        for plen in (60, 40, 25):
            if len(parent_norm) >= plen:
                p_idx = corpus_norm.find(parent_norm[:plen])
                if p_idx >= 0:
                    min_start = p_idx
                    break
        else:
            p_idx = corpus_norm.find(parent_norm)
            if p_idx >= 0:
                min_start = p_idx

    if len(node_norm) <= 120:
        idx = corpus_norm.find(node_norm, min_start)
        if idx >= 0:
            return idx, idx + len(node_norm)
        if min_start > 0:
            idx = corpus_norm.find(node_norm)
            if idx >= 0:
                return idx, idx + len(node_norm)

    for anchor_len in (60, 40):
        if len(node_norm) < anchor_len:
            continue
        head = node_norm[:anchor_len]
        tail = node_norm[-anchor_len:]
        start = corpus_norm.find(head, min_start)
        if start < 0 and min_start > 0:
            start = corpus_norm.find(head)
        if start < 0:
            continue
        search_from = start + max(0, len(head) - anchor_len)
        best_end: int | None = None
        best_diff: int | None = None
        pos = search_from
        max_span = max(len(node_norm) * 3, len(node_norm) + 2000)
        while True:
            end_idx = corpus_norm.find(tail, pos)
            if end_idx < 0:
                break
            span = end_idx + len(tail) - start
            if span > max_span and best_end is not None:
                break
            diff = abs(span - len(node_norm))
            if best_diff is None or diff < best_diff:
                best_diff = diff
                best_end = end_idx + len(tail)
            pos = end_idx + 1
        if best_end is not None:
            return start, best_end

    return None


def _unmask_node_text(node_sq: str, l5_win: str, l5_mask_win: bytearray) -> bytearray:
    """Clear PDF-only mask bits on characters aligned to the node's own text."""
    if not node_sq or not l5_win:
        return l5_mask_win
    out = bytearray(l5_mask_win)
    sm = difflib.SequenceMatcher(None, node_sq, l5_win, autojunk=False)
    for _, j, n in sm.get_matching_blocks():
        if n >= 6:
            out[j : j + n] = b"\x00" * n
    return out


def _match_l0_to_l3(q: str, raw: str) -> str | None:
    """Return the first matching level in L0..L3 on raw PDF text, or None."""
    if q in norm_ws(raw):
        return "L0"
    if fold_unicode(q) in fold_unicode(raw):
        return "L1"
    sq = squash_alnum(q)
    if not sq:
        return None
    if sq in squash_alnum(raw):
        return "L2"
    if sq in squash_alnum(strip_markup(norm_ws(raw))):
        return "L3"
    return None


def _match_page_span(
    q: str,
    sq: str,
    is_short: bool,
    is_note_quote: bool,
    pgs: list[int],
    pdf_pages: dict[int, dict],
) -> str:
    """Match quote against the full page span (unscoped fallback)."""
    raw = "\n".join(pdf_pages[p]["raw_text"] for p in pgs)
    lv = _match_l0_to_l3(q, raw)
    if is_short:
        return "short_whole_unit" if lv is not None else "unverifiable_short"
    if lv is not None:
        return lv

    body = "\n".join(pdf_pages[p]["body_nofn"] for p in pgs)
    if sq in squash_alnum(strip_markup(norm_ws(body))):
        return "L4"

    if is_note_quote:
        all_s = "\n".join(pdf_pages[p]["all_sorted"] for p in pgs)
        if sq in squash_alnum(strip_markup(norm_ws(all_s))):
            return "L4"

    if any(284 <= p <= 293 for p in pgs):
        sch1_text = "\n".join(pdf_pages[p]["sch1_rows"] for p in pgs if pdf_pages[p]["sch1_rows"])
        if sq in squash_alnum(strip_markup(norm_ws(sch1_text))):
            return "L4"

    l5_corpus, l5_mask = _build_l5_corpus(pdf_pages, pgs)
    if _gap_tolerant_match(sq, l5_corpus, max_gap=400, pdf_only_mask=l5_mask):
        return "L5"

    return "not_found"


def match_quote(
    quote: str,
    source_provision: str,
    pdf_pages: dict[int, dict],
    prov_pages: dict[str, list[int]],
    prov_note_pages: dict[str, list[int]] | None = None,
    prov_fn_text: dict[str, str] | None = None,
    prov_text_map: dict[str, str] | None = None,
    quote_unverifiable: bool = False,
    prov_parent_map: dict[str, str] | None = None,
    scope_fallback_out: list[bool] | None = None,
) -> str:
    """Classify a quote against the PDF, scoped to its source node's own text window."""
    if quote_unverifiable:
        return "flagged_unverifiable"

    q = norm_ws(quote)
    if not q:
        return "unverifiable_short"

    is_short = is_unverifiable_short(q)
    if is_short:
        is_whole_unit = prov_text_map is not None and prov_text_map.get(source_provision) == q
        has_alpha_word = bool(re.search(r"[A-Za-z]{3,}", q))
        if not (is_whole_unit and has_alpha_word):
            return "unverifiable_short"

    pgs = list(prov_pages.get(source_provision, ()))
    if not pgs:
        return "unverifiable_short" if is_short else "not_found"

    is_note_quote = bool(prov_fn_text and q in prov_fn_text.get(source_provision, ""))
    if is_note_quote and prov_note_pages:
        for np in prov_note_pages.get(source_provision, ()):
            if np not in pgs:
                pgs.append(np)

    sq = squash_alnum(q)
    if not sq and not is_short:
        return "unverifiable_short"

    node_text = prov_text_map.get(source_provision, "") if prov_text_map else ""
    if not node_text:
        if scope_fallback_out is not None:
            scope_fallback_out.append(True)
        return _match_page_span(q, sq, is_short, is_note_quote, pgs, pdf_pages)

    parent_id = prov_parent_map.get(source_provision, "") if prov_parent_map else ""
    parent_text = prov_text_map.get(parent_id, "") if (prov_text_map and parent_id) else ""
    fn_text = prov_fn_text.get(source_provision, "") if (is_note_quote and prov_fn_text) else ""

    raw = "\n".join(pdf_pages[p]["raw_text"] for p in pgs)
    any_window_located = False

    def _check_window(level: str, q_n: str, c_n: str, n_n: str, p_n: str, f_n: str) -> str | None:
        nonlocal any_window_located
        bounds = _locate_window_bounds(n_n, c_n, p_n)
        fn_bounds = _locate_window_bounds(f_n, c_n) if f_n else None
        if bounds is None and fn_bounds is None:
            return None
        any_window_located = True
        if bounds is not None and q_n in c_n[bounds[0] : bounds[1]]:
            return level
        if fn_bounds is not None and q_n in c_n[fn_bounds[0] : fn_bounds[1]]:
            return level
        return None

    # L0
    res = _check_window("L0", q, norm_ws(raw), norm_ws(node_text), norm_ws(parent_text), norm_ws(fn_text))
    if res is not None:
        return "short_whole_unit" if is_short else res

    # L1
    res = _check_window("L1", fold_unicode(q), fold_unicode(raw), fold_unicode(node_text), fold_unicode(parent_text), fold_unicode(fn_text))
    if res is not None:
        return "short_whole_unit" if is_short else res

    if sq:
        node_sq = squash_alnum(node_text)
        parent_sq = squash_alnum(parent_text)
        fn_sq = squash_alnum(fn_text)

        # L2
        res = _check_window("L2", sq, squash_alnum(raw), node_sq, parent_sq, fn_sq)
        if res is not None:
            return "short_whole_unit" if is_short else res

        # L3
        res = _check_window("L3", sq, squash_alnum(strip_markup(norm_ws(raw))), node_sq, parent_sq, fn_sq)
        if res is not None:
            return "short_whole_unit" if is_short else res

        if is_short:
            if any_window_located:
                return "unverifiable_short"
            if scope_fallback_out is not None:
                scope_fallback_out.append(True)
            return _match_page_span(q, sq, is_short, is_note_quote, pgs, pdf_pages)

        # L4
        body = "\n".join(pdf_pages[p]["body_nofn"] for p in pgs)
        res = _check_window("L4", sq, squash_alnum(strip_markup(norm_ws(body))), node_sq, parent_sq, fn_sq)
        if res is not None:
            return res

        if is_note_quote:
            all_s = "\n".join(pdf_pages[p]["all_sorted"] for p in pgs)
            res = _check_window("L4", sq, squash_alnum(strip_markup(norm_ws(all_s))), node_sq, parent_sq, fn_sq)
            if res is not None:
                return res

        if any(284 <= p <= 293 for p in pgs):
            sch1_text = "\n".join(pdf_pages[p]["sch1_rows"] for p in pgs if pdf_pages[p]["sch1_rows"])
            res = _check_window("L4", sq, squash_alnum(strip_markup(norm_ws(sch1_text))), node_sq, parent_sq, fn_sq)
            if res is not None:
                return res

        # L5 (scoped to node window, with node's own text unmasked)
        l5_corpus, l5_mask = _build_l5_corpus(pdf_pages, pgs)
        bounds = _locate_window_bounds(node_sq, l5_corpus, parent_sq)
        if bounds is not None:
            any_window_located = True
            l5_win = l5_corpus[bounds[0] : bounds[1]]
            l5_mask_win = _unmask_node_text(node_sq, l5_win, l5_mask[bounds[0] : bounds[1]])
            all_fn_sq = squash_alnum(prov_fn_text.get(source_provision, "")) if prov_fn_text else ""
            if all_fn_sq:
                l5_mask_win = _unmask_node_text(all_fn_sq, l5_win, l5_mask_win)
            if _gap_tolerant_match(sq, l5_win, max_gap=400, pdf_only_mask=l5_mask_win):
                return "L5"
        if is_note_quote and fn_sq:
            fn_bounds = _locate_window_bounds(fn_sq, l5_corpus)
            if fn_bounds is not None:
                any_window_located = True
                l5_win = l5_corpus[fn_bounds[0] : fn_bounds[1]]
                l5_mask_win = _unmask_node_text(fn_sq, l5_win, l5_mask[fn_bounds[0] : fn_bounds[1]])
                if _gap_tolerant_match(sq, l5_win, max_gap=400, pdf_only_mask=l5_mask_win):
                    return "L5"

    if any_window_located:
        return "unverifiable_short" if is_short else "not_found"

    if scope_fallback_out is not None:
        scope_fallback_out.append(True)
    return _match_page_span(q, sq, is_short, is_note_quote, pgs, pdf_pages)


def main() -> None:
    if not PDF_PATH.exists():
        print(
            f"official English PDF not found at {PDF_PATH}; "
            "download per audit/official-sources.md; PDF check NOT run"
        )
        raise SystemExit(1)

    actual_sha256 = _sha256_file(PDF_PATH)
    if actual_sha256 != EXPECTED_PDF_SHA256:
        print(
            f"official English PDF sha256 mismatch at {PDF_PATH}: "
            f"expected {EXPECTED_PDF_SHA256}, got {actual_sha256}"
        )
        raise SystemExit(1)

    ast = json.loads((NORM_DIR / "constitution_ast.json").read_text())
    pages_clean = json.loads((NORM_DIR / "pages_clean.json").read_text())
    rules_data = json.loads((NORM_DIR / "typed_rules.json").read_text())
    rules = rules_data["rules"]

    # Build lookup maps from ProvisionId -> authoritative operative text, footnotes, parent
    prov_text_map, prov_footnote_map, prov_parent_map = build_prov_text_maps(ast)

    # 1. AST check
    ast_exact_matches = 0
    ast_match_in_node_footnote = 0
    ast_mismatches: list[dict] = []
    placeholders = 0

    for r in rules:
        q = norm_ws(r["verbatim_quote"])
        if not q or "TODO" in q or "PLACEHOLDER" in q or q == "...":
            placeholders += 1
        prov_id = r["source_provision"]
        src = prov_text_map.get(prov_id, "")
        fn_src = prov_footnote_map.get(prov_id, "")
        if q and q in src:
            ast_exact_matches += 1
        elif q and q in fn_src:
            ast_match_in_node_footnote += 1
        else:
            ast_mismatches.append({
                "rule_id": r["rule_id"],
                "source_provision": prov_id,
                "quote": q[:120],
                "source_preview": src[:120],
            })

    # 2. Lean check
    lean_quotes_checked = 0
    lean_mismatches: list[dict] = []
    rule_quote_by_id = {r["rule_id"]: r["verbatim_quote"] for r in rules}
    for p in sorted(RULES_DIR.glob("RulesBatch*.lean")):
        txt = p.read_text()
        for m in re.finditer(r'ruleId := "(R-\d+)".*?verbatimQuote := "((?:[^"\\]|\\.)*)"', txt):
            lean_quotes_checked += 1
            rid = m.group(1)
            lq = m.group(2).replace('\\"', '"').replace("\\\\", "\\")
            jq = rule_quote_by_id.get(rid)
            if jq != lq:
                lean_mismatches.append({
                    "rule_id": rid,
                    "json_quote": (jq or "")[:120],
                    "lean_quote": lq[:120],
                })

    # 3. PDF check (node-page-scoped, PDF-only-skips-only L5)
    prov_pages, prov_note_pages, prov_fn_text = build_prov_page_map(ast, pages_clean)
    pdf_pages = build_pdf_pages(PDF_PATH, pages_clean)
    level_counts: dict[str, int] = {lv: 0 for lv in LEVELS}
    level_counts["short_whole_unit"] = 0
    level_counts["flagged_unverifiable"] = 0
    level_counts["unverifiable_short"] = 0
    level_counts["not_found"] = 0
    short_whole_unit: list[dict] = []
    flagged_unverifiable: list[dict] = []
    scope_fallback_pages: list[dict] = []
    not_found: list[dict] = []
    unverifiable_short: list[dict] = []

    for r in rules:
        fb_flag: list[bool] = []
        lv = match_quote(
            r["verbatim_quote"],
            r["source_provision"],
            pdf_pages,
            prov_pages,
            prov_note_pages,
            prov_fn_text,
            prov_text_map=prov_text_map,
            quote_unverifiable=bool(r.get("quote_unverifiable")),
            prov_parent_map=prov_parent_map,
            scope_fallback_out=fb_flag,
        )
        level_counts[lv] = level_counts.get(lv, 0) + 1
        entry = {
            "rule_id": r["rule_id"],
            "source_provision": r["source_provision"],
            "quote": norm_ws(r["verbatim_quote"])[:160],
        }
        if fb_flag:
            scope_fallback_pages.append({**entry, "level": lv})
        if lv == "short_whole_unit":
            short_whole_unit.append(entry)
        elif lv == "flagged_unverifiable":
            flagged_unverifiable.append(entry)
        elif lv == "not_found":
            not_found.append(entry)
        elif lv == "unverifiable_short":
            unverifiable_short.append(entry)

    strict_l0 = level_counts["L0"]
    words_in_order_looser = sum(level_counts[lv] for lv in ("L1", "L2", "L3", "L4", "L5"))
    total_matched = strict_l0 + words_in_order_looser + level_counts["short_whole_unit"]

    unallowed_scope_fallback = [
        item for item in scope_fallback_pages if item["rule_id"] not in SCOPE_FALLBACK_ALLOWLIST
    ]

    gate_passed = (
        len(ast_mismatches) == 0
        and placeholders == 0
        and len(lean_mismatches) == 0
        and lean_quotes_checked == len(rules)
        and len(not_found) == 0
        and len(unverifiable_short) == 0
        and len(unallowed_scope_fallback) == 0
    )

    report = {
        "total_rules": len(rules),
        "ast_check": {
            "ast_exact_matches": ast_exact_matches,
            "ast_match_in_node_footnote": ast_match_in_node_footnote,
            "placeholders": placeholders,
            "ast_mismatches_count": len(ast_mismatches),
            "ast_mismatches": ast_mismatches,
        },
        "lean_check": {
            "lean_quotes_checked": lean_quotes_checked,
            "lean_mismatches_count": len(lean_mismatches),
            "lean_mismatches": lean_mismatches,
        },
        "pdf_check": {
            "pdf_path": str(PDF_PATH.relative_to(ROOT)),
            "pdf_sha256": actual_sha256,
            "strict_verbatim_L0": strict_l0,
            "words_in_order_L1_to_L5": words_in_order_looser,
            "short_whole_unit_count": len(short_whole_unit),
            "flagged_unverifiable_count": len(flagged_unverifiable),
            "scope_fallback_pages_count": len(scope_fallback_pages),
            "scope_fallback_rule_ids": [item["rule_id"] for item in scope_fallback_pages],
            "unallowed_scope_fallback_count": len(unallowed_scope_fallback),
            "total_matched": total_matched,
            "unverifiable_short_count": len(unverifiable_short),
            "not_found_count": len(not_found),
            "level_counts": level_counts,
            "short_whole_unit": short_whole_unit,
            "flagged_unverifiable": flagged_unverifiable,
            "scope_fallback_pages": scope_fallback_pages,
            "unverifiable_short": unverifiable_short,
            "not_found": not_found,
        },
        "gate_passed": gate_passed,
    }
    (NORM_DIR / "quote_audit_report.json").write_text(json.dumps(report, indent=2, ensure_ascii=False))

    print("Quote Fidelity Audit Summary")
    print("=" * 64)
    print(f"Total rules:                     {len(rules)}")
    print(f"AST check:                       {ast_exact_matches} operative, {ast_match_in_node_footnote} node footnote, {len(ast_mismatches)} unexplained mismatches, {placeholders} placeholders")
    print(f"Lean check:                      {lean_quotes_checked} checked, {len(lean_mismatches)} mismatches")
    print(f"PDF check (verbatim L0):         {strict_l0}/{len(rules)}")
    print(f"PDF check (words in order L1-L5):{words_in_order_looser}/{len(rules)}")
    print(f"PDF check (short_whole_unit):    {len(short_whole_unit)}/{len(rules)}")
    print(
        f"PDF check (total matched):       {total_matched}/{len(rules)} "
        f"(flagged_unverifiable: {len(flagged_unverifiable)}, "
        f"unverifiable_short: {len(unverifiable_short)}, not_found: {len(not_found)})"
    )
    print("-" * 64)
    print("PDF level breakdown:")
    print(f"  L0 (verbatim, whitespace-only):        {level_counts['L0']}")
    print(f"  L1 (words in order, unicode fold):     {level_counts['L1']}")
    print(f"  L2 (words in order, alnum lowercase):  {level_counts['L2']}")
    print(f"  L3 (words in order, markup stripped):  {level_counts['L3']}")
    print(f"  L4 (words in order, body/columns):     {level_counts['L4']}")
    print(f"  L5 (words in order, PDF-only skips):   {level_counts['L5']}")
    print(f"  short_whole_unit:                      {level_counts['short_whole_unit']}")
    print(f"  flagged_unverifiable:                  {level_counts['flagged_unverifiable']}")
    print(f"  scope_fallback_pages:                  {len(scope_fallback_pages)}")
    print(f"  unverifiable_short:                    {level_counts['unverifiable_short']}")
    print(f"  not_found:                             {level_counts['not_found']}")
    print("=" * 64)
    print(f"Gate passed: {gate_passed}")

    if scope_fallback_pages:
        print("PDF scope_fallback_pages (disclosed):")
        for item in scope_fallback_pages:
            print(f"  {item['rule_id']} ({item['source_provision']}, {item['level']}): {item['quote']}")

    if flagged_unverifiable:
        print("PDF flagged_unverifiable (disclosed):")
        for item in flagged_unverifiable:
            print(f"  {item['rule_id']} ({item['source_provision']}): {item['quote']}")

    if not gate_passed:
        if ast_mismatches:
            print("AST unexplained mismatches:")
            for item in ast_mismatches:
                print(f"  {item['rule_id']} ({item['source_provision']}): {item['quote']}")
        if lean_mismatches:
            print("Lean mismatches:")
            for item in lean_mismatches:
                print(f"  {item['rule_id']}")
        if unverifiable_short:
            print("PDF unverifiable_short:")
            for item in unverifiable_short:
                print(f"  {item['rule_id']} ({item['source_provision']}): {item['quote']}")
        if not_found:
            print("PDF not_found:")
            for item in not_found:
                print(f"  {item['rule_id']} ({item['source_provision']}): {item['quote']}")
        if unallowed_scope_fallback:
            print("PDF unallowed scope_fallback_pages:")
            for item in unallowed_scope_fallback:
                print(f"  {item['rule_id']} ({item['source_provision']}, {item['level']}): {item['quote']}")
        raise SystemExit(1)


if __name__ == "__main__":
    main()
