#!/usr/bin/env python3
"""Parse raw MOJ Open Data JSON files (ChLaw.json, ChOrder.json) into normalized corpus.json.

Outputs:
  - data/corpus.json       (full normalized corpus matching lean-tw-law schema)
  - data/corpus_stats.json (summary statistics, category breakdowns, parsing diagnostics)

Usage:
  python3 tools/parse_corpus.py [--raw-dir data/raw] [--out data/corpus.json]
"""

from __future__ import annotations

import argparse
import collections
import datetime as dt
import json
import re
import sys
from pathlib import Path
from typing import Any

ROOT = Path(__file__).resolve().parent.parent
DEFAULT_RAW_DIR = ROOT / "data" / "raw"
DEFAULT_OUT = ROOT / "data" / "corpus.json"
DEFAULT_STATS = ROOT / "data" / "corpus_stats.json"

# ---------------------------------------------------------------------------
# Numeral parsing helpers
# ---------------------------------------------------------------------------

CN_DIGITS = {
    "零": 0, "○": 0, "〇": 0,
    "一": 1, "二": 2, "三": 3, "四": 4, "五": 5,
    "六": 6, "七": 7, "八": 8, "九": 9,
}
CN_UNITS = {"十": 10, "百": 100, "千": 1000}
STEM_TO_NUM = {ch: i + 1 for i, ch in enumerate("甲乙丙丁戊己庚辛壬癸")}
FULLWIDTH_TRANS = str.maketrans("０１２３４５６７８９", "0123456789")


def cn_to_int(s: str) -> int | None:
    """Convert Chinese numeral (一..九千九百九十九, 廿, 卅) or Arabic digits to int."""
    s = s.strip().translate(FULLWIDTH_TRANS)
    if not s:
        return None
    if s.isdigit():
        return int(s)
    if s in STEM_TO_NUM:
        return STEM_TO_NUM[s]
    # Expand shorthand 廿 (20), 卅 (30)
    s = s.replace("廿", "二十").replace("卅", "三十")

    total = 0
    current = 0
    saw_unit = False
    for ch in s:
        if ch in CN_DIGITS:
            d = CN_DIGITS[ch]
            if d == 0:
                continue
            current = current * 10 + d if (not saw_unit and current > 0) else d
        elif ch in CN_UNITS:
            saw_unit = True
            unit = CN_UNITS[ch]
            if current == 0:
                current = 1
            total += current * unit
            current = 0
        else:
            return None
    total += current
    return total if total > 0 else None


# ---------------------------------------------------------------------------
# Normalization helpers
# ---------------------------------------------------------------------------

PCODE_RE = re.compile(r"pcode=([A-Za-z0-9]+)", re.IGNORECASE)
DELETED_RE = re.compile(r"^[（(]?\s*(?:本條)?刪除\s*[）)]?[。\.．]?$")

CHAPTER_UNIT_LEVEL = {
    "編": 0,
    "章": 1,
    "節": 2,
    "款": 3,
    "目": 4,
}
CHAPTER_UNIT_RE = re.compile(
    r"^(?:第\s*)+[一二三四五六七八九十百零○\d]+(?:之[一二三四五六七八九十\d]+)?\s*([編章節款目])"
)


def extract_pcode(url: str) -> str:
    m = PCODE_RE.search(url or "")
    if not m:
        raise ValueError(f"Cannot extract pcode from LawURL: {url!r}")
    return m.group(1).upper()


def normalize_article_no(raw_no: str) -> str:
    """Normalize MOJ ArticleNo to canonical form: '第 184-1 條' -> '184-1', '第 184 條之 1' -> '184-1'."""
    s = raw_no.strip().translate(FULLWIDTH_TRANS)
    # Remove spaces
    s = re.sub(r"\s+", "", s)
    # Strip leading 第
    if s.startswith("第"):
        s = s[1:]
    # Convert 條之 -> - and trailing 條 -> ""
    s = s.replace("條之", "-")
    if s.endswith("條"):
        s = s[:-1]
    s = s.replace("之", "-")
    return s


