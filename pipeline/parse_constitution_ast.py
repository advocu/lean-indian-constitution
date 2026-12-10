#!/usr/bin/env python3
"""
Parse clean pages (sources/normalized/pages_clean.json) and TOC (toc_index.json)
into the canonical Indian Constitutional AST (sources/normalized/constitution_ast.json).
"""

from __future__ import annotations

import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
NORM_DIR = ROOT / "sources" / "normalized"

ORDINAL_TO_NUM = {
    "FIRST": 1, "SECOND": 2, "THIRD": 3, "FOURTH": 4,
    "FIFTH": 5, "SIXTH": 6, "SEVENTH": 7, "EIGHTH": 8,
    "NINTH": 9, "TENTH": 10, "ELEVENTH": 11, "TWELFTH": 12,
}

def is_whole_node_struck_down(fn: dict) -> bool:
    """Return True when a judicially_invalidated footnote strikes down the whole node."""
    if fn.get("action_type") != "judicially_invalidated":
        return False
    raw = (fn.get("raw_footnote_text") or "").lstrip().lower()
    # Partial substitutions ("Subs. by ... for ..."), struck-down omissions ("... omitted by ..."),
    # and partial word invalidations ("the words in italics struck down ...") do not invalidate the whole node.
    if raw.startswith("subs.") or "was omitted by" in raw or "words in italics struck down" in raw:
        return False
    return True


# Known judicial invalidations without an attached judicially_invalidated footnote in the PDF:
JUDICIALLY_STRUCK_DOWN_SUBDIVS = {
    # OPEN: PDF printed p. 183 / physical p. 214 has only fn 1:
    # "1. Ins. by the Constitution (Forty-second Amendment) Act, 1976, s. 46 (w.e.f. 3-1-1977)."
    # and printed p. 183-184 / physical p. 214-215 prints "(d) exclude the jurisdiction of all courts, except
    # the jurisdiction of the Supreme Court under article 136, with respect to the disputes or complaints
    # referred to in clause (1);" with no judicial invalidation note.
    "art/323A/cl/2/scl/d",
    # OPEN: PDF printed p. 184-185 / physical p. 215-216 has only fn 1-3 (75th Amendment Act, 1993) and prints
    # "(d) exclude the jurisdiction of all courts, except the jurisdiction of the Supreme Court under article 136,
    # with respect to all or any of the matters falling within the jurisdiction of the said tribunals;" with no
    # judicial invalidation note.
    "art/323B/cl/3/scl/d",
}
# Part IXB co-operative societies (state co-op provisions struck down in UOI v. Rajendra N. Shah, 2021;
# 243ZR multi-State co-ops and 243ZS Union territories upheld; no PDF footnote in Sept 2026 edition).
# Art. 31C: PDF p49 / printed p18, fn 4 & 6 (Kesavananda Bharati AIR 1973 SC 1461 / Minerva Mills AIR 1980 SC 1789).
PARTIAL_STRUCK_DOWN_ARTICLES = {
    "31C", "243ZH", "243Z-I", "243ZJ", "243ZK", "243ZL", "243ZM", "243ZN", "243Z-O", "243ZP", "243ZQ", "243ZT",
}

WORDS_TO_INT = {
    "First": 1, "Second": 2, "Third": 3, "Fourth": 4, "Fifth": 5, "Sixth": 6,
    "Seventh": 7, "Eighth": 8, "Ninth": 9, "Tenth": 10, "Eleventh": 11, "Twelfth": 12,
    "Thirteenth": 13, "Fourteenth": 14, "Fifteenth": 15, "Sixteenth": 16, "Seventeenth": 17,
    "Eighteenth": 18, "Nineteenth": 19, "Twentieth": 20, "Twenty-first": 21, "Twenty-second": 22,
    "Twenty-third": 23, "Twenty-fourth": 24, "Twenty-fifth": 25, "Twenty-sixth": 26,
    "Twenty-seventh": 27, "Twenty-eighth": 28, "Twenty-ninth": 29, "Thirtieth": 30,
    "Thirty-first": 31, "Thirty-second": 32, "Thirty-third": 33, "Thirty-fourth": 34,
    "Thirty-fifth": 35, "Thirty-sixth": 36, "Thirty-seventh": 37, "Thirty-eighth": 38,
    "Thirty-ninth": 39, "Fortieth": 40, "Forty-first": 41, "Forty-second": 42,
    "Forty-third": 43, "Fortythird": 43, "Forty-fourth": 44, "Forty-fifth": 45, "Forty-sixth": 46,
    "Forty-seventh": 47, "Forty-eighth": 48, "Forty-ninth": 49, "Fiftieth": 50,
    "Fifty-first": 51, "Fifty-second": 52, "Fifty-third": 53, "Fifty-fourth": 54,
    "Fifty-fifth": 55, "Fifty-sixth": 56, "Fifty-seventh": 57, "Fifty-eighth": 58,
    "Fifty-ninth": 59, "Sixtieth": 60, "Sixty-first": 61, "Sixty-second": 62,
    "Sixty-third": 63, "Sixty-fourth": 64, "Sixty-fifth": 65, "Sixty-sixth": 66,
    "Sixty-seventh": 67, "Sixty-eighth": 68, "Sixty-ninth": 69, "Seventieth": 70,
    "Seventy-first": 71, "Seventy-second": 72, "Seventy-third": 73, "Seventy-fourth": 74,
    "Seventy-fifth": 75, "Seventy-sixth": 76, "Seventy-seventh": 77, "Seventy-eighth": 78,
    "Seventy-ninth": 79, "Eightieth": 80, "Eighty-first": 81, "Eighty-second": 82,
    "Eighty-third": 83, "Eighty-fourth": 84, "Eighty-fifth": 85, "Eighty-sixth": 86,
    "Eighty-seventh": 87, "Eighty-eighth": 88, "Eighty-ninth": 89, "Ninetieth": 90,
    "Ninety-first": 91, "Ninety-second": 92, "Ninety-third": 93, "Ninety-fourth": 94,
    "Ninety-fifth": 95, "Ninety-sixth": 96, "Ninety-seventh": 97, "Ninety-eighth": 98,
    "Ninety-ninth": 99, "One Hundredth": 100, "One Hundred and First": 101,
    "One Hundred and Second": 102, "One Hundred and Third": 103,
    "One Hundred and Fourth": 104, "One Hundred and Fifth": 105,
    "One Hundred and Sixth": 106,
}
WORDS_TO_INT_LOWER = {k.lower(): v for k, v in WORDS_TO_INT.items()}


def normalize_art_id(raw_id: str) -> str:
    """Canonicalize 243I -> 243-I, 243O -> 243-O, 243ZI -> 243Z-I, 243ZO -> 243Z-O, 371I -> 371-I."""
    mapping = {
        "243I": "243-I",
        "243O": "243-O",
        "243ZI": "243Z-I",
        "243ZO": "243Z-O",
        "371I": "371-I",
    }
    return mapping.get(raw_id, raw_id)


def _parse_unit_num_key(raw: str) -> tuple[int, int, str]:
    """Parse a unit number ('20', '20A', '12AA', 'ba') into a comparable sort key."""
    s = raw.strip().strip("()").upper()
    m = re.match(r"^(\d+)([A-Z]*)$", s)
    if m:
        return (0, int(m.group(1)), m.group(2))
    return (1, 0, s)


def _extract_fn_unit_constraints(fn_text: str) -> dict[str, list[tuple]]:
    """
    Extract explicit unit-range or unit-list constraints from a footnote's text
    for unit kinds ('entry', 'para', 'cl', 'scl').
    SW-067: Only applies to notes that describe the bracket's own inserted/added
    content ("Ins.", "added"), never to "Subs. ... for <units>" notes (which
    name the replaced units, not the bracket's extent).
    """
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
                after_kw = seg[seg.find(" "):]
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
    """
    SW-056 / SW-065 / SW-067 range clamp: if an insertion/addition footnote names
    an explicit range or list of a unit kind ('Entries X to Y', 'paragraphs X and Y',
    'cls. (x) and (y)', 'sub-cls. ...', or singular 'Paragraph X ins.'), never attach
    it via bracket sharing to a unit whose own number or enclosing parent unit lies
    outside the named range.
    """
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


def strip_editorial_brackets_with_markers(annotated_text: str) -> tuple[str, list[tuple[int, str, int | None]]]:
    """
    Strip footnote tags `⟪fn:...⟫` and editorial brackets `[` ... `]` introduced by
    footnote annotations while preserving non-editorial square brackets like `[Articles 1 and 4]`.
    Also returns a list of `(char_offset_in_output, marker_str, bracket_end_in_output)`
    for each `⟪fn:...⟫` tag, where `bracket_end_in_output` is the closing `]` offset when
    the tag is immediately followed by a closed editorial `[`, else `None`.
    """
    # Track bracket stack: (True, marker_idx) = editorial bracket preceded by ⟪fn:...⟫, (False, None) = literal
    out: list[str] = []
    raw_markers: list[list] = []
    stack: list[tuple[bool, int | None]] = []
    i = 0
    n = len(annotated_text)
    while i < n:
        if annotated_text.startswith("⟪fn:", i):
            end = annotated_text.find("⟫", i)
            if end != -1:
                mk_idx = len(raw_markers)
                raw_markers.append([len(out), None, annotated_text[i + 4 : end]])
                # Check if immediately followed by '['
                j = end + 1
                if j < n and annotated_text[j] == "[":
                    stack.append((True, mk_idx))
                    i = j + 1
                    continue
                i = end + 1
                continue
        ch = annotated_text[i]
        if ch == "[":
            stack.append((False, None))
            out.append(ch)
        elif ch == "]":
            if stack:
                is_ed, mk_idx = stack.pop()
                if is_ed and mk_idx is not None:
                    raw_markers[mk_idx][1] = len(out)
                if not is_ed:
                    out.append(ch)
            else:
                out.append(ch)
        else:
            out.append(ch)
        i += 1

    # Collapse [ \t]+ to " " and " *\n *" to "\n", remapping marker offsets
    collapsed: list[str] = []
    pos_map: dict[int, int] = {}
    idx = 0
    m = len(out)
    while idx < m:
        ch = out[idx]
        if ch in (" ", "\t"):
            # Look ahead to see if this space run precedes '\n'
            j = idx
            while j < m and out[j] in (" ", "\t"):
                j += 1
            if j < m and out[j] == "\n":
                for k in range(idx, j):
                    pos_map[k] = len(collapsed)
                idx = j
                continue
            # Otherwise collapse run to single ' '
            pos_map[idx] = len(collapsed)
            collapsed.append(" ")
            for k in range(idx + 1, j):
                pos_map[k] = len(collapsed)
            idx = j
        elif ch == "\n":
            pos_map[idx] = len(collapsed)
            collapsed.append("\n")
            idx += 1
            while idx < m and out[idx] in (" ", "\t"):
                pos_map[idx] = len(collapsed)
                idx += 1
        else:
            pos_map[idx] = len(collapsed)
            collapsed.append(ch)
            idx += 1
    pos_map[m] = len(collapsed)

    s = "".join(collapsed)
    ltrim = len(s) - len(s.lstrip())
    rtrim = len(s.rstrip())
    txt = s.strip()

    def _map_pos(pos: int) -> int:
        cpos = pos_map[pos]
        fp = max(0, min(len(txt), cpos - ltrim))
        if rtrim < cpos:
            fp = len(txt)
        return fp

    mapped_markers: list[tuple[int, str, int | None]] = []
    for pos, end_pos, mk in raw_markers:
        mapped_end = _map_pos(end_pos) if end_pos is not None else None
        mapped_markers.append((_map_pos(pos), mk, mapped_end))

    return txt, mapped_markers


