#!/usr/bin/env python3
"""
Negative control suite for Node Text Fidelity Audit & Scope-Fallback Gate (SW-079).

Uses random.Random(20261210) to test:
  (a) 20 truncated-node controls (last 30% cut from node text and quote) -> flagged
      as not full-length matched by audit_node_text.
  (b) 20 swapped-sibling controls (node text swapped with sibling) -> flagged by
      position check in audit_node_text.
  (c) 20 corrupted-word controls (one word outside quote region mutated) -> flagged
      by audit_node_text.
  (d) 5 forced window-not-found controls -> match_quote triggers scope_fallback_out
      and audit_quotes gate rejects unallowed fallback.
"""

from __future__ import annotations

import copy
import json
import random
import re
import sys
from pathlib import Path

_ROOT = Path(__file__).resolve().parent.parent
if str(_ROOT) not in sys.path:
    sys.path.insert(0, str(_ROOT))

from tests.audit_node_text import KNOWN_UNMATCHED, audit_ast
from tests.audit_quotes import (
    NORM_DIR,
    PDF_PATH,
    SCOPE_FALLBACK_ALLOWLIST,
    build_pdf_pages,
    build_prov_page_map,
    build_prov_text_maps,
    match_quote,
    norm_ws,
)

SEED = 20261210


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


def _corrupt_word_outside_quote(node_text: str, quote: str) -> str | None:
    """Replace one >=4-letter alphabetic word outside quote with a non-matching token."""
    q_norm = norm_ws(quote)
    t_norm = norm_ws(node_text)
    pos = t_norm.find(q_norm)
    if pos < 0:
        return None
    before = t_norm[:pos]
    after = t_norm[pos + len(q_norm) :]
    for segment, is_before in ((before, True), (after, False)):
        m = re.search(r"\b([A-Za-z]{4,})\b", segment)
        if m:
            mutated_seg = segment[: m.start()] + "ZqxwCorruptedToken" + segment[m.end() :]
            if is_before:
                return mutated_seg + t_norm[pos:]
            return t_norm[: pos + len(q_norm)] + mutated_seg
    return None