def is_deleted_article(content: str) -> bool:
    return bool(DELETED_RE.match((content or "").strip()))


def normalize_chapter_title(raw: str) -> tuple[int, str]:
    """Return (hierarchy_level, normalized_title) for a Type-'C' chapter header."""
    leading_spaces = len(raw) - len(raw.lstrip(" \t"))
    title = re.sub(r"[ \t　]+", " ", raw.strip())
    m = CHAPTER_UNIT_RE.match(title)
    if m:
        level = CHAPTER_UNIT_LEVEL[m.group(1)]
    else:
        # MOJ indents 編=0, 章=3, 節=6, 款=9, 目=12
        level = min(4, leading_spaces // 3)
    return level, title


# ---------------------------------------------------------------------------
# Paragraph / Item / Subitem (項 / 款 / 目) parser
# ---------------------------------------------------------------------------

CN_NUM_CLASS = r"[一二三四五六七八九十百千零○〇廿卅]+"
BOX_CHARS = set("┌┬┐├┼┤└┴┘│─═║╔╗╚╝╠╣╦╩╬━┃┏┓┗┛┣┫┳┻╋")

RE_ITEM_CN = re.compile(rf"^({CN_NUM_CLASS})(?:、|[ \u3000\t]+)(.*)$")
RE_ITEM_CLASS = re.compile(rf"^(第\s*(?:{CN_NUM_CLASS}|\d+)\s*類)(?:[：:]|[ \u3000\t]+)(.*)$")
RE_ITEM_CLASS_NUM = re.compile(rf"^第\s*({CN_NUM_CLASS}|\d+)\s*類")
RE_SUB_CN_PAREN = re.compile(rf"^([（(]({CN_NUM_CLASS})[）)])(.*)$")
RE_SUB_STEM_PAREN = re.compile(r"^([（(]([甲乙丙丁戊己庚辛壬癸])[）)])(.*)$")
RE_SUB_STEM_INDENTED = re.compile(r"^([甲乙丙丁戊己庚辛壬癸])、(.*)$")
RE_SUB_ARABIC_DOT = re.compile(r"^(([1-9]\d{0,2})[\.．、])(?!\d)(.*)$")
RE_SUB_ARABIC_PAREN = re.compile(r"^([（(]([1-9]\d{0,2})[）)])(.*)$")
RE_NOTE = re.compile(r"^(?:附\s*註|備\s*註|[（(]\s*備\s*註)\s*[：:]")
RE_DIVIDER = re.compile(r"^[─━═\-=_]{3,}")
RE_CN_COMPOUND_START = re.compile(r"^[一二三四五六七八九十]、[二三四五六七八九十](?:等|級|審|類|年|月|日|次|項|款|目|樓|成|組|區|期|階段|專科)")


def _classify_line(raw_line: str) -> dict[str, Any]:
    lsp = len(raw_line) - len(raw_line.lstrip(" 　\t"))
    s = raw_line.lstrip(" 　\t").rstrip()
    s_ascii_lead = s[:8].translate(FULLWIDTH_TRANS) + s[8:]

    if not s:
        return {"kind": "EMPTY", "lsp": lsp, "raw": raw_line, "s": s}

    if s[0] in BOX_CHARS or RE_DIVIDER.match(s):
        return {"kind": "BOX", "lsp": lsp, "raw": raw_line, "s": s}

    if RE_NOTE.match(s):
        return {"kind": "NOTE", "lsp": lsp, "raw": raw_line, "s": s}

    # Check Chinese item marker 一、 二、 ... (guard against prose like "一、二等親")
    m = RE_ITEM_CN.match(s)
    if m and not RE_CN_COMPOUND_START.match(s):
        num = cn_to_int(m.group(1))
        if num is not None:
            return {
                "kind": "ITEM_CN",
                "lsp": lsp,
                "raw": raw_line,
                "s": s,
                "num": num,
                "marker_raw": m.group(1),
                "body": m.group(2).strip(),
            }

    # Check 第一類：... / 第一類  ... / 第 1 類 ...
    m = RE_ITEM_CLASS.match(s)
    if m:
        m_num = RE_ITEM_CLASS_NUM.match(m.group(1))
        num = cn_to_int(m_num.group(1)) if m_num else None
        if num is not None:
            return {
                "kind": "ITEM_CLASS",
                "lsp": lsp,
                "raw": raw_line,
                "s": s,
                "num": num,
                "marker_raw": re.sub(r"\s+", "", m.group(1)),
                "body": m.group(2).strip(),
            }

    # Check （一） / (一)
    m = RE_SUB_CN_PAREN.match(s)
    if m:
        num = cn_to_int(m.group(2))
        if num is not None:
            return {
                "kind": "SUB_CN_PAREN",
                "lsp": lsp,
                "raw": raw_line,
                "s": s,
                "num": num,
                "marker_raw": m.group(1),
                "body": m.group(3).strip(),
            }

    # Check （甲） / (甲)
    m = RE_SUB_STEM_PAREN.match(s)
    if m:
        num = cn_to_int(m.group(2))
        if num is not None:
            return {
                "kind": "SUB_STEM_PAREN",
                "lsp": lsp,
                "raw": raw_line,
                "s": s,
                "num": num,
                "marker_raw": m.group(1),
                "body": m.group(3).strip(),
            }

    # Check indented 甲、 乙、
    if lsp > 0:
        m = RE_SUB_STEM_INDENTED.match(s)
        if m:
            num = cn_to_int(m.group(1))
            if num is not None:
                return {
                    "kind": "SUB_STEM",
                    "lsp": lsp,
                    "raw": raw_line,
                    "s": s,
                    "num": num,
                    "marker_raw": m.group(1),
                    "body": m.group(2).strip(),
                }

    # Check 1. / 1、 / （1） / (1) (fullwidth digits normalized at start)
    m = RE_SUB_ARABIC_DOT.match(s_ascii_lead)
    if m:
        return {
            "kind": "SUB_ARABIC",
            "lsp": lsp,
            "raw": raw_line,
            "s": s,
            "num": int(m.group(2)),
            "marker_raw": m.group(1),
            "body": m.group(3).strip(),
        }

    m = RE_SUB_ARABIC_PAREN.match(s_ascii_lead)
    if m:
        return {
            "kind": "SUB_ARABIC",
            "lsp": lsp,
            "raw": raw_line,
            "s": s,
            "num": int(m.group(2)),
            "marker_raw": m.group(1),
            "body": m.group(3).strip(),
        }

    return {"kind": "PLAIN", "lsp": lsp, "raw": raw_line, "s": s}


def _mark_formula_lines(parsed_lines: list[dict[str, Any]]) -> list[bool]:
    """Identify multi-line ASCII fraction formula lines (numerator / bar / denominator)."""
    n = len(parsed_lines)
    is_formula = [False] * n
    for i, info in enumerate(parsed_lines):
        s = info["s"]
        if "───" in s or "━━━" in s:
            is_formula[i] = True
            # Preceding short numerator line (not line 0, no sentence-ending punctuation)
            if i > 0 and parsed_lines[i - 1]["kind"] == "PLAIN":
                prev_s = parsed_lines[i - 1]["s"]
                if len(prev_s) <= 30 and not prev_s.endswith(("。", "：", ":")):
                    is_formula[i - 1] = True
            # Following short denominator line(s)
            j = i + 1
            while j < n and j <= i + 2:
                if parsed_lines[j]["kind"] == "PLAIN":
                    nxt_s = parsed_lines[j]["s"]
                    if len(nxt_s) <= 30 and not nxt_s.endswith(("。", "：", ":")):
                        is_formula[j] = True
                        j += 1
                        continue
                break
    return is_formula


def _continues_seq(
    parsed_lines: list[dict[str, Any]],
    start_idx: int,
    target_kind: str,
    expected_num: int,
    stop_kinds: tuple[str, ...] = (),
) -> bool:
    """Return True if a later line continues the current numbered sequence with expected_num
    before the sequence restarts at 1 or hits a higher-level marker."""
    for j in range(start_idx, len(parsed_lines)):
        k = parsed_lines[j]["kind"]
        if k in stop_kinds:
            return False
        if k == target_kind:
            num = parsed_lines[j]["num"]
            if num == expected_num:
                return True
            if num == 1:
                return False
            # Handle rare numbering gaps (e.g. item 1 -> item 3) only if closely following?
            # Be conservative: only match exact next or +2 if within 2 lines
            if expected_num < num <= expected_num + 1 and j - start_idx <= 2:
                return True
            return False
    return False


def _append_text(node: dict[str, Any], line_text: str, lsp: int) -> None:
    """Append a continuation line onto a paragraph/item/subitem's text cleanly."""
    prev = node.get("text", "")
    if not prev:
        node["text"] = line_text
        return
    # If hard-wrapped mid-sentence (indented continuation where previous text doesn't end a clause/sentence)
    if lsp > 0 and not prev.endswith(("。", "：", ":", "；", "！", "？", "\n")):
        node["text"] = prev + line_text
    else:
        node["text"] = prev + "\n" + line_text


def parse_paragraphs(content: str) -> list[dict[str, Any]]:
    """Parse MOJ ArticleContent into structured paragraphs (項) -> items (款) -> subitems (目)."""
    raw_lines = content.replace("\r\n", "\n").replace("\r", "\n").split("\n")
    parsed_lines = [_classify_line(ln) for ln in raw_lines]
    parsed_lines = [p for p in parsed_lines if p["kind"] != "EMPTY"]
    if not parsed_lines:
        return []

    is_formula = _mark_formula_lines(parsed_lines)

    paragraphs: list[dict[str, Any]] = []
    cur_para: dict[str, Any] | None = None
    cur_item: dict[str, Any] | None = None
    cur_subitem: dict[str, Any] | None = None
    cur_subsubitem: dict[str, Any] | None = None

    in_class_seq = 0
    in_item_seq = 0
    in_sub_seq = 0

    def active_text_node() -> dict[str, Any]:
        if cur_subsubitem is not None:
            return cur_subsubitem
        if cur_subitem is not None:
            return cur_subitem
        if cur_item is not None:
            return cur_item
        assert cur_para is not None
        return cur_para

    def start_new_para(text: str) -> None:
        nonlocal cur_para, cur_item, cur_subitem, cur_subsubitem
        nonlocal in_class_seq, in_item_seq, in_sub_seq
        cur_para = {"num": len(paragraphs) + 1, "text": text, "items": []}
        paragraphs.append(cur_para)
        cur_item = None
        cur_subitem = None
        cur_subsubitem = None
        in_class_seq = 0
        in_item_seq = 0
        in_sub_seq = 0

    for i, info in enumerate(parsed_lines):
        kind = info["kind"]
        lsp = info["lsp"]
        s = info["s"]

        # Line 0 always opens Paragraph 1
        if i == 0:
            # Special case: article starts directly with 一、 followed by 二、 (no lead-in sentence)
            if (
                kind == "ITEM_CN"
                and info["num"] == 1
                and _continues_seq(parsed_lines, 1, "ITEM_CN", 2)
            ):
                start_new_para("")
                item = {
                    "num": str(info["num"]),
                    "raw": info["marker_raw"],
                    "text": info["body"],
                    "subitems": [],
                }
                cur_para["items"].append(item)
                cur_item = item
                in_item_seq = info["num"]
            else:
                start_new_para(s)
            continue

        assert cur_para is not None

        # ASCII boxes, dividers, notes, and fraction formulas attach to current active node
        if kind in ("BOX", "NOTE") or is_formula[i]:
            _append_text(active_text_node(), s, lsp)
            continue

        # 第一類 / 第二類 ...
        if kind == "ITEM_CLASS":
            if info["num"] == 1 or in_class_seq > 0:
                item = {
                    "num": str(info["num"]),
                    "raw": info["marker_raw"],
                    "text": info["body"],
                    "subitems": [],
                }
                cur_para["items"].append(item)
                cur_item = item
                cur_subitem = None
                cur_subsubitem = None
                in_class_seq = info["num"]
                in_item_seq = 0
                in_sub_seq = 0
                continue
            # Otherwise fall through as PLAIN

        # 一、 二、 ... (款)
        if kind == "ITEM_CN":
            # Guard: if we are NOT in an item sequence and num > 1 and no next item follows,
            # could this be a standalone prose line? Rarely; check if cur_para already has items or num == 1 or continues.
            if in_class_seq > 0 and cur_item is not None:
                # Inside 第一類..第十類 (e.g. 所得稅法 第14條 第三類 -> 一、二、三、)
                sub = {
                    "num": str(info["num"]),
                    "raw": info["marker_raw"],
                    "text": info["body"],
                }
                cur_item["subitems"].append(sub)
                cur_subitem = sub
                cur_subsubitem = None
                in_item_seq = info["num"]
                in_sub_seq = 0
                continue

            item = {
                "num": str(info["num"]),
                "raw": info["marker_raw"],
                "text": info["body"],
                "subitems": [],
            }
            cur_para["items"].append(item)
            cur_item = item
            cur_subitem = None
            cur_subsubitem = None
            in_item_seq = info["num"]
            in_sub_seq = 0
            continue

        # （一） / （甲） / indented 甲、 (目)
        if kind in ("SUB_CN_PAREN", "SUB_STEM_PAREN", "SUB_STEM"):
            if in_class_seq > 0 and cur_subitem is not None:
                # 3rd-level inside 第一類 -> 一、 -> （一） (所得稅法 第14條)
                sub2 = {
                    "num": str(info["num"]),
                    "raw": info["marker_raw"],
                    "text": info["body"],
                }
                cur_subitem.setdefault("subitems", []).append(sub2)
                cur_subsubitem = sub2
                in_sub_seq = info["num"]
            elif cur_item is not None:
                sub = {
                    "num": str(info["num"]),
                    "raw": info["marker_raw"],
                    "text": info["body"],
                }
                cur_item["subitems"].append(sub)
                cur_subitem = sub
                cur_subsubitem = None
                in_sub_seq = info["num"]
            else:
                # Paragraph uses （一）.. directly without 一、
                item = {
                    "num": str(info["num"]),
                    "raw": info["marker_raw"],
                    "text": info["body"],
                    "subitems": [],
                }
                cur_para["items"].append(item)
                cur_item = item
                cur_subitem = None
                cur_subsubitem = None
                in_sub_seq = info["num"]
            continue

        # 1. / 1、 / （1） (4th-level or subitem)
        if kind == "SUB_ARABIC":
            if cur_subitem is not None:
                sub2 = {
                    "num": str(info["num"]),
                    "raw": info["marker_raw"],
                    "text": info["body"],
                }
                cur_subitem.setdefault("subitems", []).append(sub2)
                cur_subsubitem = sub2
            elif cur_item is not None:
                sub = {
                    "num": str(info["num"]),
                    "raw": info["marker_raw"],
                    "text": info["body"],
                }
                cur_item["subitems"].append(sub)
                cur_subitem = sub
                cur_subsubitem = None
            else:
                item = {
                    "num": str(info["num"]),
                    "raw": info["marker_raw"],
                    "text": info["body"],
                    "subitems": [],
                }
                cur_para["items"].append(item)
                cur_item = item
                cur_subitem = None
                cur_subsubitem = None
            continue

        # PLAIN line: decide whether continuation of current item/para or a NEW paragraph (項)
        # Rule 1: Any leading indentation means continuation/sub-block, NEVER a new top-level 項
        if lsp > 0:
            _append_text(active_text_node(), s, lsp)
            continue

        # Rule 2: Sandwiched inside an ongoing numbered sequence (目 / 款 / 類)
        if in_sub_seq > 0 and _continues_seq(
            parsed_lines, i + 1, "SUB_CN_PAREN", in_sub_seq + 1, stop_kinds=("ITEM_CN", "ITEM_CLASS")
        ):
            _append_text(active_text_node(), s, lsp)
            continue

        if in_item_seq > 0 and _continues_seq(
            parsed_lines, i + 1, "ITEM_CN", in_item_seq + 1, stop_kinds=("ITEM_CLASS",)
        ):
            _append_text(cur_subitem if (in_class_seq > 0 and cur_subitem is not None) else (cur_item or cur_para), s, lsp)
            continue

        if in_class_seq > 0 and _continues_seq(
            parsed_lines, i + 1, "ITEM_CLASS", in_class_seq + 1
        ):
            _append_text(cur_item or cur_para, s, lsp)
            continue

        # Rule 3: Genuine new paragraph (項)
        start_new_para(s)

    return paragraphs


# ---------------------------------------------------------------------------
# Main corpus assembly
# ---------------------------------------------------------------------------

def parse_law_record(raw_law: dict[str, Any]) -> tuple[dict[str, Any], dict[str, int]]:
    pcode = extract_pcode(raw_law.get("LawURL", ""))
    level = (raw_law.get("LawLevel") or "").strip()
    category = level if level in ("憲法", "法律", "命令") else "命令"
    abandon_note = (raw_law.get("LawAbandonNote") or "").strip()
    status = "repealed" if abandon_note else "inForce"

    chapter_stack: list[tuple[int, str]] = []
    articles: list[dict[str, Any]] = []

    counts = {
        "articles": 0,
        "active_articles": 0,
        "deleted_articles": 0,
        "chapter_headers": 0,
        "paragraphs": 0,
        "items": 0,
        "subitems": 0,
    }

    for entry in raw_law.get("LawArticles", []):
        art_type = (entry.get("ArticleType") or "").strip()
        if art_type == "C":
            counts["chapter_headers"] += 1
            ch_level, ch_title = normalize_chapter_title(entry.get("ArticleContent", ""))
            while chapter_stack and chapter_stack[-1][0] >= ch_level:
                chapter_stack.pop()
            chapter_stack.append((ch_level, ch_title))
            continue

        if art_type != "A":
            continue

        raw_no = (entry.get("ArticleNo") or "").strip()
        canon_no = normalize_article_no(raw_no)
        content = entry.get("ArticleContent") or ""
        chapter_str = " > ".join(t for _, t in chapter_stack)

        deleted = is_deleted_article(content)
        art_status = "deleted" if deleted else "inForce"
        paragraphs = [] if deleted else parse_paragraphs(content)

        counts["articles"] += 1
        if deleted:
            counts["deleted_articles"] += 1
        else:
            counts["active_articles"] += 1
        counts["paragraphs"] += len(paragraphs)
        for p in paragraphs:
            counts["items"] += len(p["items"])
            for it in p["items"]:
                counts["subitems"] += len(it.get("subitems", []))

        articles.append(
            {
                "no": canon_no,
                "raw_no": raw_no,
                "chapter": chapter_str,
                "status": art_status,
                "content": content,
                "paragraphs": paragraphs,
            }
        )

    law_obj = {
        "pcode": pcode,
        "name": (raw_law.get("LawName") or "").strip(),
        "category": category,
        "level": level,
        "status": status,
        "modified_date": (raw_law.get("LawModifiedDate") or "").strip(),
        "effective_date": (raw_law.get("LawEffectiveDate") or "").strip(),
        "abandon_note": abandon_note,
        "url": (raw_law.get("LawURL") or "").strip(),
        "articles": articles,
    }
    return law_obj, counts


def build_corpus(raw_dir: Path) -> tuple[dict[str, Any], dict[str, Any]]:
    manifest_path = raw_dir / "fetch_manifest.json"
    if manifest_path.exists():
        manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
        fetched_at = manifest.get("fetched_at") or dt.datetime.now(dt.timezone.utc).isoformat(timespec="seconds")
        sources_meta = manifest.get("sources", [])
    else:
        fetched_at = dt.datetime.now(dt.timezone.utc).isoformat(timespec="seconds")
        sources_meta = []

    raw_files = [
        ("ch_law", raw_dir / "ChLaw.json", "https://law.moj.gov.tw/api/ch/law/json"),
        ("ch_order", raw_dir / "ChOrder.json", "https://law.moj.gov.tw/api/ch/order/json"),
    ]

    all_laws: list[dict[str, Any]] = []
    seen_pcodes: set[str] = set()
    sources_out: list[dict[str, Any]] = []
    manifest_by_id = {s.get("id"): s for s in sources_meta}

    by_category: dict[str, dict[str, int]] = {}
    totals = collections.Counter()

    for src_id, path, url in raw_files:
        if not path.exists():
            raise FileNotFoundError(f"Missing raw MOJ JSON: {path}. Run tools/fetch_moj.py first.")
        raw_doc = json.loads(path.read_text(encoding="utf-8-sig"))
        raw_laws = raw_doc.get("Laws", [])

        m_info = manifest_by_id.get(src_id, {})
        sources_out.append(
            {
                "id": src_id,
                "url": url,
                "file": path.name,
                "moj_update_date": raw_doc.get("UpdateDate", ""),
                "record_count": len(raw_laws),
                "zip_sha256": m_info.get("zip_sha256", ""),
                "json_sha256": m_info.get("json_sha256", ""),
            }
        )

        for raw_law in raw_laws:
            law_obj, c = parse_law_record(raw_law)
            if law_obj["pcode"] in seen_pcodes:
                raise ValueError(f"Duplicate pcode encountered: {law_obj['pcode']}")
            seen_pcodes.add(law_obj["pcode"])
            all_laws.append(law_obj)

            cat = law_obj["category"]
            cat_bucket = by_category.setdefault(
                cat,
                {
                    "total_laws": 0,
                    "active_laws": 0,
                    "repealed_laws": 0,
                    "total_articles": 0,
                    "active_articles": 0,
                    "deleted_articles": 0,
                    "total_paragraphs": 0,
                    "total_items": 0,
                    "total_subitems": 0,
                },
            )
            cat_bucket["total_laws"] += 1
            totals["total_laws"] += 1
            if law_obj["status"] == "inForce":
                cat_bucket["active_laws"] += 1
                totals["active_laws"] += 1
            else:
                cat_bucket["repealed_laws"] += 1
                totals["repealed_laws"] += 1

            cat_bucket["total_articles"] += c["articles"]
            cat_bucket["active_articles"] += c["active_articles"]
            cat_bucket["deleted_articles"] += c["deleted_articles"]
            cat_bucket["total_paragraphs"] += c["paragraphs"]
            cat_bucket["total_items"] += c["items"]
            cat_bucket["total_subitems"] += c["subitems"]

            totals["total_articles"] += c["articles"]
            totals["active_articles"] += c["active_articles"]
            totals["deleted_articles"] += c["deleted_articles"]
            totals["chapter_headers"] += c["chapter_headers"]
            totals["total_paragraphs"] += c["paragraphs"]
            totals["total_items"] += c["items"]
            totals["total_subitems"] += c["subitems"]

    # Sort deterministically by category order (憲法, 法律, 命令) then pcode
    cat_order = {"憲法": 0, "法律": 1, "命令": 2}
    all_laws.sort(key=lambda x: (cat_order.get(x["category"], 9), x["pcode"]))

    stats = {
        "total_laws": totals["total_laws"],
        "active_laws": totals["active_laws"],
        "repealed_laws": totals["repealed_laws"],
        "by_category": by_category,
        "total_articles": totals["total_articles"],
        "active_articles": totals["active_articles"],
        "deleted_articles": totals["deleted_articles"],
        "total_paragraphs": totals["total_paragraphs"],
        "total_items": totals["total_items"],
        "total_subitems": totals["total_subitems"],
        "total_chapter_headers": totals["chapter_headers"],
    }

    corpus = {
        "fetched_at": fetched_at,
        "sources": sources_out,
        "stats": stats,
        "laws": all_laws,
    }

    # Build extended corpus_stats.json with active-only totals and top-10 largest active laws
    active_only = collections.Counter()
    active_statutes_by_size = []
    for lw in all_laws:
        if lw["status"] == "inForce":
            active_only["active_laws"] += 1
            active_only["articles_in_active_laws"] += len(lw["articles"])
            act_a = sum(1 for a in lw["articles"] if a["status"] == "inForce")
            del_a = len(lw["articles"]) - act_a
            active_only["inforce_articles_in_active_laws"] += act_a
            active_only["deleted_articles_in_active_laws"] += del_a
            active_only["paragraphs_in_active_laws"] += sum(len(a["paragraphs"]) for a in lw["articles"])
            active_only["items_in_active_laws"] += sum(
                len(p["items"]) for a in lw["articles"] for p in a["paragraphs"]
            )
            if lw["category"] in ("憲法", "法律"):
                active_statutes_by_size.append(
                    {
                        "pcode": lw["pcode"],
                        "name": lw["name"],
                        "category": lw["category"],
                        "total_articles": len(lw["articles"]),
                        "active_articles": act_a,
                        "deleted_articles": del_a,
                        "modified_date": lw["modified_date"],
                    }
                )

    active_statutes_by_size.sort(key=lambda x: -x["total_articles"])

    stats_doc = {
        "fetched_at": fetched_at,
        "sources": sources_out,
        "stats": stats,
        "active_corpus_summary": dict(active_only),
        "largest_active_statutes": active_statutes_by_size[:20],
    }

    return corpus, stats_doc


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--raw-dir", type=Path, default=DEFAULT_RAW_DIR)
    parser.add_argument("--out", type=Path, default=DEFAULT_OUT)
    parser.add_argument("--stats-out", type=Path, default=DEFAULT_STATS)
    args = parser.parse_args()

    print(f"[parse] Reading raw MOJ JSON from {args.raw_dir} ...", flush=True)
    corpus, stats_doc = build_corpus(args.raw_dir)

    args.out.parent.mkdir(parents=True, exist_ok=True)
    args.stats_out.parent.mkdir(parents=True, exist_ok=True)

    # Compact JSON for corpus.json to keep size and load speed optimal
    with args.out.open("w", encoding="utf-8") as f:
        json.dump(corpus, f, ensure_ascii=False, separators=(",", ":"))
    with args.stats_out.open("w", encoding="utf-8") as f:
        json.dump(stats_doc, f, ensure_ascii=False, indent=2)
        f.write("\n")

    s = corpus["stats"]
    print(
        f"[parse] Wrote {args.out} ({args.out.stat().st_size:,} bytes) and {args.stats_out}",
        flush=True,
    )
    print(
        f"[parse] Laws: {s['total_laws']:,} total ({s['active_laws']:,} inForce, {s['repealed_laws']:,} repealed)",
        flush=True,
    )
    print(
        f"[parse] Articles: {s['total_articles']:,} total ({s['active_articles']:,} inForce, {s['deleted_articles']:,} deleted)",
        flush=True,
    )
    print(
        f"[parse] Paragraphs: {s['total_paragraphs']:,}, Items: {s['total_items']:,}, Subitems: {s['total_subitems']:,}",
        flush=True,
    )
    return 0


if __name__ == "__main__":
    sys.exit(main())
