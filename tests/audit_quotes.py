#!/usr/bin/env python3
"""
Mechanical Test Module 4: Quote Fidelity Audit.

Verifies every `verbatim_quote` in sources/normalized/typed_rules.json AND every
`verbatimQuote` in IndConst/Rules/RulesBatch*.lean against:
  1. ast_check:  AST source node operative text (or node footnote/provenance text).
  2. lean_check: Exact equality between Lean `verbatimQuote` and JSON `verbatim_quote`.
  3. pdf_check:  Official English PDF (sources/official/constitution_of_india_2026_en.pdf).

PDF normalization levels (first hit wins):
  +-------+--------------------------------------------------------------------------+------------------------+
  | Level | Normalization / Matching Rule                                            | Classification         |
  +-------+--------------------------------------------------------------------------+------------------------+
  | L0    | Whitespace-only (\\s+ -> ' ')                                             | verbatim               |
  | L1    | L0 + Unicode fold (NFKC, curly quotes/dashes -> ASCII, drop soft-hyphen) | words in order (folded)|
  | L2    | Letters + digits lowercase only                                          | words in order (alnum) |
  | L3    | L2 with amendment markup removed from PDF text (N[, N*, [, ])            | words in order (markup)|
  | L4    | L3 with running headers/footers/footnote blocks removed (page-break span)| words in order (body)  |
  | L5    | Gap-tolerant: tokens in order with PDF-only gaps <= 1000 alnum chars     | words in order (gapped)|
  +-------+--------------------------------------------------------------------------+------------------------+
"""

from __future__ import annotations

import hashlib
import json
import re
import subprocess
import unicodedata
from pathlib import Path

import pymupdf

ROOT = Path(__file__).resolve().parent.parent
NORM_DIR = ROOT / "sources" / "normalized"
RULES_DIR = ROOT / "IndConst" / "Rules"
PDF_PATH = ROOT / "sources" / "official" / "constitution_of_india_2026_en.pdf"
EXPECTED_PDF_SHA256 = "c2e0f5f7a670d362038190d6792a688a37c25b3918b62f924cb7fe7444ae2608"

LEVELS = ("L0", "L1", "L2", "L3", "L4", "L5")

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
    return re.sub(r"[^0-9a-z]", "", fold_unicode(s).lower())


def strip_markup(s: str, strip_clause_fn: bool = False) -> str:
    s = re.sub(r"(?<![\w.])\d{1,3}\s*\[", "[", s)
    s = re.sub(r"(?<![\w.])\d{1,3}(?=\s*\*)", "", s)
    s = s.replace("[", "").replace("]", "")
    if strip_clause_fn:
        s = re.sub(r"(?<![\w.])\d{1,3}(?=\(\w{1,4}\))", "", s)
    return s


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


def _body_text(page: pymupdf.Page, strict_small_font: bool = False) -> str:
    out: list[str] = []
    for b in page.get_text("dict")["blocks"]:
        for line in b.get("lines", []):
            t = "".join(sp["text"] for sp in line["spans"])
            if not t.strip():
                continue
            y0 = line["bbox"][1]
            sz = max(sp["size"] for sp in line["spans"])
            if strict_small_font:
                if y0 < 100 or sz < 13.5:
                    continue
            else:
                if y0 < 100 and (
                    re.match(r"^\s*(\(?[ivxlc]+\)?|\d+)\s*$", t)
                    or "THE CONSTITUTION OF INDIA" in t
                    or re.match(r"^\s*\((Part|Chapter|PART|Sch|SCH|Appendix|APPENDIX|THE|The)", t)
                    or "Contents" in t
                    or t.strip() == "ARTICLES"
                ):
                    continue
                if y0 > 730 and re.match(r"^\s*(\(?[ivxlc]+\)?|\d+)\s*$", t):
                    continue
                if y0 > 560 and sz < 13:
                    continue
            out.append(t)
    return "\n".join(out)


def _longest_prefix_in(s: str, corpus: str) -> int:
    lo, hi = 0, len(s)
    while lo < hi:
        mid = (lo + hi + 1) // 2
        if s[:mid] in corpus:
            lo = mid
        else:
            hi = mid - 1
    return lo


def _gap_tolerant_match(sq_quote: str, corpus: str, max_gap: int = 1000) -> bool:
    if not sq_quote:
        return False
    k = _longest_prefix_in(sq_quote, corpus)
    if k < min(12, len(sq_quote)):
        return False
    start = corpus.find(sq_quote[:k])
    e = start + k
    i = k
    while i < len(sq_quote):
        probe = sq_quote[i : i + 24]
        window = corpus[e : e + max_gap + len(probe)]
        j = window.find(probe)
        if j < 0:
            return False
        e += j
        n = 0
        while i + n < len(sq_quote) and e + n < len(corpus) and sq_quote[i + n] == corpus[e + n]:
            n += 1
        if n == 0:
            return False
        i += n
        e += n
    return True


