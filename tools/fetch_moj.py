#!/usr/bin/env python3
"""Fetch official Taiwan Ministry of Justice (全國法規資料庫, law.moj.gov.tw) Open Data JSON archives.

Downloads:
  - https://law.moj.gov.tw/api/ch/law/json   -> data/raw/ChLaw.json.zip (+ extracted ChLaw.json)
  - https://law.moj.gov.tw/api/ch/order/json -> data/raw/ChOrder.json.zip (+ extracted ChOrder.json)

Both official archives already include active and repealed/abolished entries
(marked via LawAbandonNote == "廢").

Usage:
  python3 tools/fetch_moj.py [--force] [--out-dir data/raw]
"""

from __future__ import annotations

import argparse
import datetime as dt
import hashlib
import json
import sys
import urllib.request
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DEFAULT_RAW_DIR = ROOT / "data" / "raw"

SOURCES = [
    {
        "id": "ch_law",
        "label": "全國法規資料庫 中文法律(含憲法及廢止法律)",
        "url": "https://law.moj.gov.tw/api/ch/law/json",
        "zip_name": "ChLaw.json.zip",
        "json_name": "ChLaw.json",
    },
    {
        "id": "ch_order",
        "label": "全國法規資料庫 中文命令(含廢止命令)",
        "url": "https://law.moj.gov.tw/api/ch/order/json",
        "zip_name": "ChOrder.json.zip",
        "json_name": "ChOrder.json",
    },
]

USER_AGENT = "lean-tw-law/1.0 (+https://github.com/yu2001-s/lean-tw-law)"


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def download_file(url: str, dest: Path, timeout: int = 180) -> dict:
    req = urllib.request.Request(url, headers={"User-Agent": USER_AGENT})
    tmp = dest.with_suffix(dest.suffix + ".tmp")
    with urllib.request.urlopen(req, timeout=timeout) as resp:
        status = resp.status
        content_disp = resp.headers.get("Content-Disposition", "")
        content_len = resp.headers.get("Content-Length", "")
        with tmp.open("wb") as out:
            while True:
                buf = resp.read(1 << 18)
                if not buf:
                    break
                out.write(buf)
    tmp.replace(dest)
    return {
        "http_status": status,
        "content_disposition": content_disp,
        "content_length_header": content_len,
    }


def extract_json_from_zip(zip_path: Path, expected_json: str, out_dir: Path) -> tuple[Path, dict]:
    with zipfile.ZipFile(zip_path, "r") as zf:
        names = zf.namelist()
        target = expected_json if expected_json in names else next(
            (n for n in names if n.lower().endswith(".json")), None
        )
        if target is None:
            raise ValueError(f"No JSON file found inside {zip_path}: {names}")

        raw_bytes = zf.read(target)
        # Strip UTF-8 BOM if present when writing clean UTF-8 JSON copy
        has_bom = raw_bytes.startswith(b"\xef\xbb\xbf")
        text = raw_bytes.decode("utf-8-sig")

        # Validate JSON and read MOJ metadata
        parsed = json.loads(text)
        update_date = parsed.get("UpdateDate", "")
        law_count = len(parsed.get("Laws", []))

        out_json = out_dir / expected_json
        out_json.write_text(text, encoding="utf-8")

        # Also extract schema/manifest if present (namespaced per source)
        prefix = zip_path.stem.replace(".json", "")
        for extra in ("schema.csv", "manifest.csv"):
            if extra in names:
                extra_text = zf.read(extra).decode("utf-8-sig")
                (out_dir / f"{prefix}_{extra}").write_text(extra_text, encoding="utf-8")

        return out_json, {
            "zip_members": names,
            "had_utf8_bom": has_bom,
            "moj_update_date": update_date,
            "record_count": law_count,
            "json_size_bytes": out_json.stat().st_size,
            "json_sha256": sha256_file(out_json),
        }


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--out-dir", type=Path, default=DEFAULT_RAW_DIR)
    parser.add_argument("--force", action="store_true", help="Re-download even if zip exists")
    args = parser.parse_args()

    out_dir: Path = args.out_dir
    out_dir.mkdir(parents=True, exist_ok=True)

    fetched_at = dt.datetime.now(dt.timezone.utc).isoformat(timespec="seconds")
    manifest = {
        "fetched_at": fetched_at,
        "sources": [],
    }

    for src in SOURCES:
        zip_path = out_dir / src["zip_name"]
        json_path = out_dir / src["json_name"]
        http_meta: dict = {}

        if args.force or not zip_path.exists():
            print(f"[fetch] Downloading {src['url']} -> {zip_path} ...", flush=True)
            http_meta = download_file(src["url"], zip_path)
            print(
                f"[fetch] Downloaded {zip_path.name}: {zip_path.stat().st_size:,} bytes "
                f"(HTTP {http_meta.get('http_status')})",
                flush=True,
            )
        else:
            print(f"[fetch] Reusing existing {zip_path} ({zip_path.stat().st_size:,} bytes)", flush=True)

        extracted_path, zip_meta = extract_json_from_zip(zip_path, src["json_name"], out_dir)
        print(
            f"[fetch] Extracted {extracted_path.name}: {zip_meta['json_size_bytes']:,} bytes, "
            f"{zip_meta['record_count']:,} records, UpdateDate={zip_meta['moj_update_date']!r}, "
            f"BOM={zip_meta['had_utf8_bom']}",
            flush=True,
        )

        manifest["sources"].append(
            {
                "id": src["id"],
                "label": src["label"],
                "url": src["url"],
                "zip_file": src["zip_name"],
                "zip_size_bytes": zip_path.stat().st_size,
                "zip_sha256": sha256_file(zip_path),
                "json_file": src["json_name"],
                **http_meta,
                **zip_meta,
            }
        )

    manifest_path = out_dir / "fetch_manifest.json"
    manifest_path.write_text(json.dumps(manifest, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(f"[fetch] Wrote manifest -> {manifest_path}", flush=True)
    return 0


if __name__ == "__main__":
    sys.exit(main())
