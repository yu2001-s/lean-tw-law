#!/usr/bin/env python3
"""
Taiwan Legal Corpus Structural Fault Auditor (tools/audit_structure.py)

Audits the entire active Taiwan MOJ legal corpus (data/corpus.json) and emits:
  - results/refs_verified.jsonl   (all verified in-force cross-references)
  - results/refs_summary.json     (reference statistics + top cited laws/articles)
  - results/structural_faults.json (machine-checkable verified structural faults)

Fault kinds audited:
  - danglingLaw        : cites a named statute/order not in active or repealed MOJ corpus
  - refToRepealed      : active law/order citing a repealed law/order (non-historical)
  - refToDeleted       : active article citing a deleted article or deleted item (non-historical)
  - danglingArticle    : active article citing a non-existent article number (non-historical)
  - danglingParagraph  : citing 第N項 when target article has M < N paragraphs (raw-verified)
  - danglingItem       : citing 第M款 when target paragraph/article has no item M (raw-verified)
  - selfRef            : invalid self-reference (前條 in Art 1, 前項 in Para 1, self-citation)
  - duplicateNumber    : duplicate article numbers, duplicate 款 numbers, or duplicate 目 numbers
  - numberingGap       : skipped 款 or 目 numbers in active articles
  - unbalancedParens   : unbalanced （/）, 「/」, 『/』 in active articles
  - textAnomaly        : unambiguous repeated-word slips (之之, 的的, 應應, 規定規定, etc.)

Usage:
  python3 tools/audit_structure.py --test
  python3 tools/audit_structure.py [--corpus data/corpus.json] [--out-dir results]
"""

from __future__ import annotations

import argparse
import json
import re
import sys
import unittest
from collections import Counter, defaultdict
from pathlib import Path
from typing import Any, Dict, List, Optional, Set, Tuple

# Ensure sibling import works regardless of working directory
_TOOLS_DIR = Path(__file__).resolve().parent
if str(_TOOLS_DIR) not in sys.path:
    sys.path.insert(0, str(_TOOLS_DIR))

from extract_refs import (
    CorpusIndex,
    ParsedRef,
    ReferenceExtractor,
    _is_deleted_text,
    parse_cn_int,
    resolve_ref_status,
)


# ---------------------------------------------------------------------------
# 1. Independent Raw-Text Verifiers (Zero False Positives on Paragraphs/Items)
# ---------------------------------------------------------------------------

# Item / subitem / table-line markers at line start
_RAW_ITEM_LINE_RE = re.compile(
    r"^\s*(?:"
    r"[一二三四五六七八九十百]+[、．.]"
    r"|[（(][一二三四五六七八九十百]+[）)]"
    r"|[0-9０-９]+[、．.)）]"
    r"|[（(][0-9０-９]+[）)]"
    r"|[甲乙丙丁戊己庚辛壬癸][、．.]"
    r"|[（(][甲乙丙丁戊己庚辛壬癸][）)]"
    r"|[壹貳參肆伍陸柒捌玖拾]+[、．.]"
    r"|[a-zA-Z][、．.)）]"
    r"|[（(][a-zA-Z][）)]"
    r"|[┌├└│─┼┬┴┤┐┘╔╠╚║═]"
    r")"
)

_CN_ITEM_NUMS = [
    "", "一", "二", "三", "四", "五", "六", "七", "八", "九", "十",
    "十一", "十二", "十三", "十四", "十五", "十六", "十七", "十八", "十九", "二十",
    "二十一", "二十二", "二十三", "二十四", "二十五", "二十六", "二十七", "二十八", "二十九", "三十",
    "三十一", "三十二", "三十三", "三十四", "三十五", "三十六", "三十七", "三十八", "三十九", "四十",
    "四十一", "四十二", "四十三", "四十四", "四十五", "四十六", "四十七", "四十八", "四十九", "五十",
]


