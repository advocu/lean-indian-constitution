"""Verify node title data quality in generated normalized JSON."""

import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
NODES_PATH = ROOT / "sources" / "normalized" / "references_and_nodes.json"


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
    for aid in ("art/218", "art/330", "art/332", "art/334"):
        if not by_id[aid]["title"].strip():
            errors.append(f"{aid}: expected non-empty title")
    if "women" not in by_id["art/330A"]["title"].lower():
        errors.append(f"art/330A: expected title to mention 'women', got {by_id['art/330A']['title']!r}")

    if errors:
        for e in errors:
            print(f"FAIL: {e}", file=sys.stderr)
        sys.exit(1)

    print(f"Checked {len(articles)} article titles: OK")


if __name__ == "__main__":
    main()
