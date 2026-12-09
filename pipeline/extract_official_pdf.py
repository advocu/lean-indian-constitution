#!/usr/bin/env python3
"""
Forensic extractor for the official Legislative Department Constitution of India PDF (2026).
Separates:
  1. Table of Contents (pages 4..31) -> sources/normalized/toc_index.json
  2. Body operative text vs. inline footnote markers vs. bottom-of-page footnotes -> sources/normalized/pages_clean.json
"""

from __future__ import annotations

import json
import re
from pathlib import Path
import pymupdf

ROOT = Path(__file__).resolve().parent.parent
PDF_PATH = ROOT / "sources" / "official" / "constitution_of_india_2026_en.pdf"
OUT_DIR = ROOT / "sources" / "normalized"
OUT_DIR.mkdir(parents=True, exist_ok=True)


def find_footnote_cut_y(page: pymupdf.Page) -> float:
    """Find the Y coordinate of the footnote horizontal rule, if present."""
    candidates: list[float] = []
    for dr in page.get_drawings():
        r = dr["rect"]
        # Official Legislative Dept footnote divider: horizontal line of width ~434pt
        if r.height < 2.5 and 400.0 <= r.width <= 450.0 and r.y0 > 180.0:
            # Verify that the bulk of non-superscript text immediately below r.y0 is footnote-sized (<= 12.7)
            below_sizes = []
            for b in page.get_text("dict")["blocks"]:
                if b["type"] != 0:
                    continue
                for l in b["lines"]:
                    if r.y0 - 1.0 <= l["bbox"][1] < 735.0:
                        for s in l["spans"]:
                            t = s["text"].strip()
                            if t and s["font"] != "SymbolMT" and not re.match(r"^[\d\*]+$", t):
                                below_sizes.append(s["size"])
            if below_sizes:
                small_cnt = sum(1 for sz in below_sizes[:20] if sz <= 12.8)
                if small_cnt > len(below_sizes[:20]) / 2:
                    candidates.append(r.y0)
    return max(candidates) if candidates else 9999.0


def is_header_or_footer(line_y: float, line_text: str, page_num: int) -> bool:
    s = line_text.strip()
    if not s:
        return True
    # Running header at top of page (y < 95)
    if line_y < 95.0:
        if "THE CONSTITUTION OF INDIA" in s and page_num > 32:
            return True
        if re.match(r"^\(?[IVX]*\s*(?:Part|First|Second|Third|Fourth|Fifth|Sixth|Seventh|Eighth|Ninth|Tenth|Eleventh|Twelfth|Appendix)", s, re.IGNORECASE):
            return True
        if re.match(r"^\d{1,3}$", s):
            return True
    # Running footer page number at bottom of page
    if line_y > 730.0 and re.match(r"^\d{1,3}$", s):
        return True
    return False


def parse_footnotes_block(fn_lines: list[str]) -> list[dict]:
    """Group footnote lines into individual numbered or asterisked footnotes."""
    entries: list[dict] = []
    current_marker: str | None = None
    current_parts: list[str] = []

    fn_start_re = re.compile(r"^(\d+|\*+|[\uf02a]+)\.\s*(.*)$")
    fn_nodot_re = re.compile(r"^(\d+)\s+((?:Subs\.|Ins\.|Omitted|Added|The\s|See\s|Now\s|Rep\.|Cl\.|Art\.|Part\s|Entries|Entry|Re-?numbered|For\s).*)$")
    pending_prefix: list[str] = []
    for raw in fn_lines:
        s = raw.replace("\uf02a", "*").strip()
        if not s:
            continue
        if s.startswith("(date yet to be") and "1.Ins." not in s:
            pending_prefix.append(s)
            continue
        m = fn_start_re.match(s) or fn_nodot_re.match(s)
        # Also match "* Omitted by..." or "* Article ..." (no period after *)
        if not m:
            m = re.match(r"^(\*+)\s+(.*)$", s)
        # Distinguish "1. Subs. by..." from wrapped continuation lines starting with a year/number
        if m and (m.group(1).startswith("*") or int(m.group(1)) <= 30) and not re.match(r"^\d{4}\b", s):
            if current_marker is not None:
                entries.append({
                    "marker": current_marker,
                    "text": re.sub(r"\s+", " ", " ".join(current_parts)).strip(),
                })
            current_marker = m.group(1)
            prefix = (" ".join(pending_prefix) + " ") if pending_prefix else ""
            pending_prefix = []
            current_parts = [prefix + m.group(2)]
        else:
            if current_marker is not None:
                current_parts.append(s)
            else:
                current_marker = "?"
                current_parts = [s]
    if current_marker is not None:
        entries.append({
            "marker": current_marker,
            "text": re.sub(r"\s+", " ", " ".join(current_parts)).strip(),
        })
    return entries