def strip_editorial_brackets(annotated_text: str) -> str:
    """
    Strip footnote tags `⟪fn:...⟫` and editorial brackets `[` ... `]` introduced by
    footnote annotations while preserving non-editorial square brackets like `[Articles 1 and 4]`.
    """
    return strip_editorial_brackets_with_markers(annotated_text)[0]


def join_wrapped_lines(lines: list[str]) -> str:
    """Join PDF wrapped lines cleanly, handling hyphenated line breaks."""
    buf = ""
    for line in lines:
        s = line.strip()
        if not s:
            continue
        if not buf:
            buf = s
        elif buf.endswith("-") and not buf.endswith("—") and not buf.endswith("–"):
            # Hyphenated word wrap (check common prefixes like co-operative or sub-clause)
            first_word = s.split()[0] if s.split() else ""
            if (
                (first_word and first_word[0].isupper())
                or re.match(r"^(operative|operation|clause|paragraph|item|section|ordinate|proprietary|ex|non|anti|re|pre|post|vice|sub|un)", first_word, re.IGNORECASE)
                or buf.lower().endswith(("co-", "sub-", "non-", "ex-", "anglo-", "re-", "pre-", "inter-", "anti-", "self-", "vice-", "by-"))
            ):
                buf = buf + s
            else:
                buf = buf[:-1] + s
        else:
            buf = buf + " " + s
    return re.sub(r"\s+", " ", buf).strip()


def _normalize_letter_spacing(text: str) -> str:
    """Collapse letter-spaced runs (e.g. 'i n s .', 'A c t', 'K a s h m i r') in PDF footnotes."""
    s = re.sub(
        r"(?<![A-Za-z0-9])[A-Za-z](?:\s+[a-z])+(?![A-Za-z0-9])",
        lambda m: m.group(0).replace(" ", ""),
        text,
    )
    s = re.sub(
        r"(?<![A-Za-z0-9])[A-Z](?:\s+[A-Z]){2,}(?![A-Za-z0-9])",
        lambda m: m.group(0).replace(" ", ""),
        s,
    )
    s = re.sub(r"\(\s+", "(", s)
    s = re.sub(r"\s+([,\.])", r"\1", s)
    return s


def parse_footnote_provenance(fn_text: str, marker: str, page: int) -> dict:
    """Parse an official Legislative Department footnote into structured provenance metadata."""
    t = fn_text.strip()
    norm_t = _normalize_letter_spacing(t)
    tl = norm_t.lower()
    # PDF p262 / printed p231, C.O. 273: Art. 370 substituted w.e.f. 6-8-2019
    if page == 262 and "c.o. 273" in tl and "article 370" in tl:
        return {
            "page": page,
            "marker": marker,
            "origin_kind": "presidentialOrder",
            "amendment_number": None,
            "amendment_year": 2019,
            "amending_section": "C.O. 273",
            "action_type": "substituted",
            "effective_date": "6-8-2019",
            "raw_footnote_text": t,
        }

    # If the footnote describes an earlier action followed by "subsequently ..."
    # or "and further subs./amended ...", parse the operative (latest) clause
    # while keeping the full raw_footnote_text.
    subseq_matches = list(
        re.finditer(
            r"(?:\bsubsequently\b|\band\s+further\s+(subs\.|substituted\b|amended\b|omitted\b))",
            norm_t,
            re.IGNORECASE,
        )
    )
    if subseq_matches:
        last_m = subseq_matches[-1]
        cut_pos = last_m.start(1) if last_m.group(1) is not None else last_m.end()
        parse_t = norm_t[cut_pos:].strip()
    else:
        parse_t = norm_t
    parse_tl = parse_t.lower()

    action = "editorial_note"
    if not parse_tl.startswith("see "):
        if parse_tl.startswith(("ins.", "added", "part ")) or " ins. by" in parse_tl or " added by" in parse_tl:
            action = "inserted"
        elif parse_tl.startswith(("subs.", "substituted", "amended", "for ")) or " subs. by" in parse_tl or " amended by" in parse_tl:
            action = "substituted"
        elif "omitted" in parse_tl or "deleted" in parse_tl:
            action = "omitted"
        elif "repealed" in parse_tl or parse_tl.startswith("rep."):
            action = "repealed"
        elif "renumbered" in parse_tl or "re-lettered" in parse_tl:
            action = "renumbered"
        elif "c.o." in parse_tl or "constitution (application" in parse_tl:
            action = "presidential_order"

    if "struck down" in tl or "unconstitutional and void" in tl or "declared invalid" in tl:
        action = "judicially_invalidated"

    amend_num = None
    am_matches = list(
        re.finditer(r"Constitution\s*\(([^)]+?)\s+Amendment\)\s*Act,\s*(\d{4})", parse_t, re.IGNORECASE)
    )
    m_am = am_matches[0] if am_matches else None
    year = None
    if m_am:
        word_num = re.sub(r"\s+", " ", m_am.group(1)).strip().lower()
        amend_num = WORDS_TO_INT_LOWER.get(word_num) or WORDS_TO_INT_LOWER.get(word_num.replace("-", " "))
        year = int(m_am.group(2))
    else:
        m_yr = re.search(r"\b(19\d{2}|20\d{2})\b", parse_t)
        if m_yr:
            year = int(m_yr.group(1))

    sec_scope = parse_t[m_am.end() :] if m_am else parse_t
    m_sec = re.search(
        r"(?:,\s*|\)\s+|\bby\s+)(ss?\.\s*\d[\dA-Za-z\(\)]*(?:\s+and\s+(?:[A-Za-z]+\s+)?Sch\.)?)",
        sec_scope,
    )
    if not m_sec and m_am:
        m_sec = re.search(
            r"(?:,\s*|\)\s+|\bby\s+)(ss?\.\s*\d[\dA-Za-z\(\)]*(?:\s+and\s+(?:[A-Za-z]+\s+)?Sch\.)?)",
            parse_t,
        )
    sec = m_sec.group(1).strip() if m_sec else ""

    m_wef = re.search(r"\(w\.e\.f\.\s*([^)]+)\)", parse_t)
    wef = m_wef.group(1).strip() if m_wef else ("date_yet_to_be_notified" if "date yet to be notified" in parse_tl or "date to be notified" in parse_tl else "")

    origin_kind = None
    if amend_num is not None:
        origin_kind = "amendmentAct"
    elif action == "presidential_order" or "c.o." in parse_tl or "constitution (application" in parse_tl or "removal of difficulties" in parse_tl:
        origin_kind = "presidentialOrder"
    elif action == "judicially_invalidated":
        origin_kind = "judicialInvalidation"
    elif (
        "reorganisation" in parse_tl
        or "alteration of" in parse_tl
        or "merger of" in parse_tl
        or re.search(r"\bact,\s*\d{4}\s*\(\d+\s+of\s+\d{4}\)", parse_tl)
    ):
        origin_kind = "statutoryReorganisation"

    return {
        "page": page,
        "marker": marker,
        "origin_kind": origin_kind,
        "amendment_number": amend_num,
        "amendment_year": year,
        "amending_section": sec,
        "action_type": action,
        "effective_date": wef,
        "raw_footnote_text": t,
    }