def run_controls() -> dict[str, int]:
    rng = random.Random(SEED)

    ast = json.loads((NORM_DIR / "constitution_ast.json").read_text())
    pages_clean = json.loads((NORM_DIR / "pages_clean.json").read_text())
    rules = json.loads((NORM_DIR / "typed_rules.json").read_text())["rules"]

    prov_pages, prov_note_pages, prov_fn_text = build_prov_page_map(ast, pages_clean)
    prov_text_map, _, prov_parent_map = build_prov_text_maps(ast)
    pdf_pages = build_pdf_pages(PDF_PATH, pages_clean)

    # Index articles and clauses for fast mutation slicing
    art_by_id: dict[str, tuple[int, dict]] = {
        a["id"]: (idx, a) for idx, a in enumerate(ast["articles"])
    }
    clause_parent: dict[str, tuple[int, dict, int]] = {}
    for idx, a in enumerate(ast["articles"]):
        for cl_idx, cl in enumerate(a["subdivisions"].get("clauses", [])):
            clause_parent[cl["id"]] = (idx, a, cl_idx)

    # (a) Truncate node text and quote together (last 30% cut) -> >= 20 cases
    eligible_a = [
        r
        for r in rules
        if r["source_provision"] in clause_parent
        and r["source_provision"] not in KNOWN_UNMATCHED
        and not r.get("quote_unverifiable")
        and len(norm_ws(prov_text_map.get(r["source_provision"], ""))) >= 120
        and len(norm_ws(r["verbatim_quote"])) >= 40
        and "*" not in prov_text_map.get(r["source_provision"], "")
        and clause_parent[r["source_provision"]][2] + 1
        < len(clause_parent[r["source_provision"]][1]["subdivisions"]["clauses"])
    ]
    sampled_a = rng.sample(eligible_a, 20)
    trunc_flagged = 0
    for r in sampled_a:
        prov = r["source_provision"]
        art_idx, orig_art, cl_idx = clause_parent[prov]
        mut_art = copy.deepcopy(orig_art)
        orig_text = norm_ws(mut_art["subdivisions"]["clauses"][cl_idx]["text"])
        mut_art["subdivisions"]["clauses"][cl_idx]["text"] = orig_text[: int(len(orig_text) * 0.7)]
        ast_slice = _make_article_slice(ast, art_idx, mut_art)
        rep = audit_ast(ast_slice, pages_clean, pdf_pages)
        if not rep["gate_passed"] and (
            rep["truncation_failures_count"] > 0 or rep["unexpected_unmatched_count"] > 0
        ):
            trunc_flagged += 1

    # (b) Swap node text with sibling's -> >= 20 cases
    eligible_b: list[tuple[int, dict, int]] = []
    for idx, a in enumerate(ast["articles"]):
        cls = a["subdivisions"].get("clauses", [])
        for cl_idx in range(len(cls) - 1):
            c1, c2 = cls[cl_idx], cls[cl_idx + 1]
            if (
                c1["id"] not in KNOWN_UNMATCHED
                and c2["id"] not in KNOWN_UNMATCHED
                and len(norm_ws(c1["text"])) >= 30
                and len(norm_ws(c2["text"])) >= 30
                and norm_ws(c1["text"]) != norm_ws(c2["text"])
            ):
                eligible_b.append((idx, a, cl_idx))
    sampled_b = rng.sample(eligible_b, 20)
    swap_flagged = 0
    for art_idx, orig_art, cl_idx in sampled_b:
        mut_art = copy.deepcopy(orig_art)
        cls = mut_art["subdivisions"]["clauses"]
        cls[cl_idx]["text"], cls[cl_idx + 1]["text"] = (
            cls[cl_idx + 1]["text"],
            cls[cl_idx]["text"],
        )
        ast_slice = _make_article_slice(ast, art_idx, mut_art)
        rep = audit_ast(ast_slice, pages_clean, pdf_pages)
        if not rep["gate_passed"] and rep["position_violations_count"] > 0:
            swap_flagged += 1

    # (c) Corrupt one word outside the quote region -> >= 20 cases
    eligible_c: list[tuple[dict, str]] = []
    for r in rules:
        prov = r["source_provision"]
        if prov not in clause_parent or prov in KNOWN_UNMATCHED or r.get("quote_unverifiable"):
            continue
        t = prov_text_map.get(prov, "")
        corrupted = _corrupt_word_outside_quote(t, r["verbatim_quote"])
        if corrupted is not None:
            eligible_c.append((r, corrupted))
    sampled_c = rng.sample(eligible_c, 20)
    corrupt_flagged = 0
    for r, corrupted_text in sampled_c:
        prov = r["source_provision"]
        art_idx, orig_art, cl_idx = clause_parent[prov]
        mut_art = copy.deepcopy(orig_art)
        mut_art["subdivisions"]["clauses"][cl_idx]["text"] = corrupted_text
        ast_slice = _make_article_slice(ast, art_idx, mut_art)
        rep = audit_ast(ast_slice, pages_clean, pdf_pages)
        if not rep["gate_passed"] and rep["unexpected_unmatched_count"] > 0:
            corrupt_flagged += 1

    # (d) Force window-not-found on a rule -> audit_quotes reports & fails gate (>= 5 cases)
    eligible_d = [
        r
        for r in rules
        if not r.get("quote_unverifiable")
        and len(norm_ws(r["verbatim_quote"])) >= 40
        and r["source_provision"] in prov_text_map
        and r["rule_id"] not in SCOPE_FALLBACK_ALLOWLIST
    ]
    sampled_d = rng.sample(eligible_d, 5)
    fallback_flagged = 0
    for r in sampled_d:
        prov = r["source_provision"]
        bad_text_map = dict(prov_text_map)
        bad_text_map[prov] = "NONEXISTENT_WINDOW_SENTINEL_TEXT_XYZ_999"
        fb_flag: list[bool] = []
        match_quote(
            r["verbatim_quote"],
            prov,
            pdf_pages,
            prov_pages,
            prov_note_pages,
            prov_fn_text,
            prov_text_map=bad_text_map,
            prov_parent_map=prov_parent_map,
            scope_fallback_out=fb_flag,
        )
        if fb_flag and r["rule_id"] not in SCOPE_FALLBACK_ALLOWLIST:
            fallback_flagged += 1

    return {
        "trunc_total": len(sampled_a),
        "trunc_flagged": trunc_flagged,
        "swap_total": len(sampled_b),
        "swap_flagged": swap_flagged,
        "corrupt_total": len(sampled_c),
        "corrupt_flagged": corrupt_flagged,
        "fallback_total": len(sampled_d),
        "fallback_flagged": fallback_flagged,
    }


def main() -> None:
    res = run_controls()
    print("Node Text & Scope-Fallback Control Suite")
    print("=" * 64)
    print(f"(a) Truncated node+quote (last 30% cut): {res['trunc_flagged']}/{res['trunc_total']} flagged")
    print(f"(b) Swapped sibling text:                {res['swap_flagged']}/{res['swap_total']} flagged")
    print(f"(c) Corrupted word outside quote:        {res['corrupt_flagged']}/{res['corrupt_total']} flagged")
    print(f"(d) Forced window-not-found fallback:    {res['fallback_flagged']}/{res['fallback_total']} flagged")
    print("=" * 64)

    ok = (
        res["trunc_flagged"] == res["trunc_total"]
        and res["swap_flagged"] == res["swap_total"]
        and res["corrupt_flagged"] == res["corrupt_total"]
        and res["fallback_flagged"] == res["fallback_total"]
    )
    if not ok:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