def extract_page(page: pymupdf.Page, page_num: int) -> dict:
    y_cut = find_footnote_cut_y(page)
    raw_dict = page.get_text("dict")

    body_lines: list[dict] = []
    fn_lines: list[str] = []

    # Collect lines and cluster into visual rows so superscript markers on the right
    # never sort ahead of left-side text on the same baseline.
    raw_lines = [
        l for b in raw_dict["blocks"] if b["type"] == 0 for l in b["lines"]
    ]
    raw_lines.sort(key=lambda l: (l["bbox"][1] + l["bbox"][3]) / 2.0)

    visual_rows: list[list[dict]] = []
    for l in raw_lines:
        yb = l["bbox"][3]
        placed = False
        for row in reversed(visual_rows[-4:]):
            ry0 = min(x["bbox"][1] for x in row)
            ry1 = max(x["bbox"][3] for x in row)
            ryb = sum(x["bbox"][3] for x in row) / len(row)
            overlap = min(ry1, l["bbox"][3]) - max(ry0, l["bbox"][1])
            min_h = min(ry1 - ry0, l["bbox"][3] - l["bbox"][1])
            if (min_h > 0 and overlap / min_h >= 0.45) or abs(yb - ryb) <= 3.0:
                x_overlap = l["bbox"][1] >= y_cut - 1.5 and any(
                    min(x["bbox"][2] - x["bbox"][0], l["bbox"][2] - l["bbox"][0]) > 100.0
                    and (min(x["bbox"][2], l["bbox"][2]) - max(x["bbox"][0], l["bbox"][0]))
                    > 0.5 * min(x["bbox"][2] - x["bbox"][0], l["bbox"][2] - l["bbox"][0])
                    for x in row
                )
                if x_overlap:
                    continue
                row.append(l)
                placed = True
                break
        if not placed:
            visual_rows.append([l])

    def _row_sort_y(row: list[dict]) -> float:
        widest = max(row, key=lambda x: x["bbox"][2] - x["bbox"][0])
        return (widest["bbox"][1] + widest["bbox"][3]) / 2.0

    visual_rows.sort(key=_row_sort_y)
    all_lines = []
    for row in visual_rows:
        row.sort(key=lambda x: x["bbox"][0])
        if len(row) == 1:
            all_lines.append(row[0])
        else:
            # Merge spans across segments on the same visual row in left-to-right order
            merged_spans = []
            for idx_seg, seg in enumerate(row):
                if idx_seg > 0:
                    prev_x1 = row[idx_seg - 1]["bbox"][2]
                    cur_x0 = seg["bbox"][0]
                    prev_txt = "".join(sp["text"] for sp in row[idx_seg - 1]["spans"])
                    cur_txt = "".join(sp["text"] for sp in seg["spans"])
                    if cur_x0 - prev_x1 > 2.0 and not prev_txt.endswith(" ") and not cur_txt.startswith(" "):
                        merged_spans.append({
                            "text": " ",
                            "size": seg["spans"][0]["size"] if seg["spans"] else 14.0,
                            "font": seg["spans"][0]["font"] if seg["spans"] else "TimesNewRomanPSMT",
                            "bbox": [prev_x1, seg["bbox"][1], cur_x0, seg["bbox"][3]],
                        })
                merged_spans.extend(seg["spans"])
            all_lines.append({
                "bbox": (
                    min(x["bbox"][0] for x in row),
                    min(x["bbox"][1] for x in row),
                    max(x["bbox"][2] for x in row),
                    max(x["bbox"][3] for x in row),
                ),
                "spans": merged_spans,
            })

    for l in all_lines:
        y0 = l["bbox"][1]
        raw_text = "".join(s["text"] for s in l["spans"])
        if is_header_or_footer(y0, raw_text, page_num):
            continue

        if y0 >= y_cut - 1.5:
            # Skip standalone page numbers embedded below footnotes
            if y0 > 730.0 and re.match(r"^\s*\d{1,3}\s*$", raw_text):
                continue
            fn_lines.append(raw_text)
            continue

        # Body line: distinguish footnote markers from real body spans
        clean_parts: list[str] = []
        annot_parts: list[str] = []
        inline_markers: list[str] = []
        starts_bold = False
        saw_substantive_span = False
        non_empty_fonts = [
            s["font"] for s in l["spans"]
            if s["text"].strip() and s["size"] > 11.0
        ]
        is_italic_line = bool(non_empty_fonts) and all("Italic" in f and "Bold" not in f for f in non_empty_fonts)

        for idx, s in enumerate(l["spans"]):
            t = s["text"]
            sz = s["size"]
            font = s["font"]
            stripped = t.strip()

            is_symbol_star = (font == "SymbolMT" and "\uf02a" in t)
            is_small_digit_marker = (
                sz <= 11.0
                and bool(stripped)
                and bool(re.match(r"^[\d\*]+$", stripped))
                # Ensure it's not a standalone table cell number on an empty line
                and (len(l["spans"]) > 1 or sz <= 10.5)
            )

            if is_symbol_star:
                mark = "*" * t.count("\uf02a")
                inline_markers.append(mark)
                annot_parts.append(f"⟪fn:{mark}⟫")
                # preserve trailing whitespace if any
                if t.endswith(" "):
                    clean_parts.append(" ")
            elif is_small_digit_marker:
                inline_markers.append(stripped)
                annot_parts.append(f"⟪fn:{stripped}⟫")
            else:
                if not saw_substantive_span and stripped and stripped not in {"[", "*[", "("}:
                    starts_bold = "Bold" in font
                    saw_substantive_span = True
                clean_parts.append(t)
                annot_parts.append(t)

        clean_line = "".join(clean_parts)
        annot_line = "".join(annot_parts)
        # Handle "*[" or "***" right after a stripped marker:
        # e.g. ⟪fn:3⟫*[239A. -> strip leading * if it came from footnote marker "*["
        annot_line_clean_stars = re.sub(r"⟪fn:(\d+)⟫\*\[", r"⟪fn:\1*⟫[", annot_line)
        if re.search(r"⟪fn:\d+⟫\*\[", annot_line):
            clean_line = re.sub(r"(^|\s)\*\[", r"\1[", clean_line)

        body_lines.append({
            "y": round(y0, 1),
            "x": round(l["bbox"][0], 1),
            "starts_bold": starts_bold,
            "is_italic": is_italic_line,
            "clean": clean_line.rstrip(),
            "annotated": annot_line_clean_stars.rstrip(),
            "markers": inline_markers,
        })

    return {
        "page": page_num,
        "y_cut": y_cut if y_cut < 9000 else None,
        "body_lines": body_lines,
        "footnotes": parse_footnotes_block(fn_lines),
    }


