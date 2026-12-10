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
    build_prov_text_maps,
    match_quote,
    norm_ws,
)

SEED = 20261210
BROAD_DEL_SEED = 5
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
    prov_text_map, _, prov_parent_map = build_prov_text_maps(ast)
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

        lv = match_quote(
            q,
            prov,
            pdf_pages,
            prov_pages,
            prov_note_pages,
            prov_fn_text,
            prov_text_map=prov_text_map,
            prov_parent_map=prov_parent_map,
        )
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
        m_lv = match_quote(
            mutant,
            prov,
            pdf_pages,
            prov_pages,
            prov_note_pages,
            prov_fn_text,
            prov_text_map=prov_text_map,
            prov_parent_map=prov_parent_map,
        )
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
            splice,
            r1["source_provision"],
            pdf_pages,
            prov_pages,
            prov_note_pages,
            prov_fn_text,
            prov_text_map=prov_text_map,
            prov_parent_map=prov_parent_map,
        )
        if s_lv not in VALID_MATCH_LEVELS:
            splice_rejected += 1
        else:
            splice_leaked.append((r1["rule_id"], r2["rule_id"], s_lv))

    # (a) Wrong-clause control: up to 120 rules filed under a sibling clause
    sibling_clause_map: dict[str, str] = {}
    for a in ast["articles"]:
        clauses = a["subdivisions"]["clauses"]
        if len(clauses) >= 2:
            for idx, cl in enumerate(clauses):
                sib = clauses[(idx + 1) % len(clauses)]
                sibling_clause_map[cl["id"]] = sib["id"]

    wc_candidates = [
        r for r in rules
        if r["source_provision"] in sibling_clause_map and not r.get("quote_unverifiable")
    ]
    wc_sampled = rng.sample(wc_candidates, min(120, len(wc_candidates)))
    wc_exclusions: list[tuple[str, str, str]] = []
    wc_tested = 0
    wc_passed: list[tuple[str, str, str, str]] = []
    for r in wc_sampled:
        q = norm_ws(r["verbatim_quote"])
        sib_id = sibling_clause_map[r["source_provision"]]
        if q in prov_text_map.get(sib_id, ""):
            wc_exclusions.append((r["rule_id"], r["source_provision"], sib_id))
            continue
        wc_tested += 1
        lv = match_quote(
            q,
            sib_id,
            pdf_pages,
            prov_pages,
            prov_note_pages,
            prov_fn_text,
            prov_text_map=prov_text_map,
            prov_parent_map=prov_parent_map,
        )
        if lv in VALID_MATCH_LEVELS:
            wc_passed.append((r["rule_id"], r["source_provision"], sib_id, lv))

    # (b) Wrong-article control: up to 140 rules filed under neighbouring article
    art_ids = [a["id"] for a in ast["articles"]]
    neighbour_art_map: dict[str, str] = {}
    for idx, aid in enumerate(art_ids):
        if idx + 1 < len(art_ids):
            neighbour_art_map[aid] = art_ids[idx + 1]
        elif idx > 0:
            neighbour_art_map[aid] = art_ids[idx - 1]

    wa_candidates = [
        r for r in rules
        if _top_scope(r["source_provision"]) in neighbour_art_map and not r.get("quote_unverifiable")
    ]
    wa_sampled = rng.sample(wa_candidates, min(140, len(wa_candidates)))
    wa_exclusions: list[tuple[str, str, str]] = []
    wa_tested = 0
    wa_passed: list[tuple[str, str, str, str]] = []
    for r in wa_sampled:
        q = norm_ws(r["verbatim_quote"])
        nb_id = neighbour_art_map[_top_scope(r["source_provision"])]
        if q in prov_text_map.get(nb_id, ""):
            wa_exclusions.append((r["rule_id"], r["source_provision"], nb_id))
            continue
        wa_tested += 1
        lv = match_quote(
            q,
            nb_id,
            pdf_pages,
            prov_pages,
            prov_note_pages,
            prov_fn_text,
            prov_text_map=prov_text_map,
            prov_parent_map=prov_parent_map,
        )
        if lv in VALID_MATCH_LEVELS:
            wa_passed.append((r["rule_id"], r["source_provision"], nb_id, lv))

    # (c) Targeted SW-072 deletion controls: art/124/cl/4, art/124/cl/5, art/370
    rules_by_prov: dict[str, list[dict]] = {}
    for r in rules:
        rules_by_prov.setdefault(r["source_provision"], []).append(r)

    def _delete_first_word(text: str, target: str) -> str:
        words = text.split()
        for i, w in enumerate(words):
            if re.sub(r"[^A-Za-z0-9]", "", w) == target:
                return " ".join(words[:i] + words[i + 1 :])
        raise AssertionError(f"Word {target!r} not found in quote: {text[:80]}")

    def _delete_run(text: str, start: int, length: int) -> str:
        words = text.split()
        assert start + length < len(words), f"Quote too short ({len(words)} words) for run {length}"
        return " ".join(words[:start] + words[start + length :])

    r124_4 = rules_by_prov["art/124/cl/4"][0]
    r124_5 = rules_by_prov["art/124/cl/5"][0]
    r370 = rules_by_prov["art/370"][0]
    targeted_cases = [
        (r124_4, "word:President", _delete_first_word(norm_ws(r124_4["verbatim_quote"]), "President")),
        (r124_4, "run:15", _delete_run(norm_ws(r124_4["verbatim_quote"]), 5, 15)),
        (r124_5, "word:and", _delete_first_word(norm_ws(r124_5["verbatim_quote"]), "and")),
        (r124_5, "run:8", _delete_run(norm_ws(r124_5["verbatim_quote"]), 5, 8)),
        (r370, "run:12", _delete_run(norm_ws(r370["verbatim_quote"]), 5, 12)),
    ]
    targeted_leaked: list[tuple[str, str, str, str]] = []
    for r, label, mutant in targeted_cases:
        lv = match_quote(
            mutant,
            r["source_provision"],
            pdf_pages,
            prov_pages,
            prov_note_pages,
            prov_fn_text,
            prov_text_map=prov_text_map,
            prov_parent_map=prov_parent_map,
        )
        if lv in VALID_MATCH_LEVELS:
            targeted_leaked.append((r["rule_id"], r["source_provision"], label, lv))

    # (d) Broad deletion control (seed=5): all rules > 120 chars
    rng_broad = random.Random(BROAD_DEL_SEED)
    broad_rules = [r for r in rules if len(norm_ws(r["verbatim_quote"])) > 120]
    broad_word_leaked: list[tuple[str, str, str]] = []
    broad_run_leaked: list[tuple[str, str, str]] = []
    broad_run_tested = 0
    for r in broad_rules:
        rid = r["rule_id"]
        prov = r["source_provision"]
        words = norm_ws(r["verbatim_quote"]).split()
        alnum_idxs = [idx for idx, w in enumerate(words) if re.search(r"[0-9a-zA-Z]", w)]
        first_alnum, last_alnum = alnum_idxs[0], alnum_idxs[-1]
        interior = [idx for idx in alnum_idxs if first_alnum < idx < last_alnum]
        d_idx = rng_broad.choice(interior)
        w_mut = " ".join(words[:d_idx] + words[d_idx + 1 :])
        w_lv = match_quote(
            w_mut,
            prov,
            pdf_pages,
            prov_pages,
            prov_note_pages,
            prov_fn_text,
            prov_text_map=prov_text_map,
            prov_parent_map=prov_parent_map,
        )
        if w_lv in VALID_MATCH_LEVELS:
            broad_word_leaked.append((rid, prov, w_lv))

        if last_alnum - first_alnum >= 10:
            broad_run_tested += 1
            run_len = min(rng_broad.randint(8, 15), last_alnum - first_alnum - 1)
            r_start = rng_broad.randint(first_alnum + 1, last_alnum - run_len)
            r_mut = " ".join(words[:r_start] + words[r_start + run_len :])
            r_lv = match_quote(
                r_mut,
                prov,
                pdf_pages,
                prov_pages,
                prov_note_pages,
                prov_fn_text,
                prov_text_map=prov_text_map,
                prov_parent_map=prov_parent_map,
            )
            if r_lv in VALID_MATCH_LEVELS:
                broad_run_leaked.append((rid, prov, r_lv))

    print("Quote Matcher Controls Summary (seed=20261210, broad_seed=5)")
    print("=" * 64)
    print(f"Unmutated (>= 60 chars) passed:  {unmutated_pass}/100")
    print(f"One-word-deleted rejected:       {deleted_word_rejected}/100")
    print(f"Adjacent head/tail splices rej.: {splice_rejected}/55")
    print(f"Wrong-clause passed:             {len(wc_passed)}/{wc_tested} (excluded: {len(wc_exclusions)})")
    print(f"Wrong-article passed:            {len(wa_passed)}/{wa_tested} (excluded: {len(wa_exclusions)})")
    print(f"Targeted SW-072 del. passed:     {len(targeted_leaked)}/{len(targeted_cases)}")
    print(f"Broad word-del (>120ch) passed:  {len(broad_word_leaked)}/{len(broad_rules)}")
    print(f"Broad run-del (8+w) passed:      {len(broad_run_leaked)}/{broad_run_tested}")
    print("=" * 64)

    if unmutated_fail:
        print("Unmutated failures:", unmutated_fail)
    if deleted_word_leaked:
        print("Deleted-word leaks:", deleted_word_leaked)
    if splice_leaked:
        print("Splice leaks:", splice_leaked)
    if wc_exclusions:
        print("Wrong-clause exclusions:", wc_exclusions)
    if wc_passed:
        print("Wrong-clause passes:", wc_passed)
    if wa_exclusions:
        print("Wrong-article exclusions:", wa_exclusions)
    if wa_passed:
        print("Wrong-article passes:", wa_passed)
    if targeted_leaked:
        print("Targeted SW-072 leaks:", targeted_leaked)
    if broad_word_leaked:
        print("Broad word-del leaks:", broad_word_leaked)
    if broad_run_leaked:
        print("Broad run-del leaks:", broad_run_leaked)

    assert unmutated_pass == 100, f"Unmutated failures: {unmutated_fail}"
    assert deleted_word_rejected == 100, f"Deleted-word leaks: {deleted_word_leaked}"
    assert splice_rejected == 55, f"Splice leaks: {splice_leaked}"
    assert len(wc_passed) == 0, f"Wrong-clause passes: {wc_passed}"
    assert len(wa_passed) == 0, f"Wrong-article passes: {wa_passed}"
    assert len(targeted_leaked) == 0, f"Targeted SW-072 leaks: {targeted_leaked}"
    assert len(broad_word_leaked) == 0, f"Broad word-del leaks: {broad_word_leaked}"
    assert len(broad_run_leaked) == 0, f"Broad run-del leaks: {broad_run_leaked}"

    return {
        "unmutated_pass": unmutated_pass,
        "deleted_word_rejected": deleted_word_rejected,
        "splice_rejected": splice_rejected,
        "wrong_clause_passed": len(wc_passed),
        "wrong_article_passed": len(wa_passed),
        "targeted_sw072_passed": len(targeted_leaked),
        "broad_word_del_passed": len(broad_word_leaked),
        "broad_run_del_passed": len(broad_run_leaked),
    }


def test_quote_matcher_controls() -> None:
    run_controls()


if __name__ == "__main__":
    run_controls()
