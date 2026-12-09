#!/usr/bin/env python3
"""Download official Constitution Amendment Acts and write sources/MANIFEST.sha256."""

import concurrent.futures
import hashlib
import json
import os
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
OFFICIAL_DIR = ROOT / "sources" / "official"
AMEND_DIR = OFFICIAL_DIR / "amendments"
AMEND_DIR.mkdir(parents=True, exist_ok=True)


def download_amendment(entry: dict) -> tuple[int, str]:
    url = entry.get("pdf_url")
    if not url:
        return (entry["id"], "no_url")
    fname = f"{entry['id']}_{url.rsplit('/', 1)[-1]}"
    out = AMEND_DIR / fname
    if out.exists() and out.stat().st_size > 1000:
        return (entry["id"], "cached")
    req = urllib.request.Request(url, headers={"User-Agent": "Mozilla/5.0"})
    with urllib.request.urlopen(req, timeout=30) as resp:
        data = resp.read()
    out.write_bytes(data)
    return (entry["id"], f"ok:{len(data)}")


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(65536), b""):
            h.update(chunk)
    return h.hexdigest()


def main() -> None:
    meta_path = OFFICIAL_DIR / "amendment_acts_metadata.json"
    acts = json.loads(meta_path.read_text())
    with concurrent.futures.ThreadPoolExecutor(max_workers=8) as ex:
        results = list(ex.map(download_amendment, acts))
    ok = [r for r in results if r[1].startswith("ok") or r[1] == "cached"]
    failures = [r for r in results if r not in ok]
    print(f"Downloaded/cached Amendment Act PDFs: {len(ok)}/{len(acts)}")
    if failures:
        print("Failures:", failures)

    manifest_lines = []
    for p in sorted(OFFICIAL_DIR.rglob("*")):
        if p.is_file():
            rel = p.relative_to(ROOT / "sources")
            manifest_lines.append(f"{sha256_file(p)}  {rel}")
    manifest_path = ROOT / "sources" / "MANIFEST.sha256"
    manifest_path.write_text("\n".join(manifest_lines) + "\n")
    print(f"Wrote {len(manifest_lines)} checksums to {manifest_path}")


if __name__ == "__main__":
    main()