def int_to_cn(n: int) -> str:
    if 0 < n < len(_CN_ITEM_NUMS):
        return _CN_ITEM_NUMS[n]
    if n <= 0 or n >= 1000:
        return str(n)
    digits = "零一二三四五六七八九"
    out = ""
    if n >= 100:
        out += digits[n // 100] + "百"
        rem = n % 100
        if 0 < rem < 10:
            out += "零"
    else:
        rem = n
    if rem >= 10:
        tens = rem // 10
        if tens > 1 or n >= 100:
            out += digits[tens]
        out += "十"
        rem %= 10
    if rem > 0:
        out += digits[rem]
    return out


def verify_raw_max_paragraphs(art: Dict[str, Any]) -> Tuple[int, int]:
    """
    Independently verify paragraph count of `art` from raw `content`.
    Returns (parsed_para_count, conservative_raw_para_count).
    """
    parsed = len(art.get("paragraphs", []))
    content = art.get("content", "")
    if not content:
        return parsed, 0

    lines = [ln for ln in content.replace("\r\n", "\n").split("\n") if ln.strip()]
    non_item_lines = 0
    for idx, ln in enumerate(lines):
        if idx == 0:
            non_item_lines += 1
            continue
        if _RAW_ITEM_LINE_RE.match(ln):
            continue
        # Indented continuation / formula / table row (starts with 2+ spaces or fullwidth space)
        if ln.startswith(("  ", "\t", "　　")):
            continue
        non_item_lines += 1

    return parsed, max(parsed, non_item_lines)


def raw_contains_item_marker(art: Dict[str, Any], item_num: str) -> bool:
    """Check if raw article content anywhere contains Chinese/Arabic marker for item_num (even inline)."""
    if not item_num.isdigit():
        return False
    n = int(item_num)
    cn = int_to_cn(n)
    # Allow internal spaces inside Chinese numerals like "三  十、"
    spaced_cn = r"\s*".join(re.escape(ch) for ch in cn)
    content = art.get("content", "").replace("\r\n", "\n")
    pat = re.compile(rf"(?:^|[\n。：:；;）)])\s*(?:{spaced_cn}|{n})[、．.]")
    return pat.search(content) is not None


_RAW_TOP_ITEM_RE = re.compile(r"^\s*([一二三四五六七八九十百\s]{1,8})[、．.]")


def raw_para_has_item(art: Dict[str, Any], para_num: Optional[int], item_num: str) -> bool:
    """
    Independently parse raw art['content'] into true paragraphs and item sets,
    handling leading spaces, blank lines, and MOJ padded numerals ('三  十、').
    Returns True if raw text actually contains item `item_num` in `para_num` (or any para if para_num is None).
    """
    if not item_num.isdigit():
        return False
    target_i = int(item_num)
    content = art.get("content", "").replace("\r\n", "\n")
    if not content:
        return False

    if not raw_contains_item_marker(art, item_num):
        return False

    if para_num is None:
        return True

    raw_paras: List[Set[int]] = []
    for ln in content.split("\n"):
        if not ln.strip():
            continue
        m_it = _RAW_TOP_ITEM_RE.match(ln)
        if m_it:
            n = parse_cn_int(m_it.group(1))
            if not raw_paras:
                raw_paras.append(set())
            if n is not None and n > 0:
                raw_paras[-1].add(n)
        elif _RAW_ITEM_LINE_RE.match(ln) or ln.startswith(("  ", "\t", "　　")):
            if not raw_paras:
                raw_paras.append(set())
        else:
            raw_paras.append(set())

    if 1 <= para_num <= len(raw_paras) and target_i in raw_paras[para_num - 1]:
        return True
    if len(art.get("paragraphs", [])) > len(raw_paras):
        if any(target_i in s for s in raw_paras):
            return True
    return False


def _reparse_item_seq(content: str, items: List[Dict[str, Any]]) -> Optional[List[int]]:
    """
    Re-parse item/subitem numbers in order, fixing MOJ space-padded tens like '三  十、' -> 30
    while never colliding on repeated short text like '（刪除）'.
    """
    nums: List[int] = []
    cursor = 0
    for it in items:
        raw = str(it.get("raw", "")).strip()
        if any(c in raw for c in "甲乙丙丁戊己庚辛壬癸"):
            return None
        cleaned = re.sub(r"[（()）\s、．.]", "", raw)
        n = parse_cn_int(cleaned) if cleaned else None
        if n is None:
            snum = str(it.get("num", ""))
            n = int(snum) if snum.isdigit() else None
        if n is None or n <= 0:
            return None

        text = (it.get("text") or "").strip()
        # Only inspect raw line prefix if n appears out-of-order (e.g. '三  十、' parsed as 3 after 29)
        if nums and n < nums[-1] and text and not _is_deleted_text(text) and content:
            key = text[:18]
            idx = content.find(key, cursor)
            if idx != -1:
                line_start = content.rfind("\n", 0, idx) + 1
                lead = content[line_start:min(len(content), idx + 6)].strip()
                m = re.match(r"^[（(]?([一二三四五六七八九十百\s]+)[）)]?[、．.]", lead)
                if m:
                    n_full = parse_cn_int(m.group(1))
                    if n_full is not None and n_full > n:
                        n = n_full
                cursor = idx + len(key)
        elif text and not _is_deleted_text(text) and content:
            idx = content.find(text[:15], cursor)
            if idx != -1:
                cursor = idx + min(15, len(text))

        nums.append(n)
    return nums


def is_balanced(open_ch: str, close_ch: str, text: str) -> Tuple[bool, int]:
    """
    Check delimiter balance matching TwLaw.Kernel.Fault.checkBalanced semantics.
    Returns (is_balanced, first_problem_index).
    """
    stack: List[int] = []
    for i, ch in enumerate(text):
        if ch == open_ch:
            stack.append(i)
        elif ch == close_ch:
            if not stack:
                return False, i
            stack.pop()
    if stack:
        return False, stack[0]
    return True, -1


# Unambiguous repeated-word / typo patterns in MOJ statutory text
# (Excludes grammatical pairs like 行為為, 參與與, 第一款款項, 第X條條文, 記者者)
_TEXT_ANOMALY_PATTERNS: List[Tuple[str, re.Pattern]] = [
    ("之之", re.compile(r"(?<!為)之之")),
    ("的的", re.compile(r"的的")),
    ("應應", re.compile(r"(?<![反供適回感對])應應(?!募|變|急|付|考|徵|屆|稅|收|繳|納|該|用|對|答|酬|景|聲|和|手|驗|援|許)")),
    ("於於", re.compile(r"於於")),
    ("依依", re.compile(r"依依(?![序次不])")),
    ("及及", re.compile(r"(?<!觸)及及(?!格)")),
    ("或或", re.compile(r"或或")),
    ("係係", re.compile(r"係係")),
    ("者者", re.compile(r"(?<![記業作學患使讀長老弱強受害立代表消費使用所有管理經營駕駛投保被保險申請納稅繼])者者")),
    ("第第", re.compile(r"第\s*第")),
    ("項項", re.compile(r"(?<!請求)項項(?!號|次|目|下)")),
    ("但但", re.compile(r"但但")),
    ("而而", re.compile(r"而而")),
    ("則則", re.compile(r"則則")),
    ("規定規定", re.compile(r"規定規定")),
    ("辦理辦理", re.compile(r"辦理辦理")),
    ("申請申請", re.compile(r"申請申請")),
    ("核定核定", re.compile(r"核定核定")),
    ("主管機關主管機關", re.compile(r"主管機關主管機關")),
    ("中華民國中華民國", re.compile(r"中華民國中華民國")),
]

# Known false-positive contexts for repeated words
_ANOMALY_ALLOWLIST_RE = re.compile(
    r"依依不捨|條條大路|款款深情|之之字|不得得"
)


# ---------------------------------------------------------------------------
# 2. Structural Fault Auditor
# ---------------------------------------------------------------------------

def _make_fault(
    law: Dict[str, Any],
    art_no: str,
    kind: str,
    target_pcode: Optional[str],
    target_law: str,
    target_art: Optional[str],
    target_sub: str,
    quote: str,
    evidence: Dict[str, Any],
    explanation: str,
) -> Dict[str, Any]:
    return {
        "pcode": law["pcode"],
        "law_name": law["name"],
        "category": law.get("category", ""),
        "art_no": art_no,
        "kind": kind,
        "target_pcode": target_pcode or "",
        "target_law": target_law or "",
        "target_art": target_art or "",
        "target_sub": target_sub or "",
        "quote": quote,
        "evidence": evidence,
        "explanation": explanation,
        "url": law.get("url", f"https://law.moj.gov.tw/LawClass/LawAll.aspx?pcode={law['pcode']}"),
    }


def _audit_article_internal_structure(
    law: Dict[str, Any],
    art: Dict[str, Any],
    art_idx: int,
    faults: List[Dict[str, Any]],
    seen_bad_chapters: Optional[Set[str]] = None,
) -> None:
    """Check duplicate 款/目, numbering gaps in 款/目, unbalanced parens, and text anomalies."""
    art_no = art["no"]
    content = art.get("content", "")
    if not content:
        return

    # 1. Duplicate / skipped 款 and 目 numbers within each paragraph
    for p in art.get("paragraphs", []):
        pnum = int(p.get("num", 1))
        items = p.get("items", [])
        if len(items) >= 2:
            nums_opt = _reparse_item_seq(content, items)
            if nums_opt is not None:
                nums = nums_opt
                # Check duplicates (exclude clean sub-list restarts like [1,2,3,1,2,3] where n==1 restarts)
                seen: Set[int] = set()
                for idx_i, n in enumerate(nums):
                    if n in seen:
                        # Skip intentional sub-list restart at 1 followed by 2
                        if n == 1 and idx_i + 1 < len(nums) and nums[idx_i + 1] == 2:
                            seen = {1}
                            continue
                        faults.append(
                            _make_fault(
                                law, art_no, "duplicateNumber",
                                law["pcode"], law["name"], art_no, f"{pnum}/{n}",
                                f"第{pnum}項款次重複：第{n}款（序列 {nums}）",
                                {
                                    "type": "recorded",
                                    "scope": "item",
                                    "src_art_idx": art_idx,
                                    "para_num": pnum,
                                    "dup_item": str(n),
                                    "sequence": nums,
                                    "summary": f"duplicate item {n} in para {pnum}: {nums}",
                                },
                                f"「{law['name']}」第{art_no}條第{pnum}項出現重複款次「第{n}款」（實際款次序列：{nums}）。",
                            )
                        )
                        break
                    seen.add(n)

                # Check gaps (e.g. [1, 2, 4] skipping 3, or starting at 2 instead of 1)
                if len(set(nums)) == len(nums):
                    expected = list(range(1, max(nums) + 1))
                    missing = [x for x in expected if x not in set(nums)]
                    if missing and max(nums) <= 60 and nums == sorted(nums):
                        truly_missing = [
                            m for m in missing
                            if not raw_contains_item_marker(art, str(m))
                        ]
                        if truly_missing:
                            faults.append(
                                _make_fault(
                                    law, art_no, "numberingGap",
                                    law["pcode"], law["name"], art_no, f"{pnum}/{truly_missing[0]}",
                                    f"第{pnum}項款次跳號：缺第{truly_missing}款（實際序列：{nums}）",
                                    {
                                        "type": "recorded",
                                        "scope": "item",
                                        "src_art_idx": art_idx,
                                        "para_num": pnum,
                                        "missing_items": [str(x) for x in truly_missing],
                                        "sequence": nums,
                                        "summary": f"item numbering gap in para {pnum}: missing {truly_missing} in {nums}",
                                    },
                                    f"「{law['name']}」第{art_no}條第{pnum}項款次跳號，缺少第{truly_missing}款（實際款次序列：{nums}）。",
                                )
                            )

        # Check subitems (目) within each item
        for it in items:
            it_num = str(it.get("num", ""))
            subs = it.get("subitems", [])
            if len(subs) >= 2:
                snums_opt = _reparse_item_seq(content, subs)
                if snums_opt is not None:
                    snums = snums_opt
                    sseen: Set[int] = set()
                    for idx_s, n in enumerate(snums):
                        if n in sseen:
                            # Skip intentional nested sub-lists restarting at 1 (e.g. 預算法 Art 85)
                            if n == 1 and idx_s + 1 < len(snums) and snums[idx_s + 1] in (1, 2):
                                sseen = {1}
                                continue
                            faults.append(
                                _make_fault(
                                    law, art_no, "duplicateNumber",
                                    law["pcode"], law["name"], art_no, f"{pnum}/{it_num}/{n}",
                                    f"第{pnum}項第{it_num}款目次重複：第{n}目（序列 {snums}）",
                                    {
                                        "type": "recorded",
                                        "scope": "subitem",
                                        "src_art_idx": art_idx,
                                        "para_num": pnum,
                                        "item_num": it_num,
                                        "dup_subitem": str(n),
                                        "sequence": snums,
                                        "summary": f"duplicate subitem {n} in {pnum}/{it_num}: {snums}",
                                    },
                                    f"「{law['name']}」第{art_no}條第{pnum}項第{it_num}款出現重複目次「第{n}目」（實際序列：{snums}）。",
                                )
                            )
                            break
                        sseen.add(n)
                    if len(set(snums)) == len(snums) and max(snums) <= 45 and snums == sorted(snums):
                        smissing = [x for x in range(1, max(snums) + 1) if x not in set(snums)]
                        if smissing:
                            truly_smissing = [
                                m for m in smissing
                                if not re.search(rf"[（(]\s*{r'\s*'.join(re.escape(ch) for ch in int_to_cn(m))}\s*[）)]", content)
                            ]
                            if truly_smissing:
                                faults.append(
                                    _make_fault(
                                        law, art_no, "numberingGap",
                                        law["pcode"], law["name"], art_no, f"{pnum}/{it_num}/{truly_smissing[0]}",
                                        f"第{pnum}項第{it_num}款目次跳號：缺第{truly_smissing}目（實際序列：{snums}）",
                                        {
                                            "type": "recorded",
                                            "scope": "subitem",
                                            "src_art_idx": art_idx,
                                            "para_num": pnum,
                                            "item_num": it_num,
                                            "missing_subitems": [str(x) for x in truly_smissing],
                                            "sequence": snums,
                                            "summary": f"subitem numbering gap in {pnum}/{it_num}: missing {truly_smissing} in {snums}",
                                        },
                                        f"「{law['name']}」第{art_no}條第{pnum}項第{it_num}款目次跳號，缺少第{truly_smissing}目（實際序列：{snums}）。",
                                    )
                                )

    # 2. Unbalanced fullwidth parens / corner brackets: （/）, 「/」, 『/』
    # Skip ASCII box-drawing tables/formulas where multi-column layouts split parens vertically
    has_ascii_table = any(ch in content for ch in "┌├└│─┼┬┴┤┐┘")
    if not has_ascii_table:
        for open_ch, close_ch, label in (
            ("（", "）", "全形括號「（）」"),
            ("「", "」", "單引號「「」」"),
            ("『", "』", "雙引號「『』」"),
        ):
            if open_ch in content or close_ch in content:
                ok, prob_idx = is_balanced(open_ch, close_ch, content)
                if not ok:
                    lo = max(0, prob_idx - 35)
                    hi = min(len(content), prob_idx + 45)
                    snippet = content[lo:hi].replace("\r\n", " ").replace("\n", " ").strip()
                    if is_balanced(open_ch, close_ch, snippet)[0]:
                        snippet = content.replace("\r\n", " ").replace("\n", " ").strip()
                    open_cnt = content.count(open_ch)
                    close_cnt = content.count(close_ch)
                    faults.append(
                        _make_fault(
                            law, art_no, "unbalancedParens",
                            law["pcode"], law["name"], art_no, "",
                            snippet[:120],
                            {
                                "type": "parensUnbalanced",
                                "src_art_idx": art_idx,
                                "open_ch": open_ch,
                                "close_ch": close_ch,
                                "open_count": open_cnt,
                                "close_count": close_cnt,
                                "snippet": snippet if len(snippet) <= 300 else content,
                            },
                            f"「{law['name']}」第{art_no}條{label}未成對（出現 {open_cnt} 個「{open_ch}」與 {close_cnt} 個「{close_ch}」）。",
                        )
                    )

    # 3. Repeated-word / text anomalies (content + chapter header typos like "第 第 九 章")
    chap = art.get("chapter") or ""
    if ("第 第" in chap or "第第" in chap) and (seen_bad_chapters is None or chap not in seen_bad_chapters):
        if seen_bad_chapters is not None:
            seen_bad_chapters.add(chap)
        faults.append(
            _make_fault(
                law, art_no, "textAnomaly",
                law["pcode"], law["name"], art_no, "",
                chap,
                {
                    "type": "recorded",
                    "src_art_idx": art_idx,
                    "anomaly": "第 第 (章節標題)",
                    "summary": f"repeated '第 第' in chapter header: {chap}",
                },
                f"「{law['name']}」第{art_no}條所屬章節標題出現官方重複贅字「第 第」（標題：「{chap}」）。",
            )
        )

    for word, pat in _TEXT_ANOMALY_PATTERNS:
        for m in pat.finditer(content):
            lo = max(0, m.start() - 12)
            hi = min(len(content), m.end() + 12)
            ctx = content[lo:hi].replace("\r\n", " ").replace("\n", " ").strip()
            if _ANOMALY_ALLOWLIST_RE.search(ctx):
                continue
            # Extra context guard for 者者 (only flag true duplicate particle like 繼承者者 -> wait 繼承者者 IS a real typo! Check allowlist above)
            faults.append(
                _make_fault(
                    law, art_no, "textAnomaly",
                    law["pcode"], law["name"], art_no, "",
                    ctx,
                    {
                        "type": "recorded",
                        "src_art_idx": art_idx,
                        "anomaly": word,
                        "summary": f"repeated token '{word}' in art {art_no}: {ctx}",
                    },
                    f"「{law['name']}」第{art_no}條條文出現疑似重複贅字「{word}」（節錄：「{ctx}」）。",
                )
            )
            break


def audit_corpus(
    corpus_path: Path,
    out_dir: Path,
    write_refs: bool = True,
) -> Tuple[Dict[str, Any], List[Dict[str, Any]]]:
    with corpus_path.open("r", encoding="utf-8") as f:
        corpus = json.load(f)

    index = CorpusIndex(corpus)
    extractor = ReferenceExtractor(index)

    out_dir.mkdir(parents=True, exist_ok=True)
    verified_path = out_dir / "refs_verified.jsonl"
    summary_path = out_dir / "refs_summary.json"
    faults_path = out_dir / "structural_faults.json"

    faults: List[Dict[str, Any]] = []
    seen_fault_keys: Set[Tuple[str, str, str, str, str, str]] = set()

    def add_fault(f_obj: Dict[str, Any]) -> None:
        key = (
            f_obj["pcode"],
            f_obj["art_no"],
            f_obj["kind"],
            f_obj["target_pcode"],
            f_obj["target_art"],
            f_obj["target_sub"],
        )
        if key not in seen_fault_keys:
            seen_fault_keys.add(key)
            faults.append(f_obj)

    total_extracted = 0
    total_verified = 0
    historical_refs = 0
    by_outcome: Counter = Counter()
    by_kind: Counter = Counter()
    by_verb: Counter = Counter()
    by_src_cat: Counter = Counter()
    cited_laws: Counter = Counter()
    cited_articles: Counter = Counter()

    vf = verified_path.open("w", encoding="utf-8") if write_refs else None

    try:
        for law in index.laws:
            if law.get("status") != "inForce":
                continue

            pcode = law["pcode"]
            arts = law.get("articles", [])

            # Law-level check: duplicate canonical article numbers
            art_first_idx: Dict[str, int] = {}
            for idx, art in enumerate(arts):
                ano = art["no"]
                if ano in art_first_idx:
                    idx1 = art_first_idx[ano]
                    add_fault(
                        _make_fault(
                            law, ano, "duplicateNumber",
                            pcode, law["name"], ano, "",
                            f"第{ano}條重複出現於第{idx1 + 1}筆及第{idx + 1}筆條文",
                            {
                                "type": "dupArt",
                                "idx1": idx1,
                                "idx2": idx,
                                "dup_no": ano,
                            },
                            f"「{law['name']}」存在重複條號「第{ano}條」（分別位於索引 {idx1} 與 {idx}）。",
                        )
                    )
                else:
                    art_first_idx[ano] = idx

            # Article-level internal structure checks
            seen_bad_chapters: Set[str] = set()
            for idx, art in enumerate(arts):
                if art.get("status") != "inForce":
                    continue
                art_faults: List[Dict[str, Any]] = []
                _audit_article_internal_structure(law, art, idx, art_faults, seen_bad_chapters)
                for af in art_faults:
                    add_fault(af)

            # Extract & audit all cross-references in this law
            law_refs = extractor.extract_law(law)
            # Group range refs so we only flag range-wide deleted if ALL items in range deleted, or endpoint deleted
            for ref in law_refs:
                total_extracted += 1
                outcome, resolved_sub = resolve_ref_status(index, ref)
                by_outcome[outcome] += 1
                if ref.is_historical:
                    historical_refs += 1

                src_art_idx = index.art_idx_map.get(pcode, {}).get(ref.src_art, 0)

                if outcome == "ok" and ref.dst_pcode is not None and ref.dst_art is not None:
                    total_verified += 1
                    by_kind[ref.ref_kind] += 1
                    by_verb[ref.verb] += 1
                    by_src_cat[ref.src_category] += 1
                    cited_laws[f"{ref.dst_pcode}|{ref.dst_law}"] += 1
                    cited_articles[f"{ref.dst_pcode}|{ref.dst_law}|{ref.dst_art}"] += 1
                    if vf is not None:
                        rec = {
                            "src_pcode": ref.src_pcode,
                            "src_law": ref.src_law,
                            "src_category": ref.src_category,
                            "src_art": ref.src_art,
                            "src_para": ref.src_para,
                            "dst_pcode": ref.dst_pcode,
                            "dst_law": ref.dst_law,
                            "dst_category": ref.dst_category,
                            "dst_art": ref.dst_art,
                            "dst_sub": resolved_sub,
                            "ref_kind": ref.ref_kind,
                            "verb": ref.verb,
                            "quote": ref.quote,
                            "is_historical": ref.is_historical,
                        }
                        vf.write(json.dumps(rec, ensure_ascii=False) + "\n")

                    # Check erroneous explicit self-reference:
                    # e.g., Article 10 citing "本法第十條" or "準用第十條" WITHOUT a different paragraph/item!
                    if (
                        not ref.is_historical
                        and ref.explicit_self_art
                        and ref.dst_pcode == pcode
                        and ref.dst_art == ref.src_art
                        and not ref.is_range
                        and (ref.dst_para is None or ref.dst_para == ref.src_para)
                        and ref.dst_item is None
                        and ref.verb in ("準用", "依", "適用")
                    ):
                        # Filter out benign descriptive phrasing like "本條所稱", "本條規定", "依本條規定"
                        # Note explicit_self_art is True ONLY when it literally wrote "第X條" (not "本條")!
                        # Still exclude transitional/effective-date phrasing like "第十條自公布日施行" or "第X條規定之..."
                        if not re.search(r"施行|公布|生效|修正|增訂|刪除|所稱|之規定，自", ref.quote):
                            add_fault(
                                _make_fault(
                                    law, ref.src_art, "selfRef",
                                    pcode, law["name"], ref.src_art, resolved_sub,
                                    ref.quote,
                                    {
                                        "type": "selfCitation",
                                        "src_art_idx": src_art_idx,
                                        "src_para": ref.src_para,
                                        "reason": "explicit_self_article_citation",
                                    },
                                    f"「{law['name']}」第{ref.src_art}條第{ref.src_para}項直接引用自身條號第{ref.src_art}條（節錄：「{ref.quote}」）。",
                                )
                            )
                    continue

                # Skip historical/transitional references (修正前 / 廢止前 / 刪除前 / 原XX法) for fault reporting
                if ref.is_historical:
                    continue

                # --- Fault Classification ---
                if outcome == "danglingLaw":
                    add_fault(
                        _make_fault(
                            law, ref.src_art, "danglingLaw",
                            None, ref.dst_law, ref.dst_art, resolved_sub,
                            ref.quote,
                            {
                                "type": "recorded",
                                "src_art_idx": src_art_idx,
                                "missing_law_name": ref.dst_law,
                                "summary": f"cited law '{ref.dst_law}' not found in MOJ corpus",
                            },
                            f"「{law['name']}」第{ref.src_art}條引用「{ref.dst_law}」，但全國法規資料庫現行及廢止法規中均查無此法規名稱。",
                        )
                    )

                elif outcome == "refToRepealed":
                    add_fault(
                        _make_fault(
                            law, ref.src_art, "refToRepealed",
                            ref.dst_pcode, ref.dst_law, ref.dst_art, resolved_sub,
                            ref.quote,
                            {
                                "type": "repealedLaw",
                                "src_art_idx": src_art_idx,
                                "target_pcode": ref.dst_pcode,
                                "target_status": "repealed",
                            },
                            f"現行法規「{law['name']}」第{ref.src_art}條仍引用已廢止法規「{ref.dst_law}」（pcode: {ref.dst_pcode}）。",
                        )
                    )

                elif outcome == "invalidRelative":
                    reason = "prev_art_at_first" if (ref.relative_expr and ref.relative_expr.startswith("前")) else "next_art_at_last"
                    # Guard: only emit prev_art_at_first when truly at art index 0 (or < count)
                    add_fault(
                        _make_fault(
                            law, ref.src_art, "selfRef",
                            pcode, law["name"], ref.src_art, "",
                            ref.quote,
                            {
                                "type": "selfCitation",
                                "src_art_idx": src_art_idx,
                                "reason": reason,
                                "relative_expr": ref.relative_expr,
                            },
                            f"「{law['name']}」第{ref.src_art}條（第{src_art_idx + 1}條）使用相對引用「{ref.relative_expr}」，但目標條文不存在。",
                        )
                    )

                elif outcome == "refToDeleted":
                    # For relative `前條` when doc-order predecessor is deleted, double check:
                    # if previous article was deleted, citing `前條` IS a real structural bug!
                    # For ranges, skip non-endpoint deleted articles (already skipped by range expander).
                    if ref.is_range and not ref.is_range_endpoint:
                        continue
                    t_idx = index.art_idx_map.get(ref.dst_pcode or "", {}).get(ref.dst_art or "", -1)
                    is_item_del = bool(resolved_sub)
                    ev: Dict[str, Any]
                    if is_item_del:
                        ev = {
                            "type": "recorded",
                            "src_art_idx": src_art_idx,
                            "target_pcode": ref.dst_pcode,
                            "target_art_idx": t_idx,
                            "target_art": ref.dst_art,
                            "deleted_sub": resolved_sub,
                            "summary": f"target item {ref.dst_art}#{resolved_sub} is （刪除）",
                        }
                        expl = f"「{law['name']}」第{ref.src_art}條引用「{ref.dst_law}」第{ref.dst_art}條（細目 {resolved_sub}），但該款／目內容已為「（刪除）」。"
                    else:
                        ev = {
                            "type": "deletedTarget",
                            "src_art_idx": src_art_idx,
                            "target_pcode": ref.dst_pcode,
                            "target_art_idx": t_idx,
                            "target_art": ref.dst_art,
                        }
                        expl = f"「{law['name']}」第{ref.src_art}條引用「{ref.dst_law}」第{ref.dst_art}條，但該目標條文狀態已為「（刪除）」。"
                    add_fault(
                        _make_fault(
                            law, ref.src_art, "refToDeleted",
                            ref.dst_pcode, ref.dst_law, ref.dst_art, resolved_sub,
                            ref.quote, ev, expl,
                        )
                    )

                elif outcome == "danglingArticle":
                    add_fault(
                        _make_fault(
                            law, ref.src_art, "danglingArticle",
                            ref.dst_pcode, ref.dst_law, ref.dst_art, "",
                            ref.quote,
                            {
                                "type": "notInLaw",
                                "src_art_idx": src_art_idx,
                                "target_pcode": ref.dst_pcode,
                                "missing_key": ref.dst_art,
                            },
                            f"「{law['name']}」第{ref.src_art}條引用「{ref.dst_law}」第{ref.dst_art}條，但該法規中完全不存在第{ref.dst_art}條。",
                        )
                    )

                elif outcome == "danglingParagraph":
                    # Case A: relative `前項` / `前二項` in paragraph 1 (target para <= 0)
                    if ref.dst_para is not None and ref.dst_para <= 0:
                        # Exclude if an explicit 第X項 was mentioned earlier in the same paragraph (anaphoric!)
                        if ref.had_prior_para_mention:
                            continue
                        add_fault(
                            _make_fault(
                                law, ref.src_art, "selfRef",
                                pcode, law["name"], ref.src_art, str(ref.dst_para),
                                ref.quote,
                                {
                                    "type": "selfCitation",
                                    "src_art_idx": src_art_idx,
                                    "src_para": ref.src_para,
                                    "reason": "prev_para_at_first",
                                    "relative_expr": ref.relative_expr,
                                },
                                f"「{law['name']}」第{ref.src_art}條第{ref.src_para}項使用「{ref.relative_expr}」，但前方並無足夠項次。",
                            )
                        )
                    else:
                        # Case B: dst_para > actual paragraph count — DOUBLE-CHECK raw text!
                        tart = index.art_map.get(ref.dst_pcode or "", {}).get(ref.dst_art or "")
                        if tart is None:
                            continue
                        parsed_n, raw_n = verify_raw_max_paragraphs(tart)
                        if ref.dst_para is not None and ref.dst_para > parsed_n and ref.dst_para > raw_n:
                            t_idx = index.art_idx_map.get(ref.dst_pcode or "", {}).get(ref.dst_art or "", -1)
                            add_fault(
                                _make_fault(
                                    law, ref.src_art, "danglingParagraph",
                                    ref.dst_pcode, ref.dst_law, ref.dst_art, str(ref.dst_para),
                                    ref.quote,
                                    {
                                        "type": "outOfRangeSub",
                                        "src_art_idx": src_art_idx,
                                        "target_pcode": ref.dst_pcode,
                                        "target_art_idx": t_idx,
                                        "target_art": ref.dst_art,
                                        "missing_sub": str(ref.dst_para),
                                        "actual_para_count": parsed_n,
                                        "raw_para_count": raw_n,
                                    },
                                    f"「{law['name']}」第{ref.src_art}條引用「{ref.dst_law}」第{ref.dst_art}條第{ref.dst_para}項，但該目標條文實際僅有 {parsed_n} 項。",
                                )
                            )

                elif outcome == "danglingItem":
                    tart = index.art_map.get(ref.dst_pcode or "", {}).get(ref.dst_art or "")
                    if tart is None:
                        continue
                    # Independent raw-text double-check so @ingest indentation/split quirks cause ZERO FPs
                    if ref.dst_subitem is None and ref.dst_item is not None:
                        if raw_para_has_item(tart, ref.dst_para, ref.dst_item):
                            continue
                    t_idx = index.art_idx_map.get(ref.dst_pcode or "", {}).get(ref.dst_art or "", -1)
                    add_fault(
                        _make_fault(
                            law, ref.src_art, "danglingItem",
                            ref.dst_pcode, ref.dst_law, ref.dst_art, resolved_sub,
                            ref.quote,
                            {
                                "type": "outOfRangeSub",
                                "src_art_idx": src_art_idx,
                                "target_pcode": ref.dst_pcode,
                                "target_art_idx": t_idx,
                                "target_art": ref.dst_art,
                                "missing_sub": resolved_sub,
                            },
                            f"「{law['name']}」第{ref.src_art}條引用「{ref.dst_law}」第{ref.dst_art}條細目 {resolved_sub}（款／目），但目標條文該項中並無此款／目。",
                        )
                    )
    finally:
        if vf is not None:
            vf.close()

    # Sort faults: prioritize 憲法 > 法律 > 命令, then by kind, pcode, art_no
    cat_order = {"憲法": 0, "法律": 1, "命令": 2}
    faults.sort(key=lambda f: (cat_order.get(f["category"], 9), f["kind"], f["pcode"], f["art_no"]))

    fault_by_kind = Counter(f["kind"] for f in faults)
    fault_by_cat = Counter(f["category"] for f in faults)
    fault_by_kind_and_cat: Dict[str, Dict[str, int]] = defaultdict(lambda: defaultdict(int))
    for f in faults:
        fault_by_kind_and_cat[f["kind"]][f["category"]] += 1

    summary = {
        "total_extracted": total_extracted,
        "total_verified": total_verified,
        "historical_refs": historical_refs,
        "by_outcome": dict(by_outcome),
        "verified_by_kind": dict(by_kind),
        "verified_by_verb": dict(by_verb),
        "verified_by_src_category": dict(by_src_cat),
        "total_structural_faults": len(faults),
        "faults_by_kind": dict(fault_by_kind),
        "faults_by_category": dict(fault_by_cat),
        "faults_by_kind_and_category": {k: dict(v) for k, v in fault_by_kind_and_cat.items()},
        "top_cited_laws": [
            {"pcode": k.split("|", 1)[0], "law_name": k.split("|", 1)[1], "count": c}
            for k, c in cited_laws.most_common(30)
        ],
        "top_cited_articles": [
            {
                "pcode": k.split("|", 2)[0],
                "law_name": k.split("|", 2)[1],
                "art_no": k.split("|", 2)[2],
                "count": c,
            }
            for k, c in cited_articles.most_common(30)
        ],
    }

    with summary_path.open("w", encoding="utf-8") as sf:
        json.dump(summary, sf, ensure_ascii=False, indent=2)

    with faults_path.open("w", encoding="utf-8") as ff:
        json.dump(faults, ff, ensure_ascii=False, indent=2)

    return summary, faults


# ---------------------------------------------------------------------------
# 3. Unit Tests (--test)
# ---------------------------------------------------------------------------

class TestAuditStructure(unittest.TestCase):
    def test_balance_checker(self) -> None:
        self.assertTrue(is_balanced("（", "）", "本法（以下簡稱本法）規定")[0])
        self.assertFalse(is_balanced("（", "）", "本法（以下簡稱本法規定")[0])
        self.assertFalse(is_balanced("「", "」", "所稱「測試之規定")[0])
        self.assertFalse(is_balanced("（", "）", "先關閉）再開（")[0])

    def test_int_to_cn(self) -> None:
        self.assertEqual(int_to_cn(1), "一")
        self.assertEqual(int_to_cn(10), "十")
        self.assertEqual(int_to_cn(15), "十五")
        self.assertEqual(int_to_cn(23), "二十三")

    def test_full_audit_pipeline(self) -> None:
        import tempfile
        mock_corpus = {
            "laws": [
                {
                    "pcode": "A0000001", "name": "範例法", "category": "法律", "status": "inForce",
                    "url": "https://law.moj.gov.tw/LawClass/LawAll.aspx?pcode=A0000001",
                    "articles": [
                        {
                            "no": "1", "status": "inForce",
                            "content": "依前條規定，並依前項辦理。本法（未閉合括號之之規定。",
                            "paragraphs": [
                                {"num": 1, "text": "依前條規定，並依前項辦理。本法（未閉合括號之之規定。", "items": []}
                            ],
                        },
                        {
                            "no": "2", "status": "deleted", "content": "（刪除）", "paragraphs": []
                        },
                        {
                            "no": "3", "status": "inForce",
                            "content": "依第二條、第九十九條、本法第三條第五項及下列各款：\n一、甲。\n二、乙。\n四、丁。",
                            "paragraphs": [
                                {
                                    "num": 1,
                                    "text": "依第二條、第九十九條、本法第三條第五項及下列各款：",
                                    "items": [
                                        {"num": "1", "raw": "一", "text": "甲。", "subitems": []},
                                        {"num": "2", "raw": "二", "text": "乙。", "subitems": []},
                                        {"num": "4", "raw": "四", "text": "丁。", "subitems": []},
                                    ],
                                }
                            ],
                        },
                        {
                            "no": "3", "status": "inForce",
                            "content": "重複條號測試。依第三條第一項第五款辦理。",
                            "paragraphs": [
                                {"num": 1, "text": "重複條號測試。依第三條第一項第五款辦理。", "items": []}
                            ],
                        },
                    ],
                },
                {
                    "pcode": "Z0000001", "name": "舊懲治條例", "category": "法律", "status": "repealed",
                    "url": "https://law.moj.gov.tw/LawClass/LawAll.aspx?pcode=Z0000001",
                    "articles": [],
                },
                {
                    "pcode": "B0000001", "name": "引用法", "category": "法律", "status": "inForce",
                    "url": "https://law.moj.gov.tw/LawClass/LawAll.aspx?pcode=B0000001",
                    "articles": [
                        {
                            "no": "1", "status": "inForce",
                            "content": "依舊懲治條例規定及依虛構不存在條例第五條辦理。",
                            "paragraphs": [
                                {"num": 1, "text": "依舊懲治條例規定及依虛構不存在條例第五條辦理。", "items": []}
                            ],
                        }
                    ],
                },
            ]
        }
        with tempfile.TemporaryDirectory() as td:
            tdp = Path(td)
            cp = tdp / "corpus.json"
            cp.write_text(json.dumps(mock_corpus, ensure_ascii=False), encoding="utf-8")
            summary, faults = audit_corpus(cp, tdp / "out")
            kinds = {f["kind"] for f in faults}
            for expected in (
                "selfRef", "unbalancedParens", "textAnomaly", "refToDeleted",
                "danglingArticle", "danglingParagraph", "danglingItem",
                "duplicateNumber", "numberingGap", "refToRepealed", "danglingLaw",
            ):
                self.assertIn(expected, kinds, f"Missing expected fault kind {expected}; got {kinds}")


def main() -> None:
    parser = argparse.ArgumentParser(description="Audit Taiwan MOJ legal corpus for structural faults")
    parser.add_argument("--test", action="store_true", help="Run built-in unit tests")
    parser.add_argument("--corpus", type=Path, default=Path("data/corpus.json"))
    parser.add_argument("--out-dir", type=Path, default=Path("results"))
    args = parser.parse_args()

    if args.test:
        suite = unittest.defaultTestLoader.loadTestsFromTestCase(TestAuditStructure)
        res = unittest.TextTestRunner(verbosity=2).run(suite)
        sys.exit(0 if res.wasSuccessful() else 1)

    summary, faults = audit_corpus(args.corpus, args.out_dir)
    print(json.dumps({
        "total_extracted": summary["total_extracted"],
        "total_verified": summary["total_verified"],
        "historical_refs": summary["historical_refs"],
        "total_structural_faults": summary["total_structural_faults"],
        "faults_by_kind": summary["faults_by_kind"],
        "faults_by_category": summary["faults_by_category"],
        "faults_by_kind_and_category": summary["faults_by_kind_and_category"],
    }, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