def extract_toc(doc: pymupdf.Document) -> dict:
    """Parse Table of Contents (pages 4..31, 0-indexed 3..30)."""
    toc_lines: list[str] = []
    for pno in range(3, 31):
        txt = doc[pno].get_text("text")
        for line in txt.splitlines():
            s = line.strip()
            if not s:
                continue
            if s in {"THE CONSTITUTION OF INDIA", "CONTENTS", "ARTICLES", "Contents", "SCHEDULES", "APPENDICES"}:
                continue
            if re.match(r"^\([ivxlcdm]+\)$", s, re.IGNORECASE):
                continue
            toc_lines.append(s)

    parts = []
    articles = []
    schedules = []
    appendices = []

    current_part = None
    in_schedules = False
    in_appendices = False

    # Pre-merge bare "APPENDIX" line with the next line
    merged_raw: list[str] = []
    i = 0
    while i < len(toc_lines):
        if toc_lines[i] == "APPENDIX" and i + 1 < len(toc_lines):
            merged_raw.append("APPENDIX " + toc_lines[i + 1])
            i += 2
        else:
            merged_raw.append(toc_lines[i])
            i += 1

    # Rejoin wrapped TOC entries
    art_start_re = re.compile(r"^(\[?)(\d{1,3}[A-Z]*(?:-[A-Z]+)?)\s*\.\s*(.*)$")
    joined: list[str] = []
    for line in merged_raw:
        am = art_start_re.match(line)
        is_real_art = False
        if am:
            num_part = int(re.match(r"^\d+", am.group(2)).group(0))
            # Articles in the Constitution of India are 1..395; also reject wrapped date "1950."
            if 1 <= num_part <= 395 and not line.startswith("1950."):
                is_real_art = True
        if (
            re.match(r"^(PREAMBLE|PART\s+[IVX]+[A-Z]*|\[?PART\s+[IVX]+)", line)
            or is_real_art
            or re.match(r"^(FIRST|SECOND|THIRD|FOURTH|FIFTH|SIXTH|SEVENTH|EIGHTH|NINTH|TENTH|ELEVENTH|TWELFTH)\s+SCHEDULE", line)
            or re.match(r"^APPENDIX\s+[IVX]+", line)
        ):
            joined.append(line)
        else:
            if joined:
                joined[-1] = joined[-1] + " " + line
            else:
                joined.append(line)

    for item in joined:
        if item.startswith("FIRST SCHEDULE"):
            in_schedules = True
        if item.startswith("APPENDIX I"):
            in_appendices = True
            in_schedules = False

        if in_appendices:
            m = re.match(r"^(APPENDIX\s+[IVX]+)\.—\s*(.*)$", item)
            if m:
                appendices.append({"id": m.group(1), "title": m.group(2).strip()})
            continue

        if in_schedules:
            m = re.match(r"^((?:FIRST|SECOND|THIRD|FOURTH|FIFTH|SIXTH|SEVENTH|EIGHTH|NINTH|TENTH|ELEVENTH|TWELFTH)\s+SCHEDULE)[—\-\s]*(.*)$", item)
            if m:
                schedules.append({"name": m.group(1), "summary": m.group(2).strip()})
            continue

        pm = re.match(r"^(\[?PART\s+[IVX]+[A-Z]*\]?)\s*(.*)$", item)
        if pm:
            current_part = pm.group(1).strip("[]")
            parts.append({"part": current_part, "raw": item})
            continue

        am = art_start_re.match(item)
        if am:
            num_part = int(re.match(r"^\d+", am.group(2)).group(0))
            if 1 <= num_part <= 395:
                omitted = bool(am.group(1)) or ("Omitted" in am.group(3) or "Repealed" in am.group(3))
                articles.append({
                    "article": am.group(2),
                    "part": current_part,
                    "omitted_in_toc": omitted,
                    "title": am.group(3).strip(),
                })

    return {
        "parts": parts,
        "articles": articles,
        "schedules": schedules,
        "appendices": appendices,
    }


def main() -> None:
    doc = pymupdf.open(str(PDF_PATH))
    toc = extract_toc(doc)
    (OUT_DIR / "toc_index.json").write_text(json.dumps(toc, indent=2, ensure_ascii=False))
    print(f"TOC extracted: {len(toc['parts'])} parts, {len(toc['articles'])} articles, {len(toc['schedules'])} schedules, {len(toc['appendices'])} appendices")

    pages = []
    for pno in range(31, len(doc)):
        pages.append(extract_page(doc[pno], pno + 1))

    (OUT_DIR / "pages_clean.json").write_text(json.dumps(pages, indent=2, ensure_ascii=False))
    total_fn = sum(len(p["footnotes"]) for p in pages)
    print(f"Pages extracted: {len(pages)} pages (32..{len(doc)}), {total_fn} footnotes parsed")


if __name__ == "__main__":
    main()
