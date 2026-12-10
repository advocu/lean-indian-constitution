#!/usr/bin/env python3
"""
Negative control suite for SW-087 start/end anchoring in audit_node_text.py.

Uses random.Random(20261211) to test the four blind spots identified in SW-087:
  (a) 20 last-sibling 30% truncations -> flagged by audit_ast.
  (b) 20 1-word end cuts (mix of last and non-last siblings) -> flagged by audit_ast.
  (c) 20 3-word end cuts (mix of last and non-last siblings) -> flagged by audit_ast.
  (d) 20 2-word start cuts (mix of first and subsequent siblings) -> flagged by audit_ast.
"""

from __future__ import annotations

import copy
import json
import random
import sys
from pathlib import Path

_ROOT = Path(__file__).resolve().parent.parent
if str(_ROOT) not in sys.path:
    sys.path.insert(0, str(_ROOT))

from tests.audit_node_text import KNOWN_UNMATCHED, audit_ast
from tests.audit_quotes import NORM_DIR, PDF_PATH, build_pdf_pages, norm_ws

SEED = 20261211


def _make_article_slice(ast: dict, art_idx: int, mutated_art: dict) -> dict:
    articles = [mutated_art]
    if art_idx + 1 < len(ast["articles"]):
        articles.append(ast["articles"][art_idx + 1])
    return {
        "preamble": ast["preamble"],
        "articles": articles,
        "schedules": [],
        "appendices": [],
    }


def _flag_check(rep: dict) -> bool:
    return not rep["gate_passed"] and (
        rep["truncation_failures_count"] > 0
        or rep["unexpected_unmatched_count"] > 0
        or rep["position_violations_count"] > 0
    )


