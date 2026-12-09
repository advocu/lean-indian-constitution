#!/usr/bin/env python3
"""
Mandatory forensic reconciliation script:
Reconciles sources/normalized/constitution_ast.json (parsed directly from official 2026 PDF)
against:
  1. Official TOC (toc_index.json)
  2. GSMS-B/constitution-of-india-json (bootstrap cross-check dataset)
  3. Structural integrity checks (zero footnote leakage, schedule entry counts, subdivision counts)
Writes sources/normalized/reconciliation_report.json.
"""

from __future__ import annotations

import json
import re
from difflib import SequenceMatcher
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
NORM_DIR = ROOT / "sources" / "normalized"
BOOT_PATH = ROOT / "sources" / "bootstrap" / "CONSTITUTION_DATASET.json"


def strip_gsms_footnotes(txt: str) -> str:
    """Strip inline footnote digits + editorial brackets from GSMS-B text for comparison."""
    s = re.sub(r"\d+\*?\s*\[", "", txt)
    s = re.sub(r"\d+\*\*\*", "***", s)
    s = s.replace("[", "").replace("]", "")
    s = re.sub(r"\s+", " ", s).strip()
    return s


def norm_for_cmp(txt: str) -> str:
    s = txt.lower()
    s = re.sub(r"[\[\]\(\)\"\'“”‘’\—\–\-\.,;:\*\s]+", " ", s)
    return s.strip()


def main() -> None:
    ast = json.loads((NORM_DIR / "constitution_ast.json").read_text())
    toc = json.loads((NORM_DIR / "toc_index.json").read_text())
    gsms = json.loads(BOOT_PATH.read_text())

    ast_arts = {a["article"]: a for a in ast["articles"]}
    toc_arts = {a["article"]: a for a in toc["articles"]}
    gsms_arts = {a["article_number"]: a for a in gsms["articles"]}

    missing_vs_toc = sorted(set(toc_arts) - set(ast_arts))
    missing_vs_gsms = sorted(set(gsms_arts) - set(ast_arts))

    # Compare article texts
    discrepancies: list[dict] = []
    high_sim = 0
    for art_num, a in ast_arts.items():
        g = gsms_arts.get(art_num)
        if not g:
            continue
        # Strip heading from AST operative text to compare body against GSMS-B text
        op = a["operative_text"]
        m_head = re.match(r"^\s*\[?\d{1,3}[A-Z]*(?:-[A-Z]+)?\s*\.\s*[^—]+—(.*)$", op)
        if not m_head:
            m_head = re.match(r"^\s*\[?\d{1,3}[A-Z]*(?:-[A-Z]+)?\s*\.\s*[^()]+\.\s*(\(1\).*)$", op)
        ast_body = m_head.group(1).strip() if m_head else op
        g_clean = strip_gsms_footnotes(g["text"])

        n1 = norm_for_cmp(ast_body)
        n2 = norm_for_cmp(g_clean)
        ratio = SequenceMatcher(None, n1[:1200], n2[:1200]).ratio()
        if ratio >= 0.96:
            high_sim += 1
        else:
            discrepancies.append({
                "article": art_num,
                "status": a["status"],
                "similarity": round(ratio, 4),
                "ast_preview": ast_body[:180],
                "gsms_preview": g_clean[:180],
            })

    # Check footnote leaks in operative_text
    footnote_leaks: list[dict] = []
    for a in ast["articles"]:
        if a["status"] in ("omitted", "repealed"):
            continue
        if re.search(r"(?:Subs\.|Ins\.)\s+by\s+the\s+Constitution\s*\(", a["operative_text"]):
            footnote_leaks.append({"id": a["id"], "snippet": a["operative_text"][:160]})

    # Schedule unit counts
    sch_summary = []
    for s in ast["schedules"]:
        info = {
            "id": s["id"],
            "name": s["name"],
            "enabling_citation_raw": s["enabling_citation_raw"],
            "unit_count": len(s["units"]),
        }
        if s["schedule_number"] == 7:
            info["by_list"] = {
                lst: len([u for u in s["units"] if u.get("list") == lst])
                for lst in ("I", "II", "III")
            }
        sch_summary.append(info)

    # Status breakdown
    status_counts = {}
    for a in ast["articles"]:
        status_counts[a["status"]] = status_counts.get(a["status"], 0) + 1

    report = {
        "counts": ast["metadata"]["counts"],
        "article_status_breakdown": status_counts,
        "missing_vs_toc": missing_vs_toc,
        "missing_vs_gsms": missing_vs_gsms,
        "high_similarity_articles": high_sim,
        "discrepancy_count": len(discrepancies),
        "discrepancies": discrepancies,
        "footnote_leaks": footnote_leaks,
        "schedules_summary": sch_summary,
    }
    (NORM_DIR / "reconciliation_report.json").write_text(json.dumps(report, indent=2, ensure_ascii=False))
    print("Reconciliation summary:")
    print(f"  Missing vs TOC: {missing_vs_toc}")
    print(f"  Missing vs GSMS: {missing_vs_gsms}")
    print(f"  High similarity (>=0.96): {high_sim}/{len(ast_arts)}")
    print(f"  Discrepancies: {len(discrepancies)}")
    print(f"  Footnote leaks in operative articles: {len(footnote_leaks)}")
    for d in discrepancies[:15]:
        print("  DISC:", d["article"], d["status"], d["similarity"], "| AST:", d["ast_preview"][:70], "| GSMS:", d["gsms_preview"][:70])
    print("  Schedules:")
    for s in sch_summary:
        print("   ", s)


if __name__ == "__main__":
    main()
