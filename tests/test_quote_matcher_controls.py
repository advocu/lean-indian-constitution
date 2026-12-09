#!/usr/bin/env python3
"""
Negative & positive control suite for the PDF quote matcher (SW-061).

Uses random.Random(20261210) to test:
  1. 100 unmutated rules (>= 60 chars) pass on their source node's page span.
  2. 100 one-word-deleted mutants (one interior alphanumeric word deleted) fail.
  3. 55 head/tail splices (first half of rule i + second half of rule i+1 within
     the same source article/schedule) fail.
"""

from __future__ import annotations

import json
import random
import re
import sys
from pathlib import Path

_ROOT = Path(__file__).resolve().parent.parent
if str(_ROOT) not in sys.path:
    sys.path.insert(0, str(_ROOT))

from tests.audit_quotes import (
    NORM_DIR,
    PDF_PATH,
    build_pdf_pages,
    build_prov_page_map,
    match_quote,
    norm_ws,
)

SEED = 20261210
VALID_MATCH_LEVELS = {"L0", "L1", "L2", "L3", "L4", "L5"}


def _top_scope(prov_id: str) -> str:
    parts = prov_id.split("/")
    return "/".join(parts[:2]) if len(parts) >= 2 else prov_id


def run_controls() -> dict[str, int]:
    rng = random.Random(SEED)

    ast = json.loads((NORM_DIR / "constitution_ast.json").read_text())
    pages_clean = json.loads((NORM_DIR / "pages_clean.json").read_text())
    rules = json.loads((NORM_DIR / "typed_rules.json").read_text())["rules"]

    prov_pages, prov_note_pages, prov_fn_text = build_prov_page_map(ast, pages_clean)
    pdf_pages = build_pdf_pages(PDF_PATH, pages_clean)

    eligible = [r for r in rules if len(norm_ws(r["verbatim_quote"])) >= 60]
    sampled_100 = rng.sample(eligible, 100)

    unmutated_pass = 0
    unmutated_fail: list[tuple[str, str]] = []
    deleted_word_rejected = 0
    deleted_word_leaked: list[tuple[str, str]] = []

    for r in sampled_100:
        rid = r["rule_id"]
        prov = r["source_provision"]
        q = norm_ws(r["verbatim_quote"])

        lv = match_quote(q, prov, pdf_pages, prov_pages, prov_note_pages, prov_fn_text)
        if lv in VALID_MATCH_LEVELS:
            unmutated_pass += 1
        else:
            unmutated_fail.append((rid, lv))

        words = q.split()
        interior_idxs = [
            idx for idx in range(1, len(words) - 1) if re.search(r"[0-9a-zA-Z]", words[idx])
        ]
        del_idx = rng.choice(interior_idxs)
        mutant = " ".join(words[:del_idx] + words[del_idx + 1 :])
        m_lv = match_quote(mutant, prov, pdf_pages, prov_pages, prov_note_pages, prov_fn_text)
        if m_lv not in VALID_MATCH_LEVELS:
            deleted_word_rejected += 1
        else:
            deleted_word_leaked.append((rid, m_lv))

    adjacent_pairs: list[tuple[dict, dict]] = []
    for i in range(len(rules) - 1):
        r1, r2 = rules[i], rules[i + 1]
        q1, q2 = norm_ws(r1["verbatim_quote"]), norm_ws(r2["verbatim_quote"])
        if (
            len(q1) >= 60
            and len(q2) >= 60
            and q1 != q2
            and _top_scope(r1["source_provision"]) == _top_scope(r2["source_provision"])
        ):
            adjacent_pairs.append((r1, r2))

    sampled_splices = rng.sample(adjacent_pairs, 55)
    splice_rejected = 0
    splice_leaked: list[tuple[str, str, str]] = []

    for r1, r2 in sampled_splices:
        w1 = norm_ws(r1["verbatim_quote"]).split()
        w2 = norm_ws(r2["verbatim_quote"]).split()
        splice = " ".join(w1[: len(w1) // 2] + w2[len(w2) // 2 :])
        s_lv = match_quote(
            splice, r1["source_provision"], pdf_pages, prov_pages, prov_note_pages, prov_fn_text
        )
        if s_lv not in VALID_MATCH_LEVELS:
            splice_rejected += 1
        else:
            splice_leaked.append((r1["rule_id"], r2["rule_id"], s_lv))

    print("Quote Matcher Controls Summary (seed=20261210)")
    print("=" * 64)
    print(f"Unmutated (>= 60 chars) passed:  {unmutated_pass}/100")
    print(f"One-word-deleted rejected:       {deleted_word_rejected}/100")
    print(f"Adjacent head/tail splices rej.: {splice_rejected}/55")
    print("=" * 64)

    if unmutated_fail:
        print("Unmutated failures:", unmutated_fail)
    if deleted_word_leaked:
        print("Deleted-word leaks:", deleted_word_leaked)
    if splice_leaked:
        print("Splice leaks:", splice_leaked)

    assert unmutated_pass == 100, f"Unmutated failures: {unmutated_fail}"
    assert deleted_word_rejected == 100, f"Deleted-word leaks: {deleted_word_leaked}"
    assert splice_rejected == 55, f"Splice leaks: {splice_leaked}"

    return {
        "unmutated_pass": unmutated_pass,
        "deleted_word_rejected": deleted_word_rejected,
        "splice_rejected": splice_rejected,
    }


def test_quote_matcher_controls() -> None:
    run_controls()


if __name__ == "__main__":
    run_controls()