def parse_subdivisions(art_id: str, body_text: str, base_offset: int = 0) -> dict:
    """
    Parse an Article's operative text (after marginal heading) into clauses, sub-clauses,
    items, provisos, and explanations.
    """
    # Strip leading "—"
    stripped_left = body_text.lstrip("—–- ").lstrip()
    text_offset = base_offset + (len(body_text) - len(stripped_left))
    text = body_text.lstrip("—–- ").strip()
    clauses: list[dict] = []
    sub_clauses: list[dict] = []
    provisos: list[dict] = []
    explanations: list[dict] = []

    if not text or ("Omitted by" in text and len(text) < 220 and not text.startswith("(1)")):
        return {
            "clauses": clauses,
            "sub_clauses": sub_clauses,
            "provisos": provisos,
            "explanations": explanations,
        }

    # Split top-level clauses (1), (1A), (2), ... only at genuine clause starts (never inline citations like "clause (1) of")
    cl_matches = list(re.finditer(r"(?:^|(?<=[\s\.\;\:\—\]]))\((\d+[A-Z]*)\)(?:\s+|(?=\([a-z]+\))|(?=\*))", text))
    # Filter plausible clause sequence (starts with 1 or 1A, strictly incremental digits, not inline citation)
    valid_cl: list[re.Match] = []
    last_num = 0
    for m in cl_matches:
        prefix = text[max(0, m.start() - 32) : m.start()].lower()
        suffix = text[m.end() : m.end() + 18]
        if re.search(r"(?:clause|clauses|article|articles|section|sub-section|para|paragraph|item|entry)\s*$", prefix):
            continue
        if re.match(r"^(?:of\s+|and\s+\(|or\s+\(|,\s*\()", suffix):
            continue
        c_str = m.group(1)
        c_num = int(re.match(r"^\d+", c_str).group(0))
        if c_num <= 30 and ((not valid_cl and (c_num == 1 or (c_num == 2 and text[m.end():].lstrip().startswith("*")))) or (valid_cl and last_num <= c_num <= last_num + 2)):
            valid_cl.append(m)
            last_num = c_num

    def extract_sub_units(parent_id: str, seg_text: str, seg_offset: int = 0) -> tuple[list[dict], list[dict], list[dict], list[dict]]:
        scls: list[dict] = []
        provs: list[dict] = []
        expls: list[dict] = []

        # Extract Provisos and Explanations positions
        for idx_e, em in enumerate(re.finditer(r"(?:^|\s)(Explanation(?:\s+\d+|\s+[IVX]+)?\.?—)", seg_text), start=1):
            start = em.start(1)
            # slice until next Explanation or end
            expls.append({
                "id": f"{parent_id}/expl/{idx_e}",
                "label": em.group(1).rstrip("—. "),
                "start_offset": start,
            })

        for idx_p, pm in enumerate(re.finditer(r"(?:^|\s)(Provided(?:\s+further|\s+also)?\s+that\b)", seg_text), start=1):
            provs.append({
                "id": f"{parent_id}/proviso/{idx_p}",
                "label": f"Proviso {idx_p}",
                "start_offset": pm.start(1),
            })

        # Fill slices for provisos and explanations
        cuts = sorted(
            [(p["start_offset"], "proviso", p) for p in provs]
            + [(e["start_offset"], "expl", e) for e in expls],
            key=lambda x: x[0],
        )
        for ci, (off, kind, obj) in enumerate(cuts):
            end_off = cuts[ci + 1][0] if ci + 1 < len(cuts) else len(seg_text)
            obj["text"] = seg_text[off:end_off].strip()
            obj["_span"] = (seg_offset + off, seg_offset + end_off)
            del obj["start_offset"]

        # Extract sub-clauses (a), (aa), (b), ...
        scl_matches = list(re.finditer(r"(?:^|(?<=[\s\—\;\:\]]))(?:\(([a-z]{1,2})\))(?:\s+|(?=\([ivx]+\))|(?=\*))", seg_text))
        seen_scl: set[str] = set()
        valid_scl: list[re.Match] = []
        for sm in scl_matches:
            prefix_s = seg_text[max(0, sm.start() - 28) : sm.start()].lower()
            if re.search(r"(?:sub-clause|clause|clauses|item|items|paragraph)\s*$", prefix_s):
                continue
            lbl = sm.group(1)
            # Roman items (ii), (iii), (iv), (vi)..(xii) are never alphabetical sub-clauses
            if lbl in {"ii", "iii", "iv", "vi", "vii", "viii", "ix", "xi", "xii"}:
                continue
            if lbl == "i" and "h" not in seen_scl:
                continue
            if lbl == "v" and "u" not in seen_scl:
                continue
            if lbl == "x" and "w" not in seen_scl:
                continue
            if lbl not in seen_scl:
                seen_scl.add(lbl)
                valid_scl.append(sm)

        root_items: list[dict] = []
        if not valid_scl:
            it_matches = list(re.finditer(r"(?:^|(?<=[\s\—\;]))\(([ivx]+)\)\s+", seg_text))
            for ii, im in enumerate(it_matches):
                prefix_i = seg_text[max(0, im.start() - 24) : im.start()].lower()
                if re.search(r"(?:item|sub-clause|clause)\s*$", prefix_i):
                    continue
                i_start = im.start()
                i_end = it_matches[ii + 1].start() if ii + 1 < len(it_matches) else (cuts[0][0] if cuts and cuts[0][0] > i_start else len(seg_text))
                root_items.append({
                    "id": f"{parent_id}/item/{im.group(1)}",
                    "label": f"({im.group(1)})",
                    "text": seg_text[i_start:i_end].strip(),
                    "_span": (seg_offset + i_start, seg_offset + i_end),
                })

        for si, sm in enumerate(valid_scl):
            lbl = sm.group(1)
            s_start = sm.start()
            next_expl = min((off for off, kind, _ in cuts if kind == "expl" and off > s_start), default=len(seg_text))
            if si + 1 < len(valid_scl):
                s_end = min(valid_scl[si + 1].start(), next_expl)
            else:
                s_end = cuts[0][0] if cuts and cuts[0][0] > s_start else len(seg_text)
            # In art/368/cl/2 (printed p228-229 / phys p259-260), the proviso contains (a)-(e)
            # followed by the main ratification sentence ("the amendment shall also require...");
            # keep (e) to its own clause and leave the ratification tail on proviso/1 and cl/2.
            if parent_id == "art/368/cl/2" and lbl == "e":
                tail_m = re.search(r",\s+the amendment shall also require\b", seg_text[s_start:s_end])
                if tail_m:
                    s_end = s_start + tail_m.start() + 1
            s_raw = seg_text[s_start:s_end]
            s_text = s_raw.strip()
            s_text_offset = seg_offset + s_start + (len(s_raw) - len(s_raw.lstrip()))
            scl_id = f"{parent_id}/scl/{lbl}"
            # Items (i), (ii), ... inside sub-clause
            items: list[dict] = []
            it_matches = list(re.finditer(r"(?:^|(?<=[\s\—\;]))\(([ivx]+)\)\s+", s_text))
            for ii, im in enumerate(it_matches):
                i_start = im.start()
                i_end = it_matches[ii + 1].start() if ii + 1 < len(it_matches) else len(s_text)
                items.append({
                    "id": f"{scl_id}/item/{im.group(1)}",
                    "label": f"({im.group(1)})",
                    "text": s_text[i_start:i_end].strip(),
                    "_span": (s_text_offset + i_start, s_text_offset + i_end),
                })
            scls.append({
                "id": scl_id,
                "label": f"({lbl})",
                "text": s_text,
                "_span": (seg_offset + s_start, seg_offset + s_end),
                "items": items,
            })

        return scls, provs, expls, root_items

    root_items_all: list[dict] = []
    if valid_cl:
        for ci, cm in enumerate(valid_cl):
            cl_label = cm.group(1)
            c_start = cm.start()
            c_end = valid_cl[ci + 1].start() if ci + 1 < len(valid_cl) else len(text)
            c_raw = text[c_start:c_end]
            c_text = c_raw.strip()
            c_text_offset = text_offset + c_start + (len(c_raw) - len(c_raw.lstrip()))
            cl_id = f"art/{art_id}/cl/{cl_label}"
            scls, provs, expls, r_items = extract_sub_units(cl_id, c_text, c_text_offset)
            clauses.append({
                "id": cl_id,
                "label": f"({cl_label})",
                "text": c_text,
                "_span": (text_offset + c_start, text_offset + c_end),
                "sub_clauses": scls,
                "items": r_items,
                "provisos": provs,
                "explanations": expls,
            })
    else:
        scls, provs, expls, r_items = extract_sub_units(f"art/{art_id}", text, text_offset)
        sub_clauses.extend(scls)
        root_items_all.extend(r_items)
        provisos.extend(provs)
        explanations.extend(expls)

    return {
        "clauses": clauses,
        "sub_clauses": sub_clauses,
        "items": root_items_all,
        "provisos": provisos,
        "explanations": explanations,
    }


def is_star_only_body(unit_text: str) -> bool:
    """Return True if unit_text, after stripping footnote markers, brackets, and leading label, is only asterisks."""
    t = re.sub(r"⟪fn:[^⟫]+⟫", "", unit_text)
    t = t.replace("[", "").replace("]", "").strip()
    t = re.sub(r"^(?:\(\d+[A-Z]*\)|\([a-z]{1,2}\)|\([ivx]+\)|\d+[A-Z]*\.)\s*", "", t)
    t = re.sub(r"\s+", "", t)
    return bool(t) and all(ch == "*" for ch in t)


def _unit_name_pattern(unit_id: str) -> str | None:
    """Build a case-insensitive regex matching how footnotes name unit_id."""
    parts = unit_id.split("/")
    if len(parts) >= 2 and parts[-2] == "cl":
        return rf"(?:cl\.|clause)\s*\({re.escape(parts[-1])}\)"
    if len(parts) >= 2 and parts[-2] == "scl":
        return rf"(?:sub-clause|scl\.|entry)\s*\({re.escape(parts[-1])}\)"
    if len(parts) >= 2 and parts[-2] == "item":
        return rf"(?:item)\s*\({re.escape(parts[-1])}\)"
    if len(parts) >= 2 and parts[-2] == "para":
        return rf"(?:paragraph|para\.?)\s*{re.escape(parts[-1])}\b"
    if len(parts) >= 2 and parts[-2] == "entry":
        return rf"(?:entry|serial\s+number)\s*{re.escape(parts[-1])}\b"
    return None


def unit_has_omit_footnote(
    unit_id: str,
    unit_text: str,
    lines: list[dict],
    page_fn_map: dict[int, dict[str, dict]],
) -> bool:
    """Check whether the footnote attached to this unit (or naming it on the same page) mentions 'omitted'."""
    target = re.sub(r"[\[\]\s]+", "", re.sub(r"⟪fn:[^⟫]+⟫", "", unit_text))
    matched_lines = [l for l in lines if re.sub(r"[\[\]\s]+", "", l["clean"]) == target]
    if not matched_lines:
        matched_lines = [l for l in lines if target and target in re.sub(r"[\[\]\s]+", "", l["clean"])]

    for l in matched_lines:
        pg = l["page"]
        pg_fns = page_fn_map.get(pg, {})
        for m in l["markers"]:
            fn = pg_fns.get(m)
            if fn and "omitted" in fn["raw_footnote_text"].lower():
                return True

    # Fallback: unlinked footnote on the matched line's page that names the unit
    unit_pat = _unit_name_pattern(unit_id)
    if unit_pat:
        pages = {l["page"] for l in matched_lines}
        for pg in pages:
            for fn in page_fn_map.get(pg, {}).values():
                raw_fn = fn["raw_footnote_text"]
                if "omitted" in raw_fn.lower() and re.search(unit_pat, raw_fn, re.IGNORECASE):
                    return True
    return False


def _derive_schedule_unit_title(uid: str, text: str) -> str:
    """Derive a schedule unit's title strictly as a literal substring of its own text."""
    if "/para/" in uid:
        hm = re.match(r"^\s*[\[\*\s]*\d+[A-Z]*\.?\s*\]*\s*([^—\u23af\n]+?)\.(?:\]|)\s*[—\u23af]+", text)
        if hm:
            heading = hm.group(1).strip()
            if heading and heading in text:
                return heading

    if "/form/" in uid:
        rest = re.sub(r"^\s*\[+", "", text).strip()
    else:
        rest = re.sub(r"^\s*[\[\*\s]*(?:\d+[A-Z]*\.?\]?\s*)+", "", text).strip()
    if not rest or rest not in text:
        rest = text.strip()

    if len(rest) <= 80:
        return rest
    cut = rest[:80]
    if not rest[80].isspace() and " " in cut:
        cut = cut.rsplit(" ", 1)[0]
    return cut or rest[:80]