def run_controls() -> dict[str, int]:
    rng = random.Random(SEED)

    ast = json.loads((NORM_DIR / "constitution_ast.json").read_text())
    pages_clean = json.loads((NORM_DIR / "pages_clean.json").read_text())
    pdf_pages = build_pdf_pages(PDF_PATH, pages_clean)

    eligible_last: list[tuple[int, dict, int]] = []
    eligible_any: list[tuple[int, dict, int]] = []

    for idx, a in enumerate(ast["articles"]):
        if a["id"] in KNOWN_UNMATCHED:
            continue
        cls = a["subdivisions"].get("clauses", [])
        for cl_idx, cl in enumerate(cls):
            txt = norm_ws(cl.get("text") or "")
            words = txt.split()
            if (
                cl["id"] not in KNOWN_UNMATCHED
                and "*" not in txt
                and len(txt) >= 120
                and len(words) >= 12
            ):
                eligible_any.append((idx, a, cl_idx))
                if cl_idx == len(cls) - 1:
                    eligible_last.append((idx, a, cl_idx))

    sampled_last = rng.sample(eligible_last, 20)
    sampled_end1 = rng.sample(eligible_any, 20)
    sampled_end3 = rng.sample(eligible_any, 20)
    sampled_start2 = rng.sample(eligible_any, 20)

    last_flagged = 0
    for art_idx, orig_art, cl_idx in sampled_last:
        mut_art = copy.deepcopy(orig_art)
        orig_text = norm_ws(mut_art["subdivisions"]["clauses"][cl_idx]["text"])
        mut_art["subdivisions"]["clauses"][cl_idx]["text"] = orig_text[: int(len(orig_text) * 0.7)]
        rep = audit_ast(_make_article_slice(ast, art_idx, mut_art), pages_clean, pdf_pages)
        if _flag_check(rep):
            last_flagged += 1

    end1_flagged = 0
    for art_idx, orig_art, cl_idx in sampled_end1:
        mut_art = copy.deepcopy(orig_art)
        words = norm_ws(mut_art["subdivisions"]["clauses"][cl_idx]["text"]).split()
        mut_art["subdivisions"]["clauses"][cl_idx]["text"] = " ".join(words[:-1])
        rep = audit_ast(_make_article_slice(ast, art_idx, mut_art), pages_clean, pdf_pages)
        if _flag_check(rep):
            end1_flagged += 1

    end3_flagged = 0
    for art_idx, orig_art, cl_idx in sampled_end3:
        mut_art = copy.deepcopy(orig_art)
        words = norm_ws(mut_art["subdivisions"]["clauses"][cl_idx]["text"]).split()
        mut_art["subdivisions"]["clauses"][cl_idx]["text"] = " ".join(words[:-3])
        rep = audit_ast(_make_article_slice(ast, art_idx, mut_art), pages_clean, pdf_pages)
        if _flag_check(rep):
            end3_flagged += 1

    start2_flagged = 0
    for art_idx, orig_art, cl_idx in sampled_start2:
        mut_art = copy.deepcopy(orig_art)
        words = norm_ws(mut_art["subdivisions"]["clauses"][cl_idx]["text"]).split()
        mut_art["subdivisions"]["clauses"][cl_idx]["text"] = " ".join(words[2:])
        rep = audit_ast(_make_article_slice(ast, art_idx, mut_art), pages_clean, pdf_pages)
        if _flag_check(rep):
            start2_flagged += 1

    # Targeted end-cut controls on art/368/cl/2 and art/368/cl/2/scl/e (SW-034)
    art368_idx, art368 = next(
        (i, a) for i, a in enumerate(ast["articles"]) if a["id"] == "art/368"
    )
    art368_flagged = 0
    art368_total = 2

    mut_cl2 = copy.deepcopy(art368)
    cl2_words = norm_ws(mut_cl2["subdivisions"]["clauses"][1]["text"]).split()
    mut_cl2["subdivisions"]["clauses"][1]["text"] = " ".join(cl2_words[:-2])
    if _flag_check(audit_ast(_make_article_slice(ast, art368_idx, mut_cl2), pages_clean, pdf_pages)):
        art368_flagged += 1

    mut_scle = copy.deepcopy(art368)
    scle_words = norm_ws(mut_scle["subdivisions"]["clauses"][1]["sub_clauses"][4]["text"]).split()
    mut_scle["subdivisions"]["clauses"][1]["sub_clauses"][4]["text"] = " ".join(scle_words[:-2])
    if _flag_check(audit_ast(_make_article_slice(ast, art368_idx, mut_scle), pages_clean, pdf_pages)):
        art368_flagged += 1

    return {
        "last_total": len(sampled_last),
        "last_flagged": last_flagged,
        "end1_total": len(sampled_end1),
        "end1_flagged": end1_flagged,
        "end3_total": len(sampled_end3),
        "end3_flagged": end3_flagged,
        "start2_total": len(sampled_start2),
        "start2_flagged": start2_flagged,
        "art368_total": art368_total,
        "art368_flagged": art368_flagged,
    }


def test_sw087_controls() -> None:
    res = run_controls()
    assert res["last_flagged"] == res["last_total"], res
    assert res["end1_flagged"] == res["end1_total"], res
    assert res["end3_flagged"] == res["end3_total"], res
    assert res["start2_flagged"] == res["start2_total"], res
    assert res["art368_flagged"] == res["art368_total"], res


def main() -> None:
    res = run_controls()
    print("SW-087 Anchoring Control Suite")
    print("=" * 64)
    print(f"(a) Last-sibling 30% truncation: {res['last_flagged']}/{res['last_total']} flagged")
    print(f"(b) 1-word end cut:              {res['end1_flagged']}/{res['end1_total']} flagged")
    print(f"(c) 3-word end cut:              {res['end3_flagged']}/{res['end3_total']} flagged")
    print(f"(d) 2-word start cut:            {res['start2_flagged']}/{res['start2_total']} flagged")
    print(f"(e) art/368/cl/2 & scl/e cuts:   {res['art368_flagged']}/{res['art368_total']} flagged")
    print("=" * 64)
    if not (
        res["last_flagged"] == res["last_total"]
        and res["end1_flagged"] == res["end1_total"]
        and res["end3_flagged"] == res["end3_total"]
        and res["start2_flagged"] == res["start2_total"]
        and res["art368_flagged"] == res["art368_total"]
    ):
        raise SystemExit(1)


if __name__ == "__main__":
    main()