def _build_pdf_corpora(pdf_path: Path) -> dict[str, str]:
    doc = pymupdf.open(pdf_path)
    try:
        pages_text = [p.get_text("text") for p in doc]
        bt_pages = [_body_text(p, strict_small_font=False) for p in doc]
        bt2_pages = [_body_text(p, strict_small_font=True) for p in doc]
    finally:
        doc.close()

    mu = "\n".join(pages_text)
    bt = "\n".join(bt_pages)
    bt2 = "\n".join(bt2_pages)

    pt = ""
    try:
        proc = subprocess.run(
            ["pdftotext", str(pdf_path), "-"],
            capture_output=True,
            text=True,
            check=False,
        )
        if proc.returncode == 0:
            pt = proc.stdout
    except FileNotFoundError:
        pt = ""

    return {
        "mu_ws": norm_ws(mu),
        "mu_fold": fold_unicode(mu),
        "mu_sq": squash_alnum(mu),
        "mu_sq_nomk": squash_alnum(strip_markup(norm_ws(mu))),
        "bt_sq_nomk": squash_alnum(strip_markup(norm_ws(bt))),
        "bt2_sq_nomk2": squash_alnum(strip_markup(norm_ws(bt2), strip_clause_fn=True)),
        "pt_sq_nomk": squash_alnum(strip_markup(norm_ws(pt))) if pt else "",
    }


def _classify_pdf_quote(quote: str, corpora: dict[str, str]) -> str:
    q = norm_ws(quote)
    if not q:
        return "not_found"
    if q in corpora["mu_ws"]:
        return "L0"
    if fold_unicode(q) in corpora["mu_fold"]:
        return "L1"
    s = squash_alnum(q)
    if not s:
        return "not_found"
    if s in corpora["mu_sq"]:
        return "L2"
    if s in corpora["mu_sq_nomk"]:
        return "L3"
    if (
        s in corpora["bt_sq_nomk"]
        or s in corpora["bt2_sq_nomk2"]
        or (corpora["pt_sq_nomk"] and s in corpora["pt_sq_nomk"])
    ):
        return "L4"
    if _gap_tolerant_match(s, corpora["bt2_sq_nomk2"]) or _gap_tolerant_match(s, corpora["mu_sq_nomk"]):
        return "L5"
    return "not_found"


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
    rules_data = json.loads((NORM_DIR / "typed_rules.json").read_text())
    rules = rules_data["rules"]

    # Build lookup maps from ProvisionId -> authoritative operative text & node footnotes
    prov_text_map: dict[str, str] = {}
    prov_footnote_map: dict[str, str] = {}

    def register_node(node_id: str, text: str, node: dict) -> None:
        prov_text_map[node_id] = norm_ws(text)
        prov_footnote_map[node_id] = _collect_node_footnotes(node)

    register_node("preamble", ast["preamble"]["operative_text"], ast["preamble"])
    for a in ast["articles"]:
        register_node(a["id"], a["operative_text"], a)
        for cl in a["subdivisions"]["clauses"]:
            register_node(cl["id"], cl["text"], cl)
            for scl in cl["sub_clauses"]:
                register_node(scl["id"], scl["text"], scl)
    for s in ast["schedules"]:
        register_node(s["id"], s["operative_text"], s)
        for u in s["units"]:
            register_node(u["id"], u["text"], u)
    for ap in ast["appendices"]:
        register_node(ap["id"], ap["operative_text"], ap)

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

    # 3. PDF check
    corpora = _build_pdf_corpora(PDF_PATH)
    level_counts: dict[str, int] = {lv: 0 for lv in LEVELS}
    level_counts["not_found"] = 0
    not_found: list[dict] = []

    for r in rules:
        lv = _classify_pdf_quote(r["verbatim_quote"], corpora)
        level_counts[lv] = level_counts.get(lv, 0) + 1
        if lv == "not_found":
            not_found.append({
                "rule_id": r["rule_id"],
                "source_provision": r["source_provision"],
                "quote": norm_ws(r["verbatim_quote"])[:160],
            })

    strict_l0 = level_counts["L0"]
    total_matched = len(rules) - level_counts["not_found"]
    words_in_order_looser = total_matched - strict_l0

    gate_passed = (
        len(ast_mismatches) == 0
        and placeholders == 0
        and len(lean_mismatches) == 0
        and lean_quotes_checked == len(rules)
        and len(not_found) == 0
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
            "total_matched": total_matched,
            "not_found_count": len(not_found),
            "level_counts": level_counts,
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
    print(f"PDF check (total matched):       {total_matched}/{len(rules)} (not_found: {len(not_found)})")
    print("-" * 64)
    print("PDF level breakdown:")
    print(f"  L0 (verbatim, whitespace-only):        {level_counts['L0']}")
    print(f"  L1 (words in order, unicode fold):     {level_counts['L1']}")
    print(f"  L2 (words in order, alnum lowercase):  {level_counts['L2']}")
    print(f"  L3 (words in order, markup stripped):  {level_counts['L3']}")
    print(f"  L4 (words in order, body/page-break):  {level_counts['L4']}")
    print(f"  L5 (words in order, gap <= 1000):      {level_counts['L5']}")
    print(f"  not_found:                             {level_counts['not_found']}")
    print("=" * 64)
    print(f"Gate passed: {gate_passed}")

    if not gate_passed:
        if ast_mismatches:
            print("AST unexplained mismatches:")
            for item in ast_mismatches:
                print(f"  {item['rule_id']} ({item['source_provision']}): {item['quote']}")
        if lean_mismatches:
            print("Lean mismatches:")
            for item in lean_mismatches:
                print(f"  {item['rule_id']}")
        if not_found:
            print("PDF not_found:")
            for item in not_found:
                print(f"  {item['rule_id']} ({item['source_provision']}): {item['quote']}")
        raise SystemExit(1)


if __name__ == "__main__":
    main()