def parse_schedule(
    sch_num: int,
    sch_name: str,
    lines: list[dict],
    toc_summary: str,
    page_fn_map: dict[int, dict[str, dict]] | None = None,
) -> dict:
    """Parse an individual Schedule into header citations, sub-units/entries, and full text."""
    nonempty_lines = [l for l in lines if l["clean"].strip()]
    clean_lines = [l["clean"] for l in nonempty_lines]
    annot_lines = [l["annotated"] for l in nonempty_lines]
    raw_clean_text = join_wrapped_lines(clean_lines)
    annot_text = join_wrapped_lines(annot_lines)
    operative_text = strip_editorial_brackets(annot_text)

    # Enabling Article citation in header (first ~6 lines)
    header_blob = " ".join(clean_lines[:6])
    enabling_match = (
        re.search(r"\[((?:Articles?|See\s+article)[^\]]+)\]", header_blob, re.IGNORECASE)
        or re.search(r"\(((?:Articles?|See\s+article)(?:[^()]*|\([^()]*\))*)\)", header_blob, re.IGNORECASE)
    )
    enabling_raw = enabling_match.group(1).strip() if enabling_match else ""

    units: list[dict] = []
    line_owner: list[dict | None] = [None] * len(nonempty_lines)
    section_footnotes: dict[str, list[dict]] = {}
    if sch_num == 1:
        # States & Union Territories (two-column table: Name | Territories)
        sec = "states"
        cur_unit = None
        for i, l_obj in enumerate(nonempty_lines):
            s = l_obj["clean"].strip()
            if s.startswith("I. THE STATES"):
                sec = "states"
                cur_unit = None
                continue
            if s.startswith("II. THE UNION TERRITORIES"):
                sec = "uts"
                cur_unit = None
                continue
            if s in ("Name Territories", "Name", "Territories"):
                continue
            # Skip omitted-entry asterisk rows (* * * * *), except p289 deleted Entry 15 (Jammu and Kashmir)
            if not re.search(r"[A-Za-z0-9]", s):
                if sec == "states" and "*" in s and l_obj["page"] == 289 and not any(u["id"] == "sch/1/states/deleted/15" for u in units):
                    fn1 = page_fn_map.get(289, {}).get("1") if page_fn_map else None
                    del_text = fn1["raw_footnote_text"] if fn1 else (
                        "**Entry 15 relating to Jammu and Kashmir deleted by the Jammu and Kashmir "
                        "Reorganisation Act, 2019 (34 of 2019), s. 6 (w.e.f. 31-10-2019)."
                    )
                    units.append({
                        "id": "sch/1/states/deleted/15",
                        "section": "states",
                        "entry": "15",
                        "title": "Jammu and Kashmir",
                        "status": "omitted",
                        "page": 289,
                        "text": del_text,
                        "_left": [],
                        "_right": [],
                        "_glued_fns": [fn1] if fn1 else [],
                    })
                continue
            col_left = l_obj.get("col_left", s).strip()
            col_right = l_obj.get("col_right", "").strip()
            m2 = re.match(r"^(?:\[)*(\d+)\.\s*\]?\s*(.*)$", col_left)
            if m2 and int(m2.group(1)) <= 35:
                eid = m2.group(1)
                uid = f"sch/1/{sec}/entry/{eid}"
                if not any(u["id"] == uid for u in units):
                    ctx = " ".join(clean_lines[i : i + 3])
                    status = "omitted" if ("*" in ctx and not re.search(r"[A-Za-z]{3,}", m2.group(2))) else "inForce"
                    cur_unit = {
                        "id": uid,
                        "section": sec,
                        "entry": eid,
                        "status": status,
                        "_left": [col_left] if col_left else [],
                        "_right": [col_right] if col_right else [],
                    }
                    units.append(cur_unit)
            elif cur_unit is not None:
                if col_left:
                    cur_unit["_left"].append(col_left)
                if col_right:
                    cur_unit["_right"].append(col_right)
            line_owner[i] = cur_unit
        for u in units:
            if u["id"] == "sch/1/states/deleted/15":
                u.pop("_left", None)
                u.pop("_right", None)
                continue
            left_str = join_wrapped_lines(u.pop("_left", []))
            right_str = join_wrapped_lines(u.pop("_right", []))
            u["text"] = re.sub(r"\s+", " ", f"{left_str} {right_str}").strip()
    elif sch_num == 2:
        part = "A"
        cur_unit = None
        for i, l in enumerate(clean_lines):
            s = l.strip()
            mp = re.match(r"^PART\s+([A-E])\b", s)
            if mp:
                part = mp.group(1)
                cur_unit = None
                continue
            m = re.match(r"^(?:\[)*(\d+)\.\s*(.+)$", s)
            if m and int(m.group(1)) <= 20:
                eid = m.group(1)
                cur_unit = {"id": f"sch/2/part/{part}/para/{eid}", "part": part, "para": eid, "text": s}
                units.append(cur_unit)
            line_owner[i] = cur_unit
        if not any(u.get("part") == "B" for u in units):
            units.append({"id": "sch/2/part/B", "part": "B", "para": "B", "status": "omitted", "text": "PART B.—[Omitted by the Constitution (Seventh Amendment) Act, 1956, s. 29 and Sch.]"})
    elif sch_num == 3:
        cur_unit = None
        for i, l in enumerate(clean_lines):
            s = l.strip()
            m = re.match(r"^(?:\[)*([IVX]+(?:-[A-Z])?)\s*$", s)
            if m:
                cur_unit = {"id": f"sch/3/form/{m.group(1)}", "form": m.group(1), "text": s}
                units.append(cur_unit)
            elif cur_unit is not None:
                cur_unit["text"] += " " + s
            line_owner[i] = cur_unit
    elif sch_num == 4:
        cur_unit = None
        for i, l in enumerate(clean_lines):
            s = l.strip()
            # PDF p306 / printed p275: "Total 10[233]" row is outside entry 31; attach to sch/4 own_footnotes.
            if re.match(r"^Total\b", s):
                cur_unit = None
            else:
                m = re.match(r"^(?:\[)*(\d+)\.\s*\]?\s*(.*)$", s)
                if m and int(m.group(1)) <= 40:
                    eid = m.group(1)
                    if not any(u["entry"] == eid for u in units):
                        cur_unit = {"id": f"sch/4/entry/{eid}", "entry": eid, "text": s}
                        units.append(cur_unit)
            line_owner[i] = cur_unit
    elif sch_num in (5, 6, 10):
        part = "A"
        cur_para = None
        prev_num = 0
        in_table = False
        for i, l_obj in enumerate(nonempty_lines):
            s = l_obj["clean"].strip()
            pg = l_obj["page"]
            mp = re.match(r"^PART\s+([A-D])\b", s)
            if mp and sch_num == 5:
                part = mp.group(1)
                cur_para = None
                in_table = False
                continue
            if cur_para is not None and re.match(r"^TABLE\b", s):
                in_table = True
                cur_para["text"] += " " + s
                line_owner[i] = cur_para
                continue
            glued_fn = None
            pg_fns = page_fn_map.get(pg, {}) if page_fn_map else {}
            if s.startswith("-") and any("*" in mk for mk in l_obj.get("markers", [])) and re.match(r"^-\s*\d+[A-Z]*\.\s*[^\d]", s):
                s = s[1:].lstrip()
            m_br = re.match(r"^(\d+)(\[(?:\d+[A-Z]*)\.\s*[^\d].*)$", s)
            if m_br and (not page_fn_map or m_br.group(1) in pg_fns):
                mk = m_br.group(1)
                glued_fn = pg_fns.get(mk)
                s = m_br.group(2)
            m = re.match(r"^(?:\[|\*)*(\d+[A-Z]*)\.\s*([^\d].*)$", s)
            if m:
                pid = m.group(1)
                n = int(re.match(r"^\d+", pid).group(0))
                if not in_table and n > prev_num + 1:
                    for k in (1, 2):
                        if len(pid) > k:
                            mk = pid[:k]
                            real_pid = pid[k:]
                            real_n = int(re.match(r"^\d+", real_pid).group(0))
                            if prev_num < real_n <= prev_num + 2 and s.startswith(mk) and (not page_fn_map or mk in pg_fns):
                                glued_fn = pg_fns.get(mk)
                                pid = real_pid
                                n = real_n
                                s = s[len(mk):].lstrip()
                                break
                if n <= 25:
                    is_forward = cur_para is None or _parse_unit_num_key(pid) > _parse_unit_num_key(cur_para["para"])
                    if is_forward:
                        in_table = False
                        uid = f"sch/{sch_num}/part/{part}/para/{pid}" if sch_num == 5 else f"sch/{sch_num}/para/{pid}"
                        if not any(u["id"] == uid for u in units):
                            cur_para = {"id": uid, "para": pid, "text": s}
                            if glued_fn is not None:
                                cur_para["_glued_fns"] = [glued_fn]
                            if sch_num == 5:
                                cur_para["part"] = part
                            prev_num = n
                            units.append(cur_para)
                            line_owner[i] = cur_para
                            continue
            if cur_para is not None:
                cur_para["text"] += " " + s
            line_owner[i] = cur_para
        if sch_num == 10 and not any(u["id"] == "sch/10/para/3" for u in units):
            units.append({
                "id": "sch/10/para/3",
                "para": "3",
                "status": "omitted",
                "text": "[3. Disqualification on ground of defection not to apply in case of split.]—Omitted by the Constitution (Ninety-first Amendment) Act, 2003, s. 5.",
            })
            units.sort(key=lambda u: int(re.match(r"^\d+", u["para"]).group(0)))
    elif sch_num == 7:
        cur_list = "I"
        cur_entry = None
        for i, l in enumerate(clean_lines):
            s = l.strip()
            if re.match(r"^List\s+I\s*[—\-]", s):
                cur_list = "I"
                cur_entry = None
                continue
            if re.match(r"^List\s+II\s*[—\-]", s):
                cur_list = "II"
                cur_entry = None
                continue
            if re.match(r"^List\s+III\s*[—\-]", s):
                cur_list = "III"
                cur_entry = None
                continue
            m = re.match(r"^(?:\[)*(\d+[A-Z]*)(?:\.\s*|\*)(.*)$", s)
            if m and int(re.match(r"^\d+", m.group(1)).group(0)) <= 105:
                eid = m.group(1)
                uid = f"sch/7/list/{cur_list}/entry/{eid}"
                if not any(u["id"] == uid for u in units):
                    status = "omitted" if ("*" in s and not re.search(r"[A-Za-z]{3,}", m.group(2))) else "inForce"
                    cur_entry = {"id": uid, "list": cur_list, "entry": eid, "status": status, "text": s}
                    units.append(cur_entry)
                    line_owner[i] = cur_entry
                    continue
            if cur_entry is not None:
                cur_entry["text"] += " " + s
            line_owner[i] = cur_entry
    elif sch_num in (8, 9, 11, 12):
        cur_entry = None
        max_n = {8: 25, 9: 300, 11: 32, 12: 20}[sch_num]
        for i, l in enumerate(clean_lines):
            s = l.strip()
            m = re.match(r"^(?:\[)*(\d+[A-Z]*)(?:\.\s*|\*)(.*)$", s) if sch_num == 9 else re.match(r"^(?:\[)*(\d+[A-Z]*)\.\s*(.*)$", s)
            if m and int(re.match(r"^\d+", m.group(1)).group(0)) <= max_n:
                eid = m.group(1)
                uid = f"sch/{sch_num}/entry/{eid}"
                if not any(u["id"] == uid for u in units):
                    status = "omitted" if ("*" in s and not re.search(r"[A-Za-z]{3,}", m.group(2))) else "inForce"
                    cur_entry = {"id": uid, "entry": eid, "status": status, "text": s}
                    units.append(cur_entry)
                    line_owner[i] = cur_entry
                    continue
            if cur_entry is not None:
                cur_entry["text"] += " " + s
            line_owner[i] = cur_entry

    # Attach footnotes by line/unit ownership (SW-051: star-only lines; SW-054: multi-unit brackets)
    own_footnotes: list[dict] = []
    for u in units:
        u["footnotes"] = list(u.pop("_glued_fns", []))
    unit_first_line: dict[int, dict] = {}
    seen_unit_ids: set[int] = set()
    for i, owner in enumerate(line_owner):
        if owner is not None and id(owner) not in seen_unit_ids:
            seen_unit_ids.add(id(owner))
            unit_first_line[i] = owner

    if page_fn_map:
        # Track editorial '[' ... ']' across nonempty_lines to find multi-unit bracket spans
        sch_markers: list[dict] = []
        bstack: list[tuple[bool, dict | None]] = []
        for i, l_obj in enumerate(nonempty_lines):
            ann = l_obj["annotated"]
            is_star_line = bool(re.match(r"^⟪fn:[^⟫]+⟫[\s\*]+$", ann.strip()))
            pg = l_obj["page"]
            k = 0
            ln = len(ann)
            while k < ln:
                if ann.startswith("⟪fn:", k):
                    end = ann.find("⟫", k)
                    if end != -1:
                        mk = ann[k + 4 : end]
                        m_rec = {
                            "pg": pg,
                            "mk": mk,
                            "line_idx": i,
                            "is_star_line": is_star_line,
                            "end_line_idx": None,
                            "end_char_idx": None,
                            "ambiguous": False,
                        }
                        sch_markers.append(m_rec)
                        j = end + 1
                        if j < ln and ann[j] == "[":
                            bstack.append((True, m_rec))
                            k = j + 1
                            continue
                        k = end + 1
                        continue
                ch = ann[k]
                if ch == "[":
                    bstack.append((False, None))
                elif ch == "]":
                    if bstack:
                        is_ed, m_rec = bstack.pop()
                        if is_ed and m_rec is not None:
                            m_rec["end_line_idx"] = i
                            m_rec["end_char_idx"] = k
                    else:
                        # An unmatched ']' means brackets in this region are unbalanced;
                        # mark any marker closed earlier on this same line as ambiguous.
                        for prev_m in sch_markers:
                            if prev_m["end_line_idx"] == i:
                                prev_m["ambiguous"] = True
                k += 1

        for m_rec in sch_markers:
            pg = m_rec["pg"]
            mk = m_rec["mk"]
            i = m_rec["line_idx"]
            pg_fns = page_fn_map.get(pg, {})
            fn = pg_fns.get(mk) or pg_fns.get(mk.rstrip("*"))
            if not fn:
                continue
            owner = line_owner[i]
            if m_rec["is_star_line"]:
                # SW-051: a standalone star-only line must not attach to the preceding unit
                # unless it is an omitted proviso of that unit.
                fn_low = fn["raw_footnote_text"].lower()
                target_unit = None
                mp = re.search(r"\bpart\s+([a-e])\b", fn_low)
                if mp:
                    pid = mp.group(1).upper()
                    target_unit = next((u for u in units if u["id"].endswith(f"/part/{pid}")), None)
                if target_unit is None:
                    mpara = re.search(r"\bparagraph\s+(\d+[a-z]*)\b", fn_low)
                    if mpara:
                        pid = mpara.group(1).upper()
                        target_unit = next((u for u in units if u.get("para") == pid), None)
                if target_unit is not None:
                    if fn not in target_unit["footnotes"]:
                        target_unit["footnotes"].append(fn)
                elif "proviso" in fn_low and owner is not None:
                    if fn not in owner["footnotes"]:
                        owner["footnotes"].append(fn)
                else:
                    if fn not in own_footnotes:
                        own_footnotes.append(fn)
                continue

            if owner is not None:
                if fn not in owner["footnotes"]:
                    owner["footnotes"].append(fn)
            else:
                if fn not in own_footnotes:
                    own_footnotes.append(fn)

            # SW-054 / SW-056: if marker opens '[' that closes unambiguously on a later line,
            # every unit starting inside it (within any explicit unit-range clamp) gets fn.
            end_i = m_rec["end_line_idx"]
            end_c = m_rec["end_char_idx"]
            if end_i is not None and end_i > i and not m_rec["ambiguous"]:
                for li in range(i + 1, end_i + 1):
                    if li == end_i and end_c is not None:
                        # Do not attach to a unit starting on end_i if ']' precedes its text.
                        prefix = strip_editorial_brackets(nonempty_lines[end_i]["annotated"][:end_c])
                        if not re.search(r"[A-Za-z0-9]", prefix):
                            continue
                    u2 = unit_first_line.get(li)
                    if u2 is not None and u2 is not owner:
                        if not _footnote_allows_unit_range(fn["raw_footnote_text"], u2["id"]):
                            continue
                        if fn not in u2["footnotes"]:
                            u2["footnotes"].append(fn)

        # Attach literal '*'-prefixed unit footnotes (e.g. Tenth Schedule '*7.' on PDF p379 / printed p348)
        for i, owner in enumerate(line_owner):
            if owner is not None and re.match(r"^\*+\s*\d+\.", clean_lines[i].strip()):
                pg = nonempty_lines[i]["page"]
                fn = page_fn_map.get(pg, {}).get("*")
                if fn and fn not in owner["footnotes"]:
                    owner["footnotes"].append(fn)

    # Clean unit texts
    for u in units:
        u["text"] = re.sub(r"\s+", " ", u["text"]).strip()
        if "title" not in u:
            u["title"] = _derive_schedule_unit_title(u["id"], u["text"])
        if "status" not in u:
            if u["id"] in JUDICIALLY_STRUCK_DOWN_SUBDIVS or any(
                is_whole_node_struck_down(fn) for fn in u.get("footnotes", [])
            ):
                u["status"] = "judiciallyStruckDown"
            else:
                u["status"] = "inForce"
        if u["status"] == "inForce" and is_star_only_body(u["text"]):
            if page_fn_map and unit_has_omit_footnote(u["id"], u["text"], lines, page_fn_map):
                u["status"] = "omitted"
            else:
                print(f"STAR_BODY_NO_OMIT_FOOTNOTE {u['id']}")

    return {
        "id": f"sch/{sch_num}",
        "schedule_number": sch_num,
        "name": sch_name,
        "summary": toc_summary,
        "enabling_citation_raw": enabling_raw,
        "status": "inForce",
        "units": units,
        "own_footnotes": own_footnotes,
        "operative_text": operative_text,
        "raw_clean_text": raw_clean_text,
        "annotated_text": annot_text,
    }


