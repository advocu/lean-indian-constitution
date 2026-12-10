"""Verify node title data quality in generated normalized JSON."""

import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
NODES_PATH = ROOT / "sources" / "normalized" / "references_and_nodes.json"
AST_PATH = ROOT / "sources" / "normalized" / "constitution_ast.json"
SUMMARY_METRICS_PATH = ROOT / "dist" / "grokbot_bundle" / "summary_metrics.json"
SCHEDULE_UNIT_LEVELS = {"scheduleEntry", "schedulePara", "scheduleForm", "scheduleSection"}


def main() -> None:
    data = json.loads(NODES_PATH.read_text(encoding="utf-8"))
    nodes = data["nodes"]
    by_id = {n["id"]: n for n in nodes}
    articles = [n for n in nodes if n["level"] == "article"]

    errors: list[str] = []
    titles = [(a["id"], a["title"].strip()) for a in articles]

    for aid, title in titles:
        if not title:
            errors.append(f"{aid}: empty title")
            continue
        if "CHAPTER" in title or "PART " in title:
            errors.append(f"{aid}: contains heading marker: {title!r}")
        for other_id, other_title in titles:
            if other_id != aid and other_title and (
                title.endswith(f". {other_title}") or title.endswith(f"] {other_title}")
            ):
                errors.append(f"{aid}: ends with {other_id} title {other_title!r}: {title!r}")

    # Explicit spot checks
    if by_id["art/18"]["title"].strip() != "Abolition of titles.":
        errors.append(f"art/18: expected 'Abolition of titles.', got {by_id['art/18']['title']!r}")
    if by_id["art/238"]["title"].strip() != "Omitted":
        errors.append(f"art/238: expected 'Omitted', got {by_id['art/238']['title']!r}")
    for aid in ("art/218", "art/330", "art/332", "art/334"):
        if not by_id[aid]["title"].strip():
            errors.append(f"{aid}: expected non-empty title")
    if "women" not in by_id["art/330A"]["title"].lower():
        errors.append(f"art/330A: expected title to mention 'women', got {by_id['art/330A']['title']!r}")

    # Node-wide title checks on references_and_nodes.json
    for n in nodes:
        nid = n["id"]
        ntitle = n["title"].strip()
        if not ntitle:
            errors.append(f"{nid}: empty title")
            continue
        if ntitle.endswith("Omitted.]") or ntitle.endswith("Omitted]"):
            errors.append(f"{nid}: title ends with Omitted bracket: {ntitle!r}")
        if n["level"] not in SCHEDULE_UNIT_LEVELS and ntitle == nid:
            errors.append(f"{nid}: title equals node id: {ntitle!r}")

    # Schedule-unit title checks on constitution_ast.json (title != id, literal substring of text)
    ast = json.loads(AST_PATH.read_text(encoding="utf-8"))
    sch_units = [u for s in ast["schedules"] for u in s["units"]]
    for u in sch_units:
        uid = u["id"]
        utitle = u.get("title", "").strip()
        utext = u.get("text", "")
        if not utitle:
            errors.append(f"{uid}: empty schedule-unit title")
            continue
        if utitle == uid:
            errors.append(f"{uid}: schedule-unit title equals node id")
        if utitle not in utext:
            errors.append(f"{uid}: schedule-unit title {utitle!r} not found in text {utext[:100]!r}")

    if SUMMARY_METRICS_PATH.exists():
        sm = json.loads(SUMMARY_METRICS_PATH.read_text(encoding="utf-8"))
        sm_schedule_units = sm["structural_counts"]["schedule_units"]
        if len(sch_units) != sm_schedule_units:
            errors.append(
                f"schedule_units mismatch: constitution_ast.json has {len(sch_units)} != summary_metrics.json {sm_schedule_units}"
            )
    else:
        errors.append(f"Missing summary_metrics.json at {SUMMARY_METRICS_PATH}")

    if errors:
        for e in errors:
            print(f"FAIL: {e}", file=sys.stderr)
        sys.exit(1)

    print(f"Checked {len(articles)} article titles, {len(nodes)} nodes, {len(sch_units)} schedule units: OK")


if __name__ == "__main__":
    main()