def main() -> None:
    toc = json.loads((NORM_DIR / "toc_index.json").read_text())
    pages = json.loads((NORM_DIR / "pages_clean.json").read_text())

    # Flatten all body lines with page number and footnote lookup
    page_fn_map: dict[int, dict[str, dict]] = {}
    all_body_lines: list[dict] = []
    for p in pages:
        pg = p["page"]
        page_fn_map[pg] = {}
        last_cited_fn: dict | None = None
        for fn in p["footnotes"]:
            parsed_fn = parse_footnote_provenance(fn["text"], fn["marker"], pg)
            if (
                last_cited_fn is not None
                and parsed_fn["amendment_number"] is None
                and "ibid" in fn["text"].lower()
            ):
                if last_cited_fn.get("amendment_number") is not None:
                    parsed_fn["amendment_number"] = last_cited_fn["amendment_number"]
                if last_cited_fn.get("origin_kind") is not None:
                    parsed_fn["origin_kind"] = last_cited_fn["origin_kind"]
                if parsed_fn["amendment_year"] is None and last_cited_fn.get("amendment_year") is not None:
                    parsed_fn["amendment_year"] = last_cited_fn["amendment_year"]
            page_fn_map[pg][fn["marker"]] = parsed_fn
            if (
                parsed_fn.get("amendment_number") is not None
                or parsed_fn.get("origin_kind") in ("amendmentAct", "presidentialOrder", "statutoryReorganisation")
            ):
                last_cited_fn = parsed_fn
        for l in p["body_lines"]:
            item = dict(l)
            item["page"] = pg
            all_body_lines.append(item)

    # Locate section boundaries: Preamble (pg 32), Articles (pg 33..283), Schedules (pg 284..381), Appendices (pg 382..402)
    preamble_lines = [l for l in all_body_lines if l["page"] == 32]
    preamble_annot = join_wrapped_lines([l["annotated"] for l in preamble_lines])
    preamble = {
        "id": "preamble",
        "title": "Preamble",
        "status": "inForce",
        "operative_text": strip_editorial_brackets(preamble_annot),
        "raw_clean_text": join_wrapped_lines([l["clean"] for l in preamble_lines]),
        "annotated_text": preamble_annot,
        "provenance": [page_fn_map[32][m] for l in preamble_lines for m in l["markers"] if m in page_fn_map[32]],
    }

    # Articles region: pages 33..283
    art_region = [l for l in all_body_lines if 33 <= l["page"] <= 283]
    toc_art_order = [a["article"] for a in toc["articles"]]
    toc_art_meta = {a["article"]: a for a in toc["articles"]}
    toc_part_meta = {p["part"].replace("PART ", ""): p.get("title", "") for p in toc["parts"]}

    parts: list[dict] = []
    part_by_id: dict[str, dict] = {}
    chapters: list[dict] = []
    articles: list[dict] = []

    current_part = "I"
    current_chapter: str | None = None
    part_re = re.compile(r"^\[?\*?PART\s+([IVX]+[A-Z]*)\b")
    chap_re = re.compile(r"^\[?\*?CHAPTER\s+([IVX]+)\.[—\-]\s*(.*)$")
    art_start_re = re.compile(r"^\s*\[?\*?\[?(\d{1,3}[A-Z]*(?:-[A-Z]+)?)\s*\.\s*(.*)$")

    # Identify exact line indices for each Article start in art_region
    toc_idx = 0
    art_starts: list[tuple[int, str, str | None, str | None]] = []
    seen_parts: set[str] = set()

    for idx, l in enumerate(art_region):
        c = l["clean"].strip()
        pm = part_re.match(c)
        if pm:
            p_id = pm.group(1)
            current_part = p_id
            current_chapter = None
            if p_id not in seen_parts:
                seen_parts.add(p_id)
                # PDF p142 / printed p111: PART VII omitted by 7th Amendment Act, 1956, s. 29 and Sch. (w.e.f. 1-11-1956)
                p_status = "omitted" if p_id == "VII" else "inForce"
                p_prov = [page_fn_map[l["page"]][m] for m in l["markers"] if m in page_fn_map[l["page"]]]
                if idx + 1 < len(art_region):
                    nl = art_region[idx + 1]
                    ncs = nl["clean"].strip()
                    if not (part_re.match(ncs) or chap_re.match(ncs) or (nl["starts_bold"] and art_start_re.match(ncs))):
                        for m in nl["markers"]:
                            fn_item = page_fn_map[nl["page"]].get(m)
                            if fn_item and fn_item not in p_prov:
                                p_prov.append(fn_item)
                p_obj = {
                    "id": f"part/{p_id}",
                    "part": p_id,
                    "title": toc_part_meta.get(p_id) or f"Part {p_id}",
                    "status": p_status,
                    "page": l["page"],
                    "provenance": p_prov,
                }
                parts.append(p_obj)
                part_by_id[p_obj["id"]] = p_obj
                # Insert tombstone for Art. 238 immediately inside Part VII
                if p_id == "VII":
                    art_starts.append((idx, "238", "VII", None))
                    while toc_idx < len(toc_art_order) and toc_art_order[toc_idx] == "238":
                        toc_idx += 1
            continue

        cm = chap_re.match(c)
        if cm:
            ch_id = f"part/{current_part}/ch/{cm.group(1)}"
            current_chapter = ch_id
            ch_prov = [page_fn_map[l["page"]][m] for m in l["markers"] if m in page_fn_map[l["page"]]]
            chapters.append({
                "id": ch_id,
                "part": current_part,
                "chapter": cm.group(1),
                "title": cm.group(2).strip(),
                "page": l["page"],
                "provenance": ch_prov,
            })
            continue

        if l["starts_bold"]:
            am = art_start_re.match(c)
            if am:
                cand = normalize_art_id(am.group(1))
                # Advance toc_idx if candidate matches expected upcoming article (skipping 238 already handled)
                if cand in toc_art_meta:
                    # Ensure monotonic match in TOC window
                    window = toc_art_order[toc_idx : toc_idx + 8]
                    if cand in window:
                        while toc_art_order[toc_idx] != cand:
                            toc_idx += 1
                        art_starts.append((idx, cand, current_part, current_chapter))
                        toc_idx += 1

    # Extract each article's lines
    art_line_ranges: list[tuple[int, dict]] = []
    pending_next_art_fns: dict[str, list[dict]] = {}
    for i, (line_idx, art_id, part_id, chap_id) in enumerate(art_starts):
        if art_id == "238":
            # PDF p142 / printed p111: Omitted Part VII / Art. 238 tombstone (7th Amendment Act, 1956, s. 29 and Sch., w.e.f. 1-11-1956)
            l = art_region[line_idx]
            prov = [page_fn_map[l["page"]][m] for m in l["markers"] if m in page_fn_map[l["page"]]]
            omit_prov_238 = parse_footnote_provenance(
                "Omitted by the Constitution (Seventh Amendment) Act, 1956, s. 29 and Sch. (w.e.f. 1-11-1956).",
                "",
                l["page"],
            )
            articles.append({
                "id": f"art/{art_id}",
                "article": art_id,
                "part": f"part/{part_id}",
                "chapter": chap_id,
                "title": toc_art_meta[art_id]["title"],
                "status": "omitted",
                "page_start": l["page"],
                "page_end": l["page"],
                "operative_text": "[238. Provisions in Part B of the First Schedule.—Omitted by the Constitution (Seventh Amendment) Act, 1956, s. 29 and Sch. (w.e.f. 1-11-1956).]",
                "raw_clean_text": "[Part VII / Art. 238 omitted]",
                "annotated_text": "[Part VII / Art. 238 omitted]",
                "subdivisions": {"clauses": [], "sub_clauses": [], "provisos": [], "explanations": []},
                "provenance": prov,
                "own_footnotes": prov,
                "omitting_provenance": omit_prov_238,
            })
            continue

        end_idx = art_starts[i + 1][0] if i + 1 < len(art_starts) else len(art_region)
        # Exclude trailing PART/CHAPTER headings or centered italic subheadings belonging to next section
        slice_lines = []
        for l in art_region[line_idx:end_idx]:
            cs = l["clean"].strip()
            if slice_lines and (part_re.match(cs) or chap_re.match(cs)):
                break
            slice_lines.append(l)
        # Trim trailing centered italic Part-III/XVI subheadings (e.g. "Right to Freedom of Religion")
        while len(slice_lines) > 1 and slice_lines[-1].get("is_italic") and slice_lines[-1]["x"] > 120.0 and len(slice_lines[-1]["clean"].strip()) < 70:
            slice_lines.pop()

        raw_clean = join_wrapped_lines([l["clean"] for l in slice_lines])
        annot = join_wrapped_lines([l["annotated"] for l in slice_lines])
        operative, marker_offsets = strip_editorial_brackets_with_markers(annot)

        # Split marginal heading vs body (handle rare missing em-dash like 330A "People.(1)")
        body_part = operative
        body_offset = 0
        m_head = re.match(r"^\s*\[?\d{1,3}[A-Z]*(?:-[A-Z]+)?\s*\.\s*[^—]+—(.*)$", operative)
        if not m_head:
            m_head = re.match(r"^\s*\[?\d{1,3}[A-Z]*(?:-[A-Z]+)?\s*\.\s*[^()]+\.\s*(\(1\).*)$", operative)
        if m_head:
            raw_b = m_head.group(1)
            body_part = raw_b.strip()
            body_offset = m_head.start(1) + (len(raw_b) - len(raw_b.lstrip()))

        # Determine status directly from operative body text (never from TOC noise)
        if art_id == "395":
            status = "inForce"  # Art. 395 itself is the repealing article in the Constitution
        elif (
            art_id == "232"
            or (re.search(r"—\s*(?:Omitted|Repealed)\s+by\b", operative) and len(operative) < 320)
            or (("Omitted by" in operative or "Repealed by" in operative) and len(operative) < 260)
        ):
            status = "repealed" if "Repealed" in operative else "omitted"
        else:
            status = "inForce"

        # Collect footnote provenance records referenced in this article
        prov: list[dict] = []
        seen_fn: set[tuple[int, str]] = set()
        for l in slice_lines:
            pg = l["page"]
            for m in l["markers"]:
                if m in page_fn_map[pg] and (pg, m) not in seen_fn:
                    seen_fn.add((pg, m))
                    prov.append(page_fn_map[pg][m])

        subdivs = parse_subdivisions(art_id, body_part, body_offset) if status == "inForce" else {"clauses": [], "sub_clauses": [], "items": [], "provisos": [], "explanations": []}

        # Attach each footnote marker to the smallest node whose own span contains it
        line_markers: list[tuple[int, str, bool]] = []
        for l in slice_lines:
            pg = l["page"]
            is_star_line = bool(re.match(r"^⟪fn:[^⟫]+⟫[\s\*]+$", l["annotated"].strip()))
            for mm in re.finditer(r"⟪fn:([^⟫]+)⟫", l["annotated"]):
                line_markers.append((pg, mm.group(1), is_star_line))

        sub_nodes: list[dict] = []
        for cl in subdivs["clauses"]:
            sub_nodes.append(cl)
            sub_nodes.extend(cl.get("items", []))
            for scl in cl["sub_clauses"]:
                sub_nodes.append(scl)
                sub_nodes.extend(scl.get("items", []))
            sub_nodes.extend(cl["provisos"])
            sub_nodes.extend(cl.get("explanations", []))
        sub_nodes.extend(subdivs.get("items", []))
        for scl in subdivs["sub_clauses"]:
            sub_nodes.append(scl)
            sub_nodes.extend(scl.get("items", []))
        sub_nodes.extend(subdivs["provisos"])
        sub_nodes.extend(subdivs.get("explanations", []))

        for sn in sub_nodes:
            sn["footnotes"] = []

        art_own_footnotes: list[dict] = []
        if len(line_markers) == len(marker_offsets):
            op_len = len(operative)
            for (pos, _, bracket_end), (pg, mk, is_star_line) in zip(marker_offsets, line_markers):
                pg_fns = page_fn_map.get(pg, {})
                fn = pg_fns.get(mk) or pg_fns.get(mk.rstrip("*"))
                if not fn:
                    continue
                if is_star_line:
                    # SW-051: a standalone star-only line must not attach to the preceding unit.
                    # - Omitted sub-heading (e.g. after Art 30) attaches to the enclosing Part node
                    #   (Part nodes carry provenance in constitution_ast.json & extract_references.py;
                    #   chapter nodes do not carry footnotes in the current schema).
                    # - Omitted proviso attaches to the containing clause/article.
                    # - Other omitted items (e.g. omitted sibling clause) attach to the enclosing article.
                    fn_low = fn["raw_footnote_text"].lower()
                    if "sub-heading" in fn_low:
                        # Sub-heading footnote at the end of an article (e.g. p47 fn2 before art/31)
                        # attaches to the next article when it sits at the article boundary, else to the Part.
                        target_art_id = None
                        if i + 1 < len(art_starts) and slice_lines:
                            last_ann = slice_lines[-1]["annotated"].strip()
                            if re.match(r"^⟪fn:[^⟫]+⟫[\s\*]+$", last_ann) and any(
                                m == mk for m in slice_lines[-1]["markers"]
                            ):
                                target_art_id = f"art/{art_starts[i + 1][1]}"
                        if target_art_id is not None:
                            pending_next_art_fns.setdefault(target_art_id, []).append(fn)
                        else:
                            p_obj = part_by_id.get(f"part/{part_id}")
                            if p_obj is not None:
                                if fn not in p_obj["provenance"]:
                                    p_obj["provenance"].append(fn)
                        continue
                    if "proviso" not in fn_low:
                        if fn not in art_own_footnotes:
                            art_own_footnotes.append(fn)
                        continue
                best = None
                best_len = op_len + 1
                for sn in sub_nodes:
                    s, e = sn["_span"]
                    if (s <= pos < e) or (pos == op_len and e == op_len and s <= pos <= e):
                        if (e - s) <= best_len:
                            best = sn
                            best_len = e - s
                if best is not None:
                    if fn not in best["footnotes"]:
                        best["footnotes"].append(fn)
                    # SW-054 / SW-056: when marker opens '[' closing after the first unit, every unit
                    # whose span starts inside that bracket (within any explicit range clamp) gets fn.
                    if bracket_end is not None and bracket_end > best["_span"][1]:
                        for sn in sub_nodes:
                            if sn is best:
                                continue
                            s, _ = sn["_span"]
                            if pos <= s < bracket_end:
                                if not _footnote_allows_unit_range(fn["raw_footnote_text"], sn["id"]):
                                    continue
                                if fn not in sn["footnotes"]:
                                    sn["footnotes"].append(fn)
                else:
                    if fn not in art_own_footnotes:
                        art_own_footnotes.append(fn)
        else:
            art_own_footnotes = list(prov)

        for sn in sub_nodes:
            sn.pop("_span", None)

        omitting_prov = None
        if status in ("omitted", "repealed"):
            m_omit = re.search(r"((?:Omitted|Repealed)\s+by\b.*)", operative)
            if not m_omit and art_id == "232":
                m_omit = re.search(r"(subs\.\s+by\s+articles\s+230\s+and\s+231\s+by\b.*)", operative)
            if m_omit:
                omitting_prov = parse_footnote_provenance(m_omit.group(1), "", slice_lines[0]["page"])

        # Apply subdivision-level status tags
        # PDF p43 / printed p12: original cl. (4) in force; 44th Amdt s.3 substitution date yet to be notified
        # PDF p262 / printed p231, C.O. 273, w.e.f. 6-8-2019: all clauses of Art. 370 ceased to operate
        # while art/370 itself remains inForce in its substituted form.
        default_subdiv_status = "ceasedToOperate" if art_id == "370" else "inForce"

        def resolve_subdiv_status(uid: str, utext: str, u_fns: list[dict] | None = None) -> str:
            fns = u_fns or []
            if uid in JUDICIALLY_STRUCK_DOWN_SUBDIVS or any(is_whole_node_struck_down(fn) for fn in fns):
                return "judiciallyStruckDown"
            if default_subdiv_status == "inForce" and is_star_only_body(utext):
                if unit_has_omit_footnote(uid, utext, slice_lines, page_fn_map):
                    return "omitted"
                # PDF p258 / printed p227, fn 5: C.O. 272 J&K-only art/367(4) superseded by C.O. 273 (Appendix III p402 / printed p371)
                if any("c.o. 272" in (fn.get("raw_footnote_text") or "").lower() or "appendix ii" in (fn.get("raw_footnote_text") or "").lower() for fn in fns):
                    return "ceasedToOperate"
                print(f"STAR_BODY_NO_OMIT_FOOTNOTE {uid}")
            return default_subdiv_status

        for cl in subdivs["clauses"]:
            cl["status"] = resolve_subdiv_status(cl["id"], cl["text"], cl.get("footnotes"))
            for it in cl.get("items", []):
                it["status"] = resolve_subdiv_status(it["id"], it["text"], it.get("footnotes"))
            for scl in cl["sub_clauses"]:
                scl["status"] = resolve_subdiv_status(scl["id"], scl["text"], scl.get("footnotes"))
                for it in scl.get("items", []):
                    it["status"] = resolve_subdiv_status(it["id"], it["text"], it.get("footnotes"))
            for pv in cl["provisos"]:
                pv["status"] = resolve_subdiv_status(pv["id"], pv["text"], pv.get("footnotes"))
            for ex in cl.get("explanations", []):
                ex["status"] = resolve_subdiv_status(ex["id"], ex["text"], ex.get("footnotes"))
        for pv in subdivs["provisos"]:
            pv["status"] = resolve_subdiv_status(pv["id"], pv["text"], pv.get("footnotes"))

        has_struck_fn = any(fn.get("action_type") == "judicially_invalidated" for fn in art_own_footnotes)
        has_struck_subdiv = any(
            n.get("status") == "judiciallyStruckDown"
            or any(fn.get("action_type") == "judicially_invalidated" for fn in n.get("footnotes", []))
            for n in sub_nodes
        )
        art_obj = {
            "id": f"art/{art_id}",
            "article": art_id,
            "part": f"part/{part_id}",
            "chapter": chap_id,
            "title": toc_art_meta[art_id]["title"],
            "status": status,
            "partially_struck_down": (status == "inForce") and (
                art_id in PARTIAL_STRUCK_DOWN_ARTICLES or has_struck_fn or has_struck_subdiv
            ),
            "page_start": slice_lines[0]["page"],
            "page_end": slice_lines[-1]["page"],
            "operative_text": operative,
            "raw_clean_text": raw_clean,
            "annotated_text": annot,
            "subdivisions": subdivs,
            "provenance": prov,
            "own_footnotes": art_own_footnotes,
        }
        if omitting_prov is not None:
            art_obj["omitting_provenance"] = omitting_prov
        for pfn in pending_next_art_fns.pop(art_obj["id"], []):
            if pfn not in art_obj["own_footnotes"]:
                art_obj["own_footnotes"].append(pfn)
            if pfn not in art_obj["provenance"]:
                art_obj["provenance"].append(pfn)
        articles.append(art_obj)
        art_line_ranges.append((line_idx, art_obj))

    # Multi-article (and chapter-heading + article) editorial bracket sharing across art_region:
    # For each ⟪fn:mk⟫[ in art_region, scan forward until matching ']' (depth == 0) and
    # attach fn to any subsequent article whose start line lies inside (open_line, close_line].
    for open_idx, l_obj in enumerate(art_region):
        ann = l_obj["annotated"]
        open_pg = l_obj["page"]
        pos = 0
        while True:
            tag_pos = ann.find("⟪fn:", pos)
            if tag_pos == -1:
                break
            tag_end = ann.find("⟫", tag_pos)
            if tag_end == -1:
                break
            mk = ann[tag_pos + 4 : tag_end]
            pos = tag_end + 1
            if pos >= len(ann) or ann[pos] != "[":
                continue
            pg_fns = page_fn_map.get(open_pg, {})
            fn = pg_fns.get(mk) or pg_fns.get(mk.rstrip("*"))
            if not fn:
                continue
            # Scan forward from '[' until matching ']' within 25 pages
            depth = 1
            cur_line = open_idx
            cur_char = pos + 1
            close_idx: int | None = None
            close_char: int | None = None
            while cur_line < len(art_region):
                cur_l = art_region[cur_line]
                if cur_l["page"] > open_pg + 25:
                    break
                c_ann = cur_l["annotated"]
                c_len = len(c_ann)
                while cur_char < c_len:
                    if c_ann.startswith("⟪fn:", cur_char):
                        t_end = c_ann.find("⟫", cur_char)
                        if t_end != -1:
                            cur_char = t_end + 1
                            continue
                    ch = c_ann[cur_char]
                    if ch == "[":
                        depth += 1
                    elif ch == "]":
                        depth -= 1
                        if depth == 0:
                            close_idx = cur_line
                            close_char = cur_char
                            break
                    cur_char += 1
                if close_idx is not None:
                    break
                cur_line += 1
                cur_char = 0
            if close_idx is None or close_idx <= open_idx:
                continue
            for start_idx, art_obj in art_line_ranges:
                if open_idx < start_idx <= close_idx:
                    if start_idx == close_idx and close_char is not None:
                        prefix = strip_editorial_brackets(art_region[close_idx]["annotated"][:close_char])
                        if not re.search(r"[A-Za-z0-9]", prefix):
                            continue
                    if fn not in art_obj["own_footnotes"]:
                        art_obj["own_footnotes"].append(fn)
                    if fn not in art_obj["provenance"]:
                        art_obj["provenance"].append(fn)
                    if fn.get("action_type") == "inserted":
                        art_obj["_in_inserted_bracket"] = True

    # Derive whole-article judiciallyStruckDown status from own_footnotes (e.g., art/124A-124C,
    # printed p. 58-59 / physical p. 89-90, fn 2: "This amendment has been struck down by the Supreme Court...").
    for art_obj in articles:
        if art_obj["status"] == "inForce" and any(is_whole_node_struck_down(fn) for fn in art_obj["own_footnotes"]):
            art_obj["status"] = "judiciallyStruckDown"
            art_obj["partially_struck_down"] = False
            art_obj["subdivisions"] = {
                "clauses": [], "sub_clauses": [], "items": [], "provisos": [], "explanations": []
            }

    # Propagate Part-level insertion footnotes (e.g. Part IVA, IX, IXA, IXB, XIVA)
    # to articles in that Part that have no own amendment footnote.
    _WHOLE_INSERTED_PARTS = {"part/IVA", "part/IX", "part/IXA", "part/IXB", "part/XIVA"}
    inserted_part_fn: dict[str, dict] = {}
    for p_obj in parts:
        if p_obj["id"] not in _WHOLE_INSERTED_PARTS:
            continue
        for fn in p_obj.get("provenance", []):
            if fn.get("action_type") == "inserted":
                inserted_part_fn[p_obj["id"]] = fn
                break
    for art_obj in articles:
        p_fn = inserted_part_fn.get(art_obj["part"])
        if p_fn is not None:
            has_own_amend = any(
                f.get("action_type") in ("inserted", "substituted", "omitted", "repealed")
                for f in art_obj["own_footnotes"]
            )
            if not has_own_amend:
                if p_fn not in art_obj["own_footnotes"]:
                    art_obj["own_footnotes"].append(p_fn)
                if p_fn not in art_obj["provenance"]:
                    art_obj["provenance"].append(p_fn)

    # Propagate whole-article / whole-clause / whole-subclause insertion or whole-article substitution
    # footnotes to child subdivisions that have no own amendment footnote.
    _AMEND_ACTIONS = ("inserted", "substituted", "omitted", "repealed", "renumbered")

    def _has_amend_fn(fns: list[dict]) -> bool:
        return any(f.get("action_type") in _AMEND_ACTIONS for f in fns)

    def _is_whole_unit_insertion(fn: dict, art_obj: dict, in_inserted_part: bool) -> bool:
        act = fn.get("action_type")
        if act not in ("inserted", "substituted"):
            return False
        raw_l = fn.get("raw_footnote_text", "").lower()
        if act == "substituted":
            if re.search(r"\bfor\s+[“\"]", raw_l):
                return False
            if re.search(r"\b(?:word|words|cl\.|cls\.|clause|sub-clause|proviso|explanation|item)\b", raw_l):
                return False
            return art_obj["raw_clean_text"].lstrip().startswith("[")
        if in_inserted_part or art_obj.get("_in_inserted_bracket"):
            return True
        if re.search(r"\b(?:word|words|cl\.|cls\.|clause|sub-clause|proviso|explanation|item)\b", raw_l):
            return False
        return art_obj["raw_clean_text"].lstrip().startswith("[")

    def _mark_editorial_see_original(fns: list[dict]) -> None:
        if fns and all(f.get("origin_kind") is None for f in fns):
            for f in fns:
                if f.get("action_type") == "editorial_note" and f.get("raw_footnote_text", "").strip().lower().startswith("see "):
                    f["origin_kind"] = "original1950"
                    f["amendment_year"] = 1950

    for art_obj in articles:
        in_ins_part = art_obj["part"] in inserted_part_fn
        art_ins_fn = next(
            (
                f
                for f in art_obj["own_footnotes"]
                if _is_whole_unit_insertion(f, art_obj, in_ins_part)
            ),
            None,
        )
        art_obj.pop("_in_inserted_bracket", None)
        subs = art_obj["subdivisions"]
        for cl in subs["clauses"]:
            if art_ins_fn is not None and not _has_amend_fn(cl["footnotes"]):
                cl["footnotes"].append(art_ins_fn)
            cl_fn = next(
                (
                    f
                    for f in cl["footnotes"]
                    if f.get("action_type") in ("inserted", "substituted")
                    and (
                        f is art_ins_fn
                        or (
                            cl.get("text", "").lstrip().startswith("[")
                            and not re.search(r"\b(?:word|words|sub-clause|proviso|explanation|item)\b", f.get("raw_footnote_text", "").lower())
                        )
                    )
                ),
                None,
            )
            child_fn = cl_fn if cl_fn is not None else art_ins_fn
            if child_fn is not None:
                for it in cl.get("items", []):
                    if not _has_amend_fn(it["footnotes"]):
                        it["footnotes"].append(child_fn)
                for scl in cl["sub_clauses"]:
                    if not _has_amend_fn(scl["footnotes"]):
                        scl["footnotes"].append(child_fn)
                    for it in scl.get("items", []):
                        if not _has_amend_fn(it["footnotes"]):
                            it["footnotes"].append(child_fn)
                for pv in cl["provisos"]:
                    if not _has_amend_fn(pv["footnotes"]):
                        pv["footnotes"].append(child_fn)
                    for fn in cl["footnotes"]:
                        if (
                            fn.get("action_type") == "judicially_invalidated"
                            and "proviso" in fn.get("raw_footnote_text", "").lower()
                            and fn not in pv["footnotes"]
                        ):
                            pv["footnotes"].append(fn)
                for ex in cl["explanations"]:
                    if not _has_amend_fn(ex["footnotes"]):
                        ex["footnotes"].append(child_fn)
            _mark_editorial_see_original(cl["footnotes"])
            for it in cl.get("items", []):
                _mark_editorial_see_original(it["footnotes"])
            for scl in cl["sub_clauses"]:
                _mark_editorial_see_original(scl["footnotes"])
                for it in scl.get("items", []):
                    _mark_editorial_see_original(it["footnotes"])
            for pv in cl["provisos"]:
                _mark_editorial_see_original(pv["footnotes"])
            for ex in cl["explanations"]:
                _mark_editorial_see_original(ex["footnotes"])
        if art_ins_fn is not None:
            for it in subs.get("items", []):
                if not _has_amend_fn(it["footnotes"]):
                    it["footnotes"].append(art_ins_fn)
            for scl in subs["sub_clauses"]:
                if not _has_amend_fn(scl["footnotes"]):
                    scl["footnotes"].append(art_ins_fn)
                for it in scl.get("items", []):
                    if not _has_amend_fn(it["footnotes"]):
                        it["footnotes"].append(art_ins_fn)
            for pv in subs["provisos"]:
                if not _has_amend_fn(pv["footnotes"]):
                    pv["footnotes"].append(art_ins_fn)
            for ex in subs["explanations"]:
                if not _has_amend_fn(ex["footnotes"]):
                    ex["footnotes"].append(art_ins_fn)
        for it in subs.get("items", []):
            _mark_editorial_see_original(it["footnotes"])
        for scl in subs["sub_clauses"]:
            _mark_editorial_see_original(scl["footnotes"])
            for it in scl.get("items", []):
                _mark_editorial_see_original(it["footnotes"])
        for pv in subs["provisos"]:
            _mark_editorial_see_original(pv["footnotes"])
        for ex in subs["explanations"]:
            _mark_editorial_see_original(ex["footnotes"])
        _mark_editorial_see_original(art_obj["own_footnotes"])

    # Schedules region: pages 284..381
    sch_region = [l for l in all_body_lines if 284 <= l["page"] <= 381]
    sch_start_re = re.compile(r"^\[?(FIRST|SECOND|THIRD|FOURTH|FIFTH|SIXTH|SEVENTH|EIGHTH|NINTH|TENTH|ELEVENTH|TWELFTH)\s+SCHEDULE\b")
    sch_starts: list[tuple[int, int, str]] = []
    for idx, l in enumerate(sch_region):
        m = sch_start_re.match(l["clean"].strip())
        if m:
            num = ORDINAL_TO_NUM[m.group(1)]
            if not any(s[1] == num for s in sch_starts):
                sch_starts.append((idx, num, f"{m.group(1)} SCHEDULE"))

    toc_sch_map = {ORDINAL_TO_NUM[s["name"].split()[0]]: s["summary"] for s in toc["schedules"]}
    schedules: list[dict] = []
    for i, (s_idx, s_num, s_name) in enumerate(sch_starts):
        e_idx = sch_starts[i + 1][0] if i + 1 < len(sch_starts) else len(sch_region)
        s_lines = sch_region[s_idx:e_idx]
        sch_obj = parse_schedule(s_num, s_name, s_lines, toc_sch_map.get(s_num, ""), page_fn_map)
        prov = []
        seen_fn = set()
        for l in s_lines:
            pg = l["page"]
            for m in l["markers"]:
                if m in page_fn_map[pg] and (pg, m) not in seen_fn:
                    seen_fn.add((pg, m))
                    prov.append(page_fn_map[pg][m])
        sch_obj["provenance"] = prov
        _mark_editorial_see_original(sch_obj.get("own_footnotes", []))
        schedules.append(sch_obj)

    # Appendices region: pages 382..402
    app_region = [l for l in all_body_lines if l["page"] >= 382]
    app_re = re.compile(r"^APPENDIX\s+([IVX]+)\b")
    app_starts: list[tuple[int, str]] = []
    for idx, l in enumerate(app_region):
        m = app_re.match(l["clean"].strip())
        if m:
            roman = m.group(1)
            if not any(a[1] == roman for a in app_starts):
                app_starts.append((idx, roman))

    toc_app_map = {a["id"].split()[-1]: a["title"] for a in toc["appendices"]}
    appendices: list[dict] = []
    for i, (a_idx, roman) in enumerate(app_starts):
        e_idx = app_starts[i + 1][0] if i + 1 < len(app_starts) else len(app_region)
        a_lines = app_region[a_idx:e_idx]
        annot = join_wrapped_lines([l["annotated"] for l in a_lines])
        clean_txt = join_wrapped_lines([l["clean"] for l in a_lines])
        app_title = toc_app_map.get(roman, "")
        app_prov = [page_fn_map[l["page"]][m] for l in a_lines for m in l["markers"] if m in page_fn_map[l["page"]]]
        # Derive container origin for Appendices from their own official headings/C.O. numbers
        m_am_app = re.search(r"Constitution\s*\(([^)]+?)\s+Amendment\)\s*Act,\s*(\d{4})", app_title, re.IGNORECASE)
        m_co_app = re.search(r"\b(C\.O\.\s*\d+)\b", clean_txt)
        if m_am_app:
            w_num = re.sub(r"\s+", " ", m_am_app.group(1)).strip().lower()
            am_num = WORDS_TO_INT_LOWER.get(w_num) or WORDS_TO_INT_LOWER.get(w_num.replace("-", " "))
            am_yr = int(m_am_app.group(2))
            if am_num is not None and app_prov:
                app_prov[0]["origin_kind"] = "amendmentAct"
                app_prov[0]["amendment_number"] = am_num
                app_prov[0]["amendment_year"] = am_yr
                app_prov[0]["action_type"] = "inserted"
        elif m_co_app:
            co_num = re.sub(r"\s+", " ", m_co_app.group(1)).strip()
            if app_prov:
                app_prov[0]["origin_kind"] = "presidentialOrder"
                app_prov[0]["amending_section"] = co_num
                app_prov[0]["action_type"] = "presidential_order"
        appendices.append({
            "id": f"app/{roman}",
            "appendix": roman,
            "title": app_title,
            "status": "inForce",
            "page_start": a_lines[0]["page"],
            "page_end": a_lines[-1]["page"],
            "operative_text": strip_editorial_brackets(annot),
            "raw_clean_text": clean_txt,
            "annotated_text": annot,
            "provenance": app_prov,
        })

    ast = {
        "metadata": {
            "source_pdf": "sources/official/constitution_of_india_2026_en.pdf",
            "edition": "As on 10th September, 2026 (incorporating up to 106th Amendment Act, 2023)",
            "counts": {
                "parts": len(parts),
                "chapters": len(chapters),
                "articles": len(articles),
                "schedules": len(schedules),
                "appendices": len(appendices),
                "total_footnotes_linked": sum(len(a["provenance"]) for a in articles) + sum(len(s["provenance"]) for s in schedules) + len(preamble["provenance"]),
            },
        },
        "preamble": preamble,
        "parts": parts,
        "chapters": chapters,
        "articles": articles,
        "schedules": schedules,
        "appendices": appendices,
    }

    (NORM_DIR / "constitution_ast.json").write_text(json.dumps(ast, indent=2, ensure_ascii=False))
    print("AST built:", json.dumps(ast["metadata"]["counts"], indent=2))


if __name__ == "__main__":
    main()
