#!/usr/bin/env python3
"""
tools/audit_logic.py — Corpus-wide Formal Logic & Semantic Anomaly Auditor for lean-tw-law.

Audits the entire active Taiwan legal corpus (data/corpus.json) for:
  1. Circular `準用` (mutatis mutandis) reference graphs:
     - Article-level strongly connected components (SCCs) & explicit elementary cycles
     - Law-level `準用` mutual-reference cycles (statute-to-statute & orders)
     - Deepest `準用` chains across active Taiwan laws & orders
  2. Penalty / Fine / Imprisonment Numeric Anomalies:
     - Inverted ranges (min >= max) for fines (罰鍰/罰金/怠金) and terms (有期徒刑/拘役)
     - Active silver-dollar (銀元/國幣) penalties & mixed-currency statutes (銀元 + 新臺幣)
     - Imprisonment/detention bounds violating Criminal Code Art. 33 baseline norms
  3. Intra-Article Numeric Threshold Gaps & Overlaps:
     - Exact boundary gaps: `< N` (未滿/未達/不滿) paired with `> N` (逾/超過) omitting `== N`
     - Exact boundary overlaps: `<= N` (以下/以內) paired with `>= N` (以上) in separate tiers
  4. Deep Audit of 8 Core Taiwan Statutes:
     中華民國憲法 (+增修條文), 民法, 中華民國刑法, 勞動基準法,
     道路交通管理處罰條例, 所得稅法, 公司法, 行政程序法.

Every finding includes verbatim Chinese quotes from data/corpus.json and MOJ URLs.
"""

from __future__ import annotations

import argparse
import json
import os
import re
import sys
from collections import defaultdict, deque
from pathlib import Path
from typing import Any

# ---------------------------------------------------------------------------
# Chinese numeral & canonical article-number utilities
# ---------------------------------------------------------------------------

ZH_DIGITS: dict[str, int] = {
    "零": 0, "〇": 0, "○": 0,
    "一": 1, "壹": 1,
    "二": 2, "貳": 2, "兩": 2, "两": 2,
    "三": 3, "參": 3, "叁": 3,
    "四": 4, "肆": 4,
    "五": 5, "伍": 5,
    "六": 6, "陸": 6,
    "七": 7, "柒": 7,
    "八": 8, "捌": 8,
    "九": 9, "玖": 9,
}

ZH_SMALL_UNITS: dict[str, int] = {
    "十": 10, "拾": 10,
    "百": 100, "佰": 100,
    "千": 1000, "仟": 1000,
}

ZH_BIG_UNITS: dict[str, int] = {
    "萬": 10_000, "万": 10_000,
    "億": 100_000_000, "亿": 100_000_000,
}

FULLWIDTH_TRANS = str.maketrans("０１２３４５６７８９．，", "0123456789.,")


def parse_zh_number(raw: str) -> float | None:
    """Parse Chinese, Arabic, or mixed numerals (e.g. '一百八十四', '三十萬', '3.5萬', '廿')."""
    if not raw:
        return None
    s = raw.strip().translate(FULLWIDTH_TRANS).replace(",", "").replace(" ", "")
    if not s:
        return None

    # Handle 廿 / 卅 shorthands
    s = re.sub(r"廿([一二三四五六七八九])", r"二十\1", s)
    s = s.replace("廿", "二十")
    s = re.sub(r"卅([一二三四五六七八九])", r"三十\1", s)
    s = s.replace("卅", "三十")

    # Pure Arabic number (optionally followed by 萬/億/千/百)
    m_arab = re.fullmatch(r"(\d+(?:\.\d+)?)([百千萬億万亿])?", s)
    if m_arab:
        val = float(m_arab.group(1))
        unit = m_arab.group(2)
        if unit:
            mult = ZH_SMALL_UNITS.get(unit) or ZH_BIG_UNITS.get(unit) or 1
            val *= mult
        return int(val) if val.is_integer() else val

    # Handle decimal '點' (e.g. '一點五')
    if "點" in s:
        parts = s.split("點", 1)
        int_part = parse_zh_number(parts[0]) if parts[0] else 0
        if int_part is None:
            return None
        frac_str = ""
        for ch in parts[1]:
            if ch in ZH_DIGITS:
                frac_str += str(ZH_DIGITS[ch])
            elif ch.isdigit():
                frac_str += ch
            else:
                return None
        if not frac_str:
            return None
        return float(f"{int(int_part)}.{frac_str}")

    # Handle positional Chinese numerals using ○/〇/零 without place-value units (e.g. 二○○ -> 200, 一五○ -> 150)
    if (
        len(s) >= 2
        and all(ch in ZH_DIGITS for ch in s)
        and any(ch in ("○", "〇", "零") for ch in s)
    ):
        digits_str = "".join(str(ZH_DIGITS[ch]) for ch in s)
        return int(digits_str)

    # Pure Chinese numeral parsing
    total = 0
    section = 0
    num = 0
    saw_any = False

    # Handle shorthand like '一千五' -> 1500, '三萬五' -> 35000, '二百五' -> 250
    last_unit = 0

    for idx, ch in enumerate(s):
        if ch in ZH_DIGITS:
            d = ZH_DIGITS[ch]
            saw_any = True
            if d == 0:
                last_unit = 0
            else:
                num = d
        elif ch in ZH_SMALL_UNITS:
            u = ZH_SMALL_UNITS[ch]
            saw_any = True
            if num == 0:
                num = 1
            section += num * u
            num = 0
            last_unit = u
        elif ch in ZH_BIG_UNITS:
            u = ZH_BIG_UNITS[ch]
            saw_any = True
            section += num
            if section == 0:
                section = 1
            total += section * u
            section = 0
            num = 0
            last_unit = u
        else:
            return None

    if not saw_any:
        return None

    # Shorthand trailing digit: e.g., 一千五 -> 1500, 三萬五 -> 35000 (only if no 零 right before)
    if num != 0 and last_unit >= 100 and (len(s) >= 2 and s[-2] not in ("零", "〇", "○")):
        if last_unit in (100, 1000, 10_000, 100_000_000):
            # Check whether this looks like an article number (like 一百零五 already handled via last_unit=0)
            # In Taiwan statutes, '一百五' is rare for articles; for amounts '三萬五' = 35000.
            # Actually in Taiwanese Chinese '三萬五千元' has 千, whereas '三萬五' = 35000.
            section += num * (last_unit // 10)
            num = 0

    res = total + section + num
    return res


def parse_art_no_zh(raw: str) -> str | None:
    """Convert '一百八十四條之一' or '184-1' to canonical article number like '184-1'."""
    s = raw.strip().translate(FULLWIDTH_TRANS)
    s = re.sub(r"^第\s*", "", s)
    s = re.sub(r"\s*條", "", s)
    s = s.replace(" ", "")
    if not s:
        return None
    if re.fullmatch(r"\d+(?:-\d+)*", s):
        return s
    parts = s.split("之")
    out: list[str] = []
    for p in parts:
        if not p:
            return None
        val = parse_zh_number(p)
        if val is None or not float(val).is_integer() or val <= 0:
            return None
        out.append(str(int(val)))
    return "-".join(out)


# ---------------------------------------------------------------------------
# Law-name index with longest-match & strict CJK boundary guards
# ---------------------------------------------------------------------------

VALID_LEFT_INTRODUCERS = set(
    "依照按準適用違反犯除但如若於就及與暨或並而則由經自從對向以為係屬受免"
    "查見詳參含括稱指謂依循據照援比從照須應得未不無有其該本同前原新舊各"
    "另亦均皆凡遇因致令使將把給與涉觸審判處罰辦理行施制訂修廢止外內中下"
    "上後另等條款項目法規章節編"
    "、，。；：！？（「『【《〈\n\r\t "
)

# Characters that immediately following a short law name indicate a false substring match
BAD_RIGHT_FOLLOWERS = set("官院庭務治權生民族主體制界學家史論觀念感者員師長席會部局署處司科組室所隊團黨軍警校")


class LawIndex:
    """Fast longest-match law name lookup with boundary checks."""

    def __init__(self, laws: list[dict[str, Any]]):
        self.by_pcode: dict[str, dict[str, Any]] = {}
        self.by_name: dict[str, dict[str, Any]] = {}
        self.active_pcodes: set[str] = set()
        # Map law pcode -> ordered list of article numbers & set of all/active article numbers
        self.art_order: dict[str, list[str]] = {}
        self.art_pos: dict[str, dict[str, int]] = {}
        self.art_map: dict[str, dict[str, dict[str, Any]]] = {}

        for law in laws:
            pcode = law["pcode"]
            name = law["name"]
            self.by_pcode[pcode] = law
            # Prefer inForce law if duplicate names exist
            if name not in self.by_name or law.get("status") == "inForce":
                self.by_name[name] = law
            # Also index ROC-date-suffix-stripped alias (e.g. '最低工資法（112.12.27制定）' -> '最低工資法')
            stripped = re.sub(r"（[^）]*(?:制定|修正|新|舊)[^）]*）$", "", name).strip()
            if stripped and stripped != name:
                if stripped not in self.by_name or (
                    law.get("status") == "inForce" and self.by_name[stripped].get("status") != "inForce"
                ):
                    self.by_name[stripped] = law
            if law.get("status") == "inForce":
                self.active_pcodes.add(pcode)

            order: list[str] = []
            pos: dict[str, int] = {}
            amap: dict[str, dict[str, Any]] = {}
            for art in law.get("articles", []):
                no = art["no"]
                if no not in amap:
                    pos[no] = len(order)
                    order.append(no)
                    amap[no] = art
            self.art_order[pcode] = order
            self.art_pos[pcode] = pos
            self.art_map[pcode] = amap

        # Group names by first character, sorted longest-first for greedy longest match
        self.by_first_char: dict[str, list[str]] = defaultdict(list)
        for name in self.by_name:
            if len(name) >= 2:
                self.by_first_char[name[0]].append(name)
        for ch in self.by_first_char:
            self.by_first_char[ch].sort(key=len, reverse=True)

        # Infer parent statute for orders (命令) via name suffix or Article 1 '依...規定訂定之'
        self.parent_statute: dict[str, str] = {}
        for law in laws:
            if law.get("status") != "inForce" or law.get("category") != "命令":
                continue
            pcode = law["pcode"]
            lname = law["name"]
            # 1. Exact suffix match: X施行細則 -> X
            for suf in ("施行細則", "施行辦法", "實施辦法", "作業辦法", "管理辦法", "作業規則", "評鑑辦法"):
                if lname.endswith(suf):
                    base = lname[: -len(suf)]
                    plaw = self.by_name.get(base)
                    if plaw and plaw.get("status") == "inForce" and plaw["pcode"] != pcode:
                        self.parent_statute[pcode] = plaw["pcode"]
                        break
            if pcode in self.parent_statute:
                continue
            # 2. Check Article 1 ('本辦法依...第X條規定訂定之')
            arts = law.get("articles", [])
            if arts:
                a1 = arts[0].get("content", "")
                if "依" in a1 and "訂定" in a1:
                    ms = self.find_law_mentions(a1[:120])
                    for _, _, _, mlaw in ms:
                        if mlaw["pcode"] != pcode and mlaw.get("status") == "inForce" and mlaw.get("category") in ("法律", "憲法"):
                            self.parent_statute[pcode] = mlaw["pcode"]
                            break

    def find_law_mentions(self, text: str) -> list[tuple[int, int, str, dict[str, Any]]]:
        """Return non-overlapping (start, end, name, law_obj) matches in `text`."""
        matches: list[tuple[int, int, str, dict[str, Any]]] = []
        n = len(text)
        i = 0
        while i < n:
            ch = text[i]
            cands = self.by_first_char.get(ch)
            matched = None
            if cands:
                # Left boundary check for short names (len <= 4) or any name
                left_ok = (i == 0) or (text[i - 1] in VALID_LEFT_INTRODUCERS)
                for name in cands:
                    end = i + len(name)
                    if end <= n and text.startswith(name, i):
                        # For short names (<= 3 chars like 民法, 刑法, 憲法, 土地法),
                        # require strict left AND right boundaries.
                        if len(name) <= 3:
                            if not left_ok:
                                continue
                            if end < n and text[end] in BAD_RIGHT_FOLLOWERS:
                                continue
                        elif not left_ok:
                            # Even for longer names, avoid matching inside a longer word if preceded by CJK
                            # unless it's a valid introducer.
                            prev = text[i - 1]
                            if "\u4e00" <= prev <= "\u9fff":
                                continue
                        matched = (i, end, name, self.by_name[name])
                        break
            if matched:
                matches.append(matched)
                i = matched[1]
            else:
                i += 1
        return matches

    def resolve_relative_arts(self, pcode: str, cur_art: str, kind: str) -> list[str]:
        """Resolve 前條, 前二條, 前三條, 次條 relative to cur_art."""
        pos_map = self.art_pos.get(pcode, {})
        order = self.art_order.get(pcode, [])
        if cur_art not in pos_map:
            return []
        idx = pos_map[cur_art]
        if kind == "前條":
            return [order[idx - 1]] if idx >= 1 else []
        if kind == "次條":
            return [order[idx + 1]] if idx + 1 < len(order) else []
        m = re.fullmatch(r"前([二三四五六七八九十]+)條", kind)
        if m:
            cnt = parse_zh_number(m.group(1))
            if cnt and int(cnt) <= 10:
                k = int(cnt)
                start = max(0, idx - k)
                return order[start:idx]
        return []

    def expand_art_range(self, pcode: str, start_no: str, end_no: str) -> list[str]:
        """Expand 第X條至第Y條 using the law's actual article sequence (capped at 40)."""
        pos_map = self.art_pos.get(pcode, {})
        order = self.art_order.get(pcode, [])
        if start_no in pos_map and end_no in pos_map:
            i1, i2 = pos_map[start_no], pos_map[end_no]
            if 0 <= i1 <= i2 and (i2 - i1) <= 40:
                return [a for a in order[i1 : i2 + 1] if self.art_map[pcode][a].get("status") == "inForce"]
        return [a for a in (start_no, end_no) if a in pos_map]


# ---------------------------------------------------------------------------
# Module 1: `準用` (Mutatis Mutandis) Graph, Tarjan SCCs & Deepest Chains
# ---------------------------------------------------------------------------

ART_NUM_PAT = r"[一二三四五六七八九十百千零○〇兩廿卅0-9０-９]+(?:之[一二三四五六七八九十百千0-9０-９]+)*"
SINGLE_ART_RE = re.compile(rf"第\s*({ART_NUM_PAT})\s*條(?:\s*之\s*({ART_NUM_PAT}))?")
RANGE_ART_RE = re.compile(
    rf"第\s*({ART_NUM_PAT})\s*條(?:\s*之\s*({ART_NUM_PAT}))?\s*至\s*第\s*({ART_NUM_PAT})\s*條(?:\s*之\s*({ART_NUM_PAT}))?"
)
REL_ART_RE = re.compile(r"(前[二三四五]?條|次條)")
NEG_ZHUNYONG_RE = re.compile(r"(?:不|不得|無須|毋須|毋庸|免|不再|無|非)準用")


def _norm_art_match(base: str, sub: str | None) -> str | None:
    s = f"{base}之{sub}" if sub else base
    return parse_art_no_zh(s)


def extract_art_refs_from_span(
    span: str,
    target_pcode: str,
    src_pcode: str,
    src_art: str,
    idx: LawIndex,
) -> list[str]:
    """Extract explicit and relative article numbers from a short citation span."""
    targets: list[str] = []
    used_spans: list[tuple[int, int]] = []

    # 1. Ranges first (第X條至第Y條)
    for m in RANGE_ART_RE.finditer(span):
        a1 = _norm_art_match(m.group(1), m.group(2))
        a2 = _norm_art_match(m.group(3), m.group(4))
        used_spans.append((m.start(), m.end()))
        if a1 and a2:
            targets.extend(idx.expand_art_range(target_pcode, a1, a2))

    # 2. Single articles not inside ranges
    for m in SINGLE_ART_RE.finditer(span):
        if any(s <= m.start() and m.end() <= e for s, e in used_spans):
            continue
        a = _norm_art_match(m.group(1), m.group(2))
        if a and a in idx.art_map.get(target_pcode, {}):
            targets.append(a)

    # 3. Relative articles (only when target_pcode == src_pcode)
    if target_pcode == src_pcode:
        for m in REL_ART_RE.finditer(span):
            targets.extend(idx.resolve_relative_arts(src_pcode, src_art, m.group(1)))

    # Deduplicate preserving order
    seen: set[str] = set()
    out: list[str] = []
    for t in targets:
        if t not in seen:
            seen.add(t)
            out.append(t)
    return out


def extract_zhunyong_edges(
    laws: list[dict[str, Any]],
    idx: LawIndex,
) -> tuple[
    dict[tuple[str, str], list[dict[str, Any]]],
    dict[str, list[dict[str, Any]]],
    list[dict[str, Any]],
]:
    """
    Build:
      - art_graph: (pcode, art_no) -> list of edge dicts {to_pcode, to_art, quote, direction}
      - law_graph: pcode -> list of edge dicts {to_pcode, from_art, to_art, quote}
      - self_loops: genuine article-level self-準用 (excluding intra-article paragraph 準用)
    """
    art_graph: dict[tuple[str, str], list[dict[str, Any]]] = defaultdict(list)
    law_graph: dict[str, list[dict[str, Any]]] = defaultdict(list)
    self_loops: list[dict[str, Any]] = []

    seen_art_edges: set[tuple[str, str, str, str]] = set()
    seen_law_edges: set[tuple[str, str]] = set()

    for law in laws:
        if law.get("status") != "inForce":
            continue
        src_pcode = law["pcode"]
        src_name = law["name"]
        src_cat = law.get("category", "")
        src_url = law.get("url", "")

        for art in law.get("articles", []):
            if art.get("status") != "inForce":
                continue
            src_art = art["no"]
            content = art.get("content", "")
            if "準用" not in content:
                continue

            # Split into sentences/clauses
            clauses = re.split(r"[。；\n]+", content)
            for clause in clauses:
                if "準用" not in clause:
                    continue
                clause_clean = clause.strip()

                # Check every occurrence of 準用 in the clause
                for m_zy in re.finditer(r"準用", clause_clean):
                    pos = m_zy.start()
                    prefix_window = clause_clean[max(0, pos - 4) : pos + 2]
                    if NEG_ZHUNYONG_RE.search(prefix_window):
                        continue

                    after = clause_clean[pos + 2 :]
                    before = clause_clean[:pos]

                    found_targets: list[tuple[str, str | None, str]] = []

                    # --- Pattern A: Prefix 準用 (準用 [Law] 第X條 ... / 準用前條 ...) ---
                    # Look up to 80 chars after 準用 (stop before 規定/之規定/之/者 if followed by another verb)
                    after_cut = after[:100]
                    # Stop at '，' if the first subclause already has a reference
                    after_first = after_cut.split("，")[0]
                    after_mentions = idx.find_law_mentions(after_first)
                    if after_mentions:
                        # Handle each mentioned law in after_first
                        for mi, (ms, me, mname, mlaw) in enumerate(after_mentions):
                            if mlaw.get("status") != "inForce":
                                continue
                            next_ms = after_mentions[mi + 1][0] if mi + 1 < len(after_mentions) else len(after_first)
                            sub_span = after_first[me:next_ms]
                            arts = extract_art_refs_from_span(sub_span, mlaw["pcode"], src_pcode, src_art, idx)
                            if arts:
                                for ta in arts:
                                    found_targets.append((mlaw["pcode"], ta, "prefix_inter"))
                            else:
                                # Law-level 準用 (e.g. 準用民事訴訟法之規定)
                                if re.search(r"^(?:之|有關|相關|規定|程序|規則|辦法)", sub_span) or sub_span == "":
                                    found_targets.append((mlaw["pcode"], None, "prefix_law_level"))
                    else:
                        # Handle 同法 (refers to most recently mentioned law before 準用)
                        # and 本法 (in 命令, refers to parent statute if known; in 法律, refers to self)
                        if after_first.startswith("同法"):
                            prev_mentions = idx.find_law_mentions(before)
                            if prev_mentions:
                                ref_law = prev_mentions[-1][3]
                                if ref_law.get("status") == "inForce":
                                    arts = extract_art_refs_from_span(after_first[2:], ref_law["pcode"], src_pcode, src_art, idx)
                                    for ta in arts:
                                        found_targets.append((ref_law["pcode"], ta, "prefix_tongfa"))
                        elif after_first.startswith("本法") and src_cat == "命令":
                            parent_pc = idx.parent_statute.get(src_pcode)
                            if parent_pc:
                                arts = extract_art_refs_from_span(after_first[2:], parent_pc, src_pcode, src_art, idx)
                                for ta in arts:
                                    found_targets.append((parent_pc, ta, "prefix_parent_law"))
                        elif re.match(r"^(?:本法|本條例|本細則|本辦法|本規則|本準則|本標準|第|前|次)", after_first):
                            # In an order, bare '本法' without known parent should NOT self-resolve
                            if after_first.startswith("本法") and src_cat == "命令":
                                pass
                            else:
                                arts = extract_art_refs_from_span(after_first, src_pcode, src_pcode, src_art, idx)
                                for ta in arts:
                                    found_targets.append((src_pcode, ta, "prefix_intra"))

                    # --- Pattern B: Suffix 準用 (... 第X條規定，於...準用之 / 前條規定，於...準用之) ---
                    if not found_targets and re.match(r"^(?:之|。|$|，|；)", after):
                        # Only inspect before-clause when it mentions 第...條 or 前條/次條 or a law name
                        # Exclude pure intra-article paragraph 準用 like '前項規定，於...準用之'
                        has_art_ref_before = bool(SINGLE_ART_RE.search(before) or REL_ART_RE.search(before))
                        before_mentions = idx.find_law_mentions(before)
                        if before_mentions and has_art_ref_before:
                            # Take the law mention closest to the article ref
                            for mi, (ms, me, mname, mlaw) in enumerate(before_mentions):
                                if mlaw.get("status") != "inForce":
                                    continue
                                next_ms = before_mentions[mi + 1][0] if mi + 1 < len(before_mentions) else len(before)
                                sub_span = before[me:next_ms]
                                arts = extract_art_refs_from_span(sub_span, mlaw["pcode"], src_pcode, src_art, idx)
                                for ta in arts:
                                    found_targets.append((mlaw["pcode"], ta, "suffix_inter"))
                        elif has_art_ref_before and not before_mentions:
                            # Avoid false positives when clause says '依第X條所為之處分，前項規定準用之'
                            # Check that the article ref is near '規定' or at the subject position
                            if re.search(r"(?:第[^，。；]{1,20}條|前[二三四五]?條|次條)[^。；]{0,25}規定", before) or re.search(
                                r"^(?:本法)?(?:第[^，。；]{1,20}條|前[二三四五]?條|次條)", before
                            ):
                                # Make sure '前項' / '第X項' isn't the actual subject right before 準用
                                if not re.search(r"(?:前[二三]?項|第[一二三四五六七八九十]+項)[^，。；]{0,12}規定[^。；]{0,25}$", before):
                                    arts = extract_art_refs_from_span(before, src_pcode, src_pcode, src_art, idx)
                                    for ta in arts:
                                        found_targets.append((src_pcode, ta, "suffix_intra"))

                    # Record edges
                    quote = clause_clean[:160] + ("…" if len(clause_clean) > 160 else "")
                    for dst_pcode, dst_art, direction in found_targets:
                        if dst_pcode not in idx.active_pcodes:
                            continue
                        dst_law = idx.by_pcode[dst_pcode]
                        # Law-level edge (inter-law only)
                        if dst_pcode != src_pcode and (src_pcode, dst_pcode) not in seen_law_edges:
                            seen_law_edges.add((src_pcode, dst_pcode))
                            law_graph[src_pcode].append({
                                "from_pcode": src_pcode,
                                "from_law": src_name,
                                "from_category": src_cat,
                                "from_art": src_art,
                                "to_pcode": dst_pcode,
                                "to_law": dst_law["name"],
                                "to_category": dst_law.get("category", ""),
                                "to_art": dst_art or "*",
                                "direction": direction,
                                "quote": quote,
                                "url": src_url,
                            })
                        # Article-level edge
                        if dst_art is not None:
                            if dst_pcode == src_pcode and dst_art == src_art:
                                # Only flag genuine self-article 準用 (not paragraph-to-paragraph)
                                if not re.search(r"第[一二三四五六七八九十]+項|前項|後項", clause_clean):
                                    self_loops.append({
                                        "pcode": src_pcode,
                                        "law_name": src_name,
                                        "category": src_cat,
                                        "art_no": src_art,
                                        "quote": quote,
                                        "url": src_url,
                                    })
                                continue
                            edge_key = (src_pcode, src_art, dst_pcode, dst_art)
                            if edge_key not in seen_art_edges:
                                seen_art_edges.add(edge_key)
                                art_graph[(src_pcode, src_art)].append({
                                    "to_pcode": dst_pcode,
                                    "to_law": dst_law["name"],
                                    "to_category": dst_law.get("category", ""),
                                    "to_art": dst_art,
                                    "direction": direction,
                                    "quote": quote,
                                    "url": src_url,
                                })

    return art_graph, law_graph, self_loops


def tarjan_scc(nodes: set[Any], adj: dict[Any, list[Any]]) -> list[list[Any]]:
    """Iterative Tarjan's SCC algorithm; returns all SCCs of size >= 2."""
    index_counter = 0
    indices: dict[Any, int] = {}
    lowlink: dict[Any, int] = {}
    on_stack: set[Any] = set()
    stack: list[Any] = []
    sccs: list[list[Any]] = []

    for start in nodes:
        if start in indices:
            continue
        # Call stack holds (node, neighbor_iterator_index)
        call_stack: list[tuple[Any, int]] = [(start, 0)]
        indices[start] = lowlink[start] = index_counter
        index_counter += 1
        stack.append(start)
        on_stack.add(start)

        while call_stack:
            v, ni = call_stack[-1]
            nbrs = adj.get(v, [])
            if ni < len(nbrs):
                call_stack[-1] = (v, ni + 1)
                w = nbrs[ni]
                if w not in indices:
                    indices[w] = lowlink[w] = index_counter
                    index_counter += 1
                    stack.append(w)
                    on_stack.add(w)
                    call_stack.append((w, 0))
                elif w in on_stack:
                    if indices[w] < lowlink[v]:
                        lowlink[v] = indices[w]
            else:
                call_stack.pop()
                if lowlink[v] == indices[v]:
                    comp: list[Any] = []
                    while True:
                        w = stack.pop()
                        on_stack.remove(w)
                        comp.append(w)
                        if w == v:
                            break
                    if len(comp) >= 2:
                        sccs.append(comp)
                if call_stack:
                    parent = call_stack[-1][0]
                    if lowlink[v] < lowlink[parent]:
                        lowlink[parent] = lowlink[v]

    return sccs


def find_shortest_cycle_in_scc(comp: list[Any], adj: dict[Any, list[Any]]) -> list[Any]:
    """Find a shortest directed cycle inside an SCC via BFS."""
    comp_set = set(comp)
    best: list[Any] | None = None
    # Check up to 30 start nodes for shortest cycle
    for start in comp[:30]:
        q: deque[tuple[Any, list[Any]]] = deque([(start, [start])])
        visited: set[Any] = set()
        while q:
            curr, path = q.popleft()
            if best is not None and len(path) >= len(best):
                continue
            for nxt in adj.get(curr, []):
                if nxt not in comp_set:
                    continue
                if nxt == start:
                    cand = path + [start]
                    if best is None or len(cand) < len(best):
                        best = cand
                    break
                if nxt not in visited:
                    visited.add(nxt)
                    q.append((nxt, path + [nxt]))
        if best is not None and len(best) == 3:  # length-2 cycle A->B->A is minimal
            break
    return best or []


def find_longest_simple_chains(
    art_graph: dict[tuple[str, str], list[dict[str, Any]]],
    idx: LawIndex,
    max_depth: int = 12,
    top_k: int = 15,
) -> list[dict[str, Any]]:
    """Find deepest simple (acyclic) `準用` chains via memoized DAG depth on acyclic subgraph."""
    # First condense/skip edges inside SCCs to get true acyclic depth quickly
    all_nodes: set[tuple[str, str]] = set(art_graph.keys())
    adj_simple: dict[tuple[str, str], list[tuple[str, str]]] = {}
    edge_lookup: dict[tuple[tuple[str, str], tuple[str, str]], dict[str, Any]] = {}
    for u, edges in art_graph.items():
        nbrs = []
        for e in edges:
            v = (e["to_pcode"], e["to_art"])
            all_nodes.add(v)
            nbrs.append(v)
            edge_lookup[(u, v)] = e
        adj_simple[u] = nbrs

    sccs = tarjan_scc(all_nodes, adj_simple)
    in_scc: set[tuple[str, str]] = set()
    for comp in sccs:
        in_scc.update(comp)

    # Memoized longest path in the acyclic portion (and bounded DFS if touching an SCC)
    memo: dict[tuple[str, str], tuple[int, tuple[str, str] | None]] = {}
    visiting: set[tuple[str, str]] = set()

    def dfs_dag(u: tuple[str, str], depth_left: int) -> tuple[int, tuple[str, str] | None]:
        if u in memo and u not in in_scc:
            return memo[u]
        if depth_left <= 0:
            return (0, None)
        visiting.add(u)
        best_len = 0
        best_nxt = None
        for v in adj_simple.get(u, []):
            if v in visiting:
                continue
            sub_len, _ = dfs_dag(v, depth_left - 1)
            if sub_len + 1 > best_len:
                best_len = sub_len + 1
                best_nxt = v
        visiting.remove(u)
        if u not in in_scc:
            memo[u] = (best_len, best_nxt)
        return (best_len, best_nxt)

    # Compute depths for all sources
    sys.setrecursionlimit(10000)
    scored: list[tuple[int, tuple[str, str]]] = []
    for u in art_graph:
        d, _ = dfs_dag(u, max_depth)
        if d >= 3:
            scored.append((d, u))

    scored.sort(key=lambda x: (-x[0], x[1][0], x[1][1]))

    chains: list[dict[str, Any]] = []
    seen_tails: set[tuple[tuple[str, str], ...]] = set()

    for length, start in scored:
        if len(chains) >= top_k:
            break
        # Reconstruct path
        path = [start]
        visited = {start}
        curr = start
        while len(path) <= max_depth:
            best_v = None
            best_l = -1
            for v in adj_simple.get(curr, []):
                if v in visited:
                    continue
                vl, _ = dfs_dag(v, max_depth - len(path))
                if vl > best_l:
                    best_l = vl
                    best_v = v
            if best_v is None:
                break
            path.append(best_v)
            visited.add(best_v)
            curr = best_v

        if len(path) < 4:
            continue
        # Deduplicate overlapping suffixes
        sig = tuple(path[-3:])
        if sig in seen_tails:
            continue
        seen_tails.add(sig)

        hops = []
        distinct_laws = set()
        for a, b in zip(path, path[1:]):
            e = edge_lookup[(a, b)]
            alaw = idx.by_pcode[a[0]]
            blaw = idx.by_pcode[b[0]]
            distinct_laws.add(a[0])
            distinct_laws.add(b[0])
            hops.append({
                "from_pcode": a[0],
                "from_law": alaw["name"],
                "from_category": alaw.get("category", ""),
                "from_art": a[1],
                "to_pcode": b[0],
                "to_law": blaw["name"],
                "to_category": blaw.get("category", ""),
                "to_art": b[1],
                "quote": e["quote"],
                "url": e["url"],
            })
        chains.append({
            "hop_count": len(hops),
            "distinct_laws": len(distinct_laws),
            "involves_statute": any(idx.by_pcode[n[0]].get("category") in ("法律", "憲法") for n in path),
            "hops": hops,
        })

    # Prefer chains involving 法律 when equal length
    chains.sort(key=lambda c: (-c["hop_count"], not c["involves_statute"], -c["distinct_laws"]))
    return chains


# ---------------------------------------------------------------------------
# Module 2: Penalty / Fine / Imprisonment Numeric Anomalies
# ---------------------------------------------------------------------------

NUM_CHARS = r"[一二三四五六七八九十百千萬億零○〇兩廿卅0-9０-９.,]+"

FINE_RANGE_RE = re.compile(
    rf"(?:處|科|併科|課處|得處|應處|罰)\s*"
    rf"(新臺幣|新台幣|銀元|國幣)?\s*({NUM_CHARS})\s*(億元|萬元|千元|百元|元)\s*以上\s*"
    rf"(新臺幣|新台幣|銀元|國幣)?\s*({NUM_CHARS})\s*(億元|萬元|千元|百元|元)\s*以下"
    rf"[^。；\n]{{0,24}}?(罰鍰|罰金|怠金)"
)

SINGLE_FINE_RE = re.compile(
    rf"(?:處|科|併科|課處|得處|應處)\s*"
    rf"(新臺幣|新台幣|銀元|國幣)?\s*({NUM_CHARS})\s*(億元|萬元|千元|百元|元)\s*(?:以下|以上)?"
    rf"[^。；\n]{{0,18}}?(罰鍰|罰金|怠金)"
)

SILVER_MENTION_RE = re.compile(
    rf"(銀元|國幣)\s*({NUM_CHARS})?\s*(?:億元|萬元|千元|百元|元)?"
)

TERM_RANGE_RE = re.compile(
    rf"(?:處|科)?\s*({NUM_CHARS})\s*(年半|個月|月|年|日)\s*以上\s*"
    rf"({NUM_CHARS})\s*(年半|個月|月|年|日)\s*以下\s*(有期徒刑|拘役)"
)

SINGLE_TERM_RE = re.compile(
    rf"(?:處|科)\s*({NUM_CHARS})\s*(年半|個月|月|年|日)\s*以下\s*(有期徒刑|拘役)"
)

MONEY_UNIT_MULT = {
    "元": 1,
    "百元": 100,
    "千元": 1_000,
    "萬元": 10_000,
    "億元": 100_000_000,
}

TERM_UNIT_DAYS = {
    "日": 1.0,
    "月": 30.0,
    "個月": 30.0,
    "年": 365.0,
    "年半": 547.5,  # Wait: '一年半' means 1.5 years; handled specially below
}


def parse_money_amount(num_str: str, unit_str: str) -> float | None:
    v = parse_zh_number(num_str)
    if v is None:
        return None
    return v * MONEY_UNIT_MULT[unit_str]


def parse_term_days(num_str: str, unit_str: str) -> float | None:
    v = parse_zh_number(num_str)
    if v is None:
        return None
    if unit_str == "年半":
        return (v + 0.5) * 365.0
    return v * TERM_UNIT_DAYS[unit_str]


def audit_penalties(laws: list[dict[str, Any]]) -> dict[str, Any]:
    inverted_fines: list[dict[str, Any]] = []
    inverted_terms: list[dict[str, Any]] = []
    anomalous_terms: list[dict[str, Any]] = []
    silver_penalties: list[dict[str, Any]] = []
    legacy_yuan_statutes: list[dict[str, Any]] = []
    mixed_currency_statutes: list[dict[str, Any]] = []
    tiny_fines: list[dict[str, Any]] = []

    total_fine_ranges = 0
    total_term_ranges = 0

    fine_any_re = re.compile(r"(?:處|科|併科|課處|得處|應處)([^。；\n]{0,45}?(?:罰鍰|罰金|怠金))")
    money_re = re.compile(rf"(新臺幣|新台幣|銀元|國幣)?\s*({NUM_CHARS})\s*(億元|萬元|千元|百元|元)")
    umbrella_ntd_re = re.compile(r"新臺幣為單位|以新臺幣計|均以新臺幣|貨幣單位為新臺幣")
    # Criminal Code fines are globally converted to NTD by 中華民國刑法施行法 §1-1
    EXTERNAL_NTD_UMBRELLA = {"C0000001"}

    for law in laws:
        if law.get("status") != "inForce":
            continue
        pcode = law["pcode"]
        name = law["name"]
        cat = law.get("category", "")
        url = law.get("url", "")

        has_umbrella_ntd = pcode in EXTERNAL_NTD_UMBRELLA
        if not has_umbrella_ntd:
            for art in law.get("articles", []):
                if art.get("status") == "inForce" and umbrella_ntd_re.search(art.get("content", "")):
                    has_umbrella_ntd = True
                    break

        ntd_fine_arts: list[dict[str, Any]] = []
        legacy_fine_arts: list[dict[str, Any]] = []
        explicit_silver_arts: list[dict[str, Any]] = []

        for art in law.get("articles", []):
            if art.get("status") != "inForce":
                continue
            art_no = art["no"]
            content = art.get("content", "")

            has_silver_word = "銀元" in content or "國幣" in content
            has_penalty_word = any(w in content for w in ("罰鍰", "罰金", "怠金"))

            if has_silver_word:
                for m_s in SILVER_MENTION_RE.finditer(content):
                    ctx = content[max(0, m_s.start() - 25) : min(len(content), m_s.end() + 35)].replace("\n", " ")
                    rec = {
                        "pcode": pcode,
                        "law_name": name,
                        "category": cat,
                        "art_no": art_no,
                        "currency": m_s.group(1),
                        "is_penalty": has_penalty_word,
                        "quote": ctx.strip(),
                        "url": url,
                    }
                    explicit_silver_arts.append(rec)
                    if has_penalty_word:
                        silver_penalties.append(rec)
                    break

            # Classify every fine clause in statutes (法律/憲法) by currency (NTD vs legacy silver-dollar 元)
            if cat in ("法律", "憲法") and not has_umbrella_ntd and has_penalty_word:
                for mf in fine_any_re.finditer(content):
                    span = mf.group(1)
                    mm = money_re.search(span)
                    if not mm:
                        continue
                    cur = mm.group(1)
                    q = mf.group(0).replace("\n", " ").strip()
                    if cur in ("新臺幣", "新台幣"):
                        ntd_fine_arts.append({"art_no": art_no, "quote": q})
                    elif cur in ("銀元", "國幣"):
                        legacy_fine_arts.append({"art_no": art_no, "currency": cur, "quote": q})
                    else:
                        sent_start = max(0, content.rfind("。", 0, mf.start()) + 1)
                        if "新臺幣" in content[sent_start : mf.start()] or "新台幣" in content[sent_start : mf.start()]:
                            ntd_fine_arts.append({"art_no": art_no, "quote": q})
                        else:
                            legacy_fine_arts.append({"art_no": art_no, "currency": "未載明幣別(依折算條例屬銀元)", "quote": q})

            # 1. Fine ranges
            for m in FINE_RANGE_RE.finditer(content):
                total_fine_ranges += 1
                cur1 = m.group(1) or ""
                v1 = parse_money_amount(m.group(2), m.group(3))
                cur2 = m.group(4) or cur1
                v2 = parse_money_amount(m.group(5), m.group(6))
                kind = m.group(7)
                quote = content[max(0, m.start() - 15) : min(len(content), m.end() + 20)].replace("\n", " ").strip()

                if v1 is not None and v2 is not None:
                    norm_c1 = cur1.replace("台", "臺")
                    norm_c2 = cur2.replace("台", "臺")
                    if norm_c1 and norm_c2 and norm_c1 != norm_c2:
                        inverted_fines.append({
                            "pcode": pcode,
                            "law_name": name,
                            "category": cat,
                            "art_no": art_no,
                            "anomaly": "mixedCurrencyInRange",
                            "min_val": v1,
                            "max_val": v2,
                            "currencies": [norm_c1, norm_c2],
                            "penalty_kind": kind,
                            "quote": quote,
                            "url": url,
                        })
                    elif v1 >= v2:
                        inverted_fines.append({
                            "pcode": pcode,
                            "law_name": name,
                            "category": cat,
                            "art_no": art_no,
                            "anomaly": "minGeMax",
                            "min_val": v1,
                            "max_val": v2,
                            "currency": norm_c1 or "unspecified",
                            "penalty_kind": kind,
                            "quote": quote,
                            "url": url,
                        })
                    elif v2 <= 500 and cat in ("法律", "憲法"):
                        tiny_fines.append({
                            "pcode": pcode,
                            "law_name": name,
                            "category": cat,
                            "art_no": art_no,
                            "min_val": v1,
                            "max_val": v2,
                            "currency": norm_c1 or ("新臺幣(總則)" if has_umbrella_ntd else "銀元(未載明幣別)"),
                            "penalty_kind": kind,
                            "quote": quote,
                            "url": url,
                        })

            # Single tiny fines in statutes (<= 500元, excluding umbrella NTD)
            if cat in ("法律", "憲法") and not has_umbrella_ntd and not FINE_RANGE_RE.search(content):
                for m in SINGLE_FINE_RE.finditer(content):
                    cur = (m.group(1) or "").replace("台", "臺")
                    v = parse_money_amount(m.group(2), m.group(3))
                    kind = m.group(4)
                    if v is not None and 0 < v <= 500 and not cur:
                        quote = content[max(0, m.start() - 15) : min(len(content), m.end() + 20)].replace("\n", " ").strip()
                        tiny_fines.append({
                            "pcode": pcode,
                            "law_name": name,
                            "category": cat,
                            "art_no": art_no,
                            "min_val": None,
                            "max_val": v,
                            "currency": "銀元(未載明幣別)",
                            "penalty_kind": kind,
                            "quote": quote,
                            "url": url,
                        })

            # 2. Imprisonment / detention ranges
            for m in TERM_RANGE_RE.finditer(content):
                total_term_ranges += 1
                d1 = parse_term_days(m.group(1), m.group(2))
                d2 = parse_term_days(m.group(3), m.group(4))
                kind = m.group(5)
                quote = content[max(0, m.start() - 15) : min(len(content), m.end() + 20)].replace("\n", " ").strip()
                if d1 is not None and d2 is not None:
                    if d1 >= d2:
                        inverted_terms.append({
                            "pcode": pcode,
                            "law_name": name,
                            "category": cat,
                            "art_no": art_no,
                            "min_days": d1,
                            "max_days": d2,
                            "term_kind": kind,
                            "quote": quote,
                            "url": url,
                        })
                    elif kind == "有期徒刑" and d1 < 60:
                        anomalous_terms.append({
                            "pcode": pcode,
                            "law_name": name,
                            "category": cat,
                            "art_no": art_no,
                            "anomaly": "prisonMinBelow2Months",
                            "min_days": d1,
                            "max_days": d2,
                            "term_kind": kind,
                            "quote": quote,
                            "url": url,
                        })
                    elif kind == "拘役" and d2 > 120:
                        anomalous_terms.append({
                            "pcode": pcode,
                            "law_name": name,
                            "category": cat,
                            "art_no": art_no,
                            "anomaly": "detentionExceeds120Days",
                            "min_days": d1,
                            "max_days": d2,
                            "term_kind": kind,
                            "quote": quote,
                            "url": url,
                        })

            for m in SINGLE_TERM_RE.finditer(content):
                d = parse_term_days(m.group(1), m.group(2))
                kind = m.group(3)
                if d is not None and kind == "拘役" and d > 120:
                    quote = content[max(0, m.start() - 15) : min(len(content), m.end() + 20)].replace("\n", " ").strip()
                    anomalous_terms.append({
                        "pcode": pcode,
                        "law_name": name,
                        "category": cat,
                        "art_no": art_no,
                        "anomaly": "detentionExceeds120Days",
                        "min_days": None,
                        "max_days": d,
                        "term_kind": kind,
                        "quote": quote,
                        "url": url,
                    })

        # Statute-level legacy silver-dollar & mixed-currency classification
        if cat in ("法律", "憲法") and legacy_fine_arts:
            if ntd_fine_arts:
                mixed_currency_statutes.append({
                    "pcode": pcode,
                    "law_name": name,
                    "category": cat,
                    "modified_date": law.get("modified_date", ""),
                    "legacy_fine_count": len(legacy_fine_arts),
                    "ntd_fine_count": len(ntd_fine_arts),
                    "legacy_examples": legacy_fine_arts[:4],
                    "ntd_examples": ntd_fine_arts[:4],
                    "url": url,
                })
            else:
                legacy_yuan_statutes.append({
                    "pcode": pcode,
                    "law_name": name,
                    "category": cat,
                    "modified_date": law.get("modified_date", ""),
                    "legacy_fine_count": len(legacy_fine_arts),
                    "legacy_examples": legacy_fine_arts[:4],
                    "url": url,
                })

    def cat_rank(r: dict[str, Any]) -> tuple[int, str, str]:
        return (0 if r.get("category") in ("憲法", "法律") else 1, r.get("pcode", ""), str(r.get("art_no", "")))

    inverted_fines.sort(key=cat_rank)
    inverted_terms.sort(key=cat_rank)
    anomalous_terms.sort(key=cat_rank)
    silver_penalties.sort(key=cat_rank)
    legacy_yuan_statutes.sort(key=lambda r: (-r["legacy_fine_count"], r["pcode"]))
    mixed_currency_statutes.sort(key=lambda r: (-r["legacy_fine_count"], r["pcode"]))
    tiny_fines.sort(key=lambda r: (r["max_val"], r["pcode"]))

    return {
        "stats": {
            "total_fine_ranges_parsed": total_fine_ranges,
            "total_term_ranges_parsed": total_term_ranges,
            "inverted_fines_count": len(inverted_fines),
            "inverted_terms_count": len(inverted_terms),
            "anomalous_terms_count": len(anomalous_terms),
            "explicit_silver_penalty_articles": len(silver_penalties),
            "legacy_silver_only_statutes_count": len(legacy_yuan_statutes),
            "mixed_currency_statutes_count": len(mixed_currency_statutes),
            "tiny_statute_fines_count": len(tiny_fines),
        },
        "inverted_fines": inverted_fines,
        "inverted_terms": inverted_terms,
        "anomalous_terms": anomalous_terms,
        "silver_penalties": silver_penalties,
        "legacy_yuan_statutes": legacy_yuan_statutes,
        "mixed_currency_statutes": mixed_currency_statutes,
        "tiny_fines": tiny_fines[:80],
    }


# ---------------------------------------------------------------------------
# Module 3: Intra-Article Numeric Threshold Gaps & Overlaps
# ---------------------------------------------------------------------------

UNIT_PAT = (
    r"(?:萬元|千元|億元|元|年|個月|月|日|天|小時|分鐘|歲|人|坪|平方公尺|公頃|"
    r"公尺|公里|公分|公斤|公克|公噸|公升|毫升|度|％|%|倍|次|件|家|股|張|輛|艘|架|層|樓)"
)

THRESH_STRICT_GT = re.compile(rf"(?<!不得)(?<!不)(?<!未)(?<!免)(?<!無)(?:超過|逾)\s*({NUM_CHARS})\s*({UNIT_PAT})")
THRESH_STRICT_LT = re.compile(rf"(?<!不得)(?<!不)(?<!未)(?<!免)(?<!無)(?:未滿|未達|低於|少於|不滿)\s*({NUM_CHARS})\s*({UNIT_PAT})")
THRESH_GE = re.compile(rf"({NUM_CHARS})\s*({UNIT_PAT})\s*以上")
THRESH_LE = re.compile(rf"({NUM_CHARS})\s*({UNIT_PAT})\s*(?:以下|以內)")
THRESH_EQ = re.compile(rf"(?<!未)(?<!不)(?:達|為|滿|剛好|恰好|等於)\s*({NUM_CHARS})\s*({UNIT_PAT})")
SELF_CONTRAD_BOUNDARY_RE = re.compile(
    rf"(?:超過|逾)\s*({NUM_CHARS})\s*({UNIT_PAT})\s*以上|(?:未滿|未達|低於|少於)\s*({NUM_CHARS})\s*({UNIT_PAT})\s*以下"
)

UNIT_NORM = {
    "個月": "月",
    "天": "日",
    "％": "%",
}


def normalize_unit_val(num_str: str, unit_str: str) -> tuple[float, str] | None:
    v = parse_zh_number(num_str)
    if v is None or v <= 0:
        return None
    if unit_str in MONEY_UNIT_MULT:
        return (float(v * MONEY_UNIT_MULT[unit_str]), "元")
    u = UNIT_NORM.get(unit_str, unit_str)
    return (float(v), u)


def audit_thresholds(laws: list[dict[str, Any]]) -> dict[str, Any]:
    """
    Detect:
      1. Intra-article numeric boundary holes (`< X` and `> X` omitting `== X`, negation-guarded)
      2. Condition-bracket overlaps (`<= X` and `>= X` in adjacent numbered items, excluding fine ranges)
      3. Self-contradictory boundary phrases (`超過/逾 X 以上` or `未滿/未達 X 以下`)
    """
    gaps: list[dict[str, Any]] = []
    overlaps: list[dict[str, Any]] = []
    contradictory_bounds: list[dict[str, Any]] = []

    tier_rx = re.compile(r"^(?:[一二三四五六七八九十]+、|（[一二三四五六七八九十]+）|\d+[.、])")
    penalty_words = ("罰鍰", "罰金", "怠金", "有期徒刑", "拘役")

    for law in laws:
        if law.get("status") != "inForce":
            continue
        pcode = law["pcode"]
        name = law["name"]
        cat = law.get("category", "")
        url = law.get("url", "")

        for art in law.get("articles", []):
            if art.get("status") != "inForce":
                continue
            art_no = art["no"]
            content = art.get("content", "")

            # 0. Self-contradictory boundary phrases ('超過 X 以上', '逾 X 以上', '未滿 X 以下')
            for mc in SELF_CONTRAD_BOUNDARY_RE.finditer(content):
                snip = content[max(0, mc.start() - 18) : min(len(content), mc.end() + 24)].replace("\n", " ").strip()
                contradictory_bounds.append({
                    "pcode": pcode,
                    "law_name": name,
                    "category": cat,
                    "art_no": art_no,
                    "phrase": mc.group(0),
                    "quote": snip,
                    "url": url,
                })

            # 1. Exact boundary gaps (negation-guarded)
            occ: dict[tuple[float, str], dict[str, list[tuple[int, int, str]]]] = defaultdict(
                lambda: {"lt": [], "gt": [], "le": [], "ge": [], "eq": []}
            )

            for kind, rx in (
                ("lt", THRESH_STRICT_LT),
                ("gt", THRESH_STRICT_GT),
                ("le", THRESH_LE),
                ("ge", THRESH_GE),
                ("eq", THRESH_EQ),
            ):
                for m in rx.finditer(content):
                    if kind in ("lt", "gt"):
                        pre = content[max(0, m.start() - 3) : m.start()]
                        if any(neg in pre for neg in ("不得", "不可", "不應", "毋得", "禁止")):
                            continue
                    nv = normalize_unit_val(m.group(1), m.group(2))
                    if nv is None:
                        continue
                    snippet = content[max(0, m.start() - 18) : min(len(content), m.end() + 22)].replace("\n", " ").strip()
                    occ[nv][kind].append((m.start(), m.end(), snippet))

            for (val, unit), buckets in occ.items():
                if buckets["lt"] and buckets["gt"] and not buckets["le"] and not buckets["ge"] and not buckets["eq"]:
                    lt_s, _, lt_snip = buckets["lt"][0]
                    gt_s, _, gt_snip = buckets["gt"][0]
                    if abs(lt_s - gt_s) >= 4:
                        gaps.append({
                            "pcode": pcode,
                            "law_name": name,
                            "category": cat,
                            "art_no": art_no,
                            "value": int(val) if val.is_integer() else val,
                            "unit": unit,
                            "lt_quote": lt_snip,
                            "gt_quote": gt_snip,
                            "url": url,
                        })

            # 2. Condition-bracket overlaps (excluding penalty amounts & 'X以上Y以下' upper bounds)
            lines = content.splitlines()
            tier_le: dict[tuple[float, str], list[tuple[int, str]]] = defaultdict(list)
            tier_ge: dict[tuple[float, str], list[tuple[int, str]]] = defaultdict(list)
            for li, line in enumerate(lines):
                ls = line.strip()
                if not tier_rx.match(ls):
                    continue
                for m in THRESH_LE.finditer(ls):
                    after = ls[m.end() : m.end() + 14]
                    if any(pw in after for pw in penalty_words):
                        continue
                    before = ls[max(0, m.start() - 16) : m.start()]
                    if "以上" in before and "，" not in before[before.rfind("以上") :]:
                        continue
                    nv = normalize_unit_val(m.group(1), m.group(2))
                    if nv:
                        tier_le[nv].append((li, ls))
                for m in THRESH_GE.finditer(ls):
                    after = ls[m.end() : m.end() + 24]
                    if any(pw in after for pw in penalty_words):
                        continue
                    nv = normalize_unit_val(m.group(1), m.group(2))
                    if nv:
                        tier_ge[nv].append((li, ls))

            for (val, unit) in set(tier_le) & set(tier_ge):
                found_pair = None
                for li1, l1 in tier_le[(val, unit)]:
                    for li2, l2 in tier_ge[(val, unit)]:
                        if li1 != li2 and abs(li1 - li2) <= 2:
                            found_pair = (l1[:110], l2[:110])
                            break
                    if found_pair:
                        break
                if found_pair:
                    overlaps.append({
                        "pcode": pcode,
                        "law_name": name,
                        "category": cat,
                        "art_no": art_no,
                        "value": int(val) if val.is_integer() else val,
                        "unit": unit,
                        "le_line": found_pair[0],
                        "ge_line": found_pair[1],
                        "url": url,
                    })

    def cat_rank(r: dict[str, Any]) -> tuple[int, str, str]:
        return (0 if r.get("category") in ("憲法", "法律") else 1, r["pcode"], r["art_no"])

    gaps.sort(key=cat_rank)
    overlaps.sort(key=cat_rank)
    contradictory_bounds.sort(key=cat_rank)

    return {
        "stats": {
            "threshold_gaps_total": len(gaps),
            "threshold_gaps_statutes": sum(1 for g in gaps if g["category"] in ("憲法", "法律")),
            "threshold_overlaps_total": len(overlaps),
            "threshold_overlaps_statutes": sum(1 for o in overlaps if o["category"] in ("憲法", "法律")),
            "self_contradictory_bounds_total": len(contradictory_bounds),
            "self_contradictory_bounds_statutes": sum(1 for c in contradictory_bounds if c["category"] in ("憲法", "法律")),
        },
        "threshold_gaps": gaps,
        "threshold_overlaps": overlaps,
        "self_contradictory_bounds": contradictory_bounds,
    }


# ---------------------------------------------------------------------------
# Module 4: Core Statutes Deep Audit
# ---------------------------------------------------------------------------

CORE_STATUTE_NAMES = [
    "中華民國憲法",
    "中華民國憲法增修條文",
    "民法",
    "中華民國刑法",
    "勞動基準法",
    "道路交通管理處罰條例",
    "所得稅法",
    "公司法",
    "行政程序法",
]


def audit_core_statutes(
    idx: LawIndex,
    art_graph: dict[tuple[str, str], list[dict[str, Any]]],
    penalty_res: dict[str, Any],
    threshold_res: dict[str, Any],
) -> list[dict[str, Any]]:
    """Deep profile of the 8 core Taiwan statutes (plus Constitutional Additional Articles)."""
    reports: list[dict[str, Any]] = []

    for name in CORE_STATUTE_NAMES:
        law = idx.by_name.get(name)
        if not law:
            continue
        pcode = law["pcode"]
        arts = law.get("articles", [])
        active_arts = [a for a in arts if a.get("status") == "inForce"]
        deleted_arts = [a for a in arts if a.get("status") == "deleted"]

        # Internal & outbound 準用 stats
        internal_edges: list[tuple[str, str, str]] = []
        outbound_edges: list[dict[str, Any]] = []
        inbound_count: dict[str, int] = defaultdict(int)
        for (sp, sa), elist in art_graph.items():
            for e in elist:
                if sp == pcode:
                    if e["to_pcode"] == pcode:
                        internal_edges.append((sa, e["to_art"], e["quote"]))
                    else:
                        outbound_edges.append({
                            "from_art": sa,
                            "to_pcode": e["to_pcode"],
                            "to_law": e["to_law"],
                            "to_art": e["to_art"],
                            "quote": e["quote"],
                        })
                if e["to_pcode"] == pcode:
                    inbound_count[e["to_art"]] += 1

        # Internal 準用 SCCs within this statute
        int_nodes: set[str] = set()
        int_adj: dict[str, list[str]] = defaultdict(list)
        int_quote: dict[tuple[str, str], str] = {}
        for u, v, q in internal_edges:
            int_nodes.add(u)
            int_nodes.add(v)
            int_adj[u].append(v)
            int_quote[(u, v)] = q
        int_sccs = tarjan_scc(int_nodes, int_adj)
        int_cycles = []
        for comp in int_sccs:
            cyc = find_shortest_cycle_in_scc(comp, int_adj)
            int_cycles.append({
                "scc_size": len(comp),
                "cycle_articles": cyc,
                "edges": [
                    {"from": a, "to": b, "quote": int_quote.get((a, b), "")}
                    for a, b in zip(cyc, cyc[1:])
                ],
            })

        # Deepest internal 準用 chain
        memo_d: dict[str, tuple[int, str | None]] = {}
        vis_d: set[str] = set()

        def longest_int(u: str, lim: int = 12) -> tuple[int, str | None]:
            if u in memo_d:
                return memo_d[u]
            if lim <= 0:
                return (0, None)
            vis_d.add(u)
            bl, bn = 0, None
            for v in int_adj.get(u, []):
                if v in vis_d:
                    continue
                sl, _ = longest_int(v, lim - 1)
                if sl + 1 > bl:
                    bl, bn = sl + 1, v
            vis_d.remove(u)
            memo_d[u] = (bl, bn)
            return (bl, bn)

        best_chain: list[str] = []
        for u in list(int_adj.keys()):
            l, _ = longest_int(u)
            if l + 1 > len(best_chain):
                path = [u]
                cur = u
                seen_p = {u}
                while True:
                    _, nxt = longest_int(cur)
                    if not nxt or nxt in seen_p:
                        break
                    path.append(nxt)
                    seen_p.add(nxt)
                    cur = nxt
                if len(path) > len(best_chain):
                    best_chain = path

        # Collect penalty & threshold findings belonging to this statute
        statute_gaps = [g for g in threshold_res["threshold_gaps"] if g["pcode"] == pcode]
        statute_overlaps = [o for o in threshold_res["threshold_overlaps"] if o["pcode"] == pcode]
        statute_silver = [s for s in penalty_res["silver_penalties"] if s["pcode"] == pcode]
        statute_inv_fines = [f for f in penalty_res["inverted_fines"] if f["pcode"] == pcode]
        statute_inv_terms = [t for t in penalty_res["inverted_terms"] if t["pcode"] == pcode]
        statute_anom_terms = [t for t in penalty_res["anomalous_terms"] if t["pcode"] == pcode]

        top_targets = sorted(inbound_count.items(), key=lambda kv: (-kv[1], kv[0]))[:8]

        reports.append({
            "pcode": pcode,
            "name": name,
            "category": law.get("category", ""),
            "url": law.get("url", ""),
            "total_articles": len(arts),
            "active_articles": len(active_arts),
            "deleted_articles": len(deleted_arts),
            "internal_zhunyong_edges": len(internal_edges),
            "outbound_zhunyong_edges": len(outbound_edges),
            "internal_zhunyong_cycles": int_cycles,
            "deepest_internal_zhunyong_chain": best_chain,
            "most_zhunyong_targeted_articles": [
                {"art_no": a, "inbound_zhunyong_count": c} for a, c in top_targets
            ],
            "silver_penalties_count": len(statute_silver),
            "inverted_fines": statute_inv_fines,
            "inverted_terms": statute_inv_terms,
            "anomalous_terms": statute_anom_terms,
            "threshold_gaps": statute_gaps,
            "threshold_overlaps": statute_overlaps,
        })

    return reports


# ---------------------------------------------------------------------------
# Main runner
# ---------------------------------------------------------------------------

def run_audit(corpus_path: Path, out_json: Path, refs_path: Path | None = None) -> dict[str, Any]:
    print(f"[audit_logic] Loading corpus from {corpus_path} ...")
    with corpus_path.open("r", encoding="utf-8") as f:
        corpus = json.load(f)

    laws = corpus["laws"]
    idx = LawIndex(laws)
    print(f"[audit_logic] Indexed {len(laws)} laws ({len(idx.active_pcodes)} active).")

    # 1. 準用 graph, SCC cycles & chains
    print("[audit_logic] Extracting 準用 (mutatis mutandis) graph ...")
    art_graph, law_graph, self_loops = extract_zhunyong_edges(laws, idx)

    # Optionally merge verified 準用 edges from results/refs_verified.jsonl (@ref-auditor)
    merged_from_refs = 0
    if refs_path and refs_path.exists():
        seen_art = {(sp, sa, e["to_pcode"], e["to_art"]) for (sp, sa), elist in art_graph.items() for e in elist}
        seen_law = {(sp, e["to_pcode"]) for sp, elist in law_graph.items() for e in elist}
        with refs_path.open("r", encoding="utf-8") as rf:
            for line in rf:
                r = json.loads(line)
                if r.get("verb") != "準用":
                    continue
                sp, sa = r["src_pcode"], r["src_art"]
                dp, da = r["dst_pcode"], r["dst_art"]
                if sp not in idx.active_pcodes or dp not in idx.active_pcodes:
                    continue
                if sp == dp and sa == da:
                    continue
                if (sp, sa, dp, da) not in seen_art:
                    seen_art.add((sp, sa, dp, da))
                    dlaw = idx.by_pcode[dp]
                    slaw = idx.by_pcode[sp]
                    art_graph[(sp, sa)].append({
                        "to_pcode": dp,
                        "to_law": dlaw["name"],
                        "to_category": dlaw.get("category", ""),
                        "to_art": da,
                        "direction": "refs_verified",
                        "quote": r.get("quote", ""),
                        "url": slaw.get("url", ""),
                    })
                    merged_from_refs += 1
                if sp != dp and (sp, dp) not in seen_law:
                    seen_law.add((sp, dp))
                    dlaw = idx.by_pcode[dp]
                    slaw = idx.by_pcode[sp]
                    law_graph[sp].append({
                        "from_pcode": sp,
                        "from_law": slaw["name"],
                        "from_category": slaw.get("category", ""),
                        "from_art": sa,
                        "to_pcode": dp,
                        "to_law": dlaw["name"],
                        "to_category": dlaw.get("category", ""),
                        "to_art": da,
                        "direction": "refs_verified",
                        "quote": r.get("quote", ""),
                        "url": slaw.get("url", ""),
                    })
        print(f"[audit_logic] Merged {merged_from_refs} additional verified 準用 edges from {refs_path}.")

    total_art_edges = sum(len(v) for v in art_graph.values())
    total_law_edges = sum(len(v) for v in law_graph.values())
    print(f"[audit_logic] Total 準用 graph: {total_art_edges} article-level and {total_law_edges} law-level edges.")

    # Article-level SCCs
    art_nodes: set[tuple[str, str]] = set(art_graph.keys())
    art_adj: dict[tuple[str, str], list[tuple[str, str]]] = {}
    art_edge_map: dict[tuple[tuple[str, str], tuple[str, str]], dict[str, Any]] = {}
    for u, elist in art_graph.items():
        art_adj[u] = []
        for e in elist:
            v = (e["to_pcode"], e["to_art"])
            art_nodes.add(v)
            art_adj[u].append(v)
            art_edge_map[(u, v)] = e

    raw_art_sccs = tarjan_scc(art_nodes, art_adj)
    art_cycles: list[dict[str, Any]] = []
    for comp in raw_art_sccs:
        cyc = find_shortest_cycle_in_scc(comp, art_adj)
        if not cyc:
            continue
        edges_detail = []
        cats = set()
        law_set = set()
        for a, b in zip(cyc, cyc[1:]):
            e = art_edge_map[(a, b)]
            alaw = idx.by_pcode[a[0]]
            blaw = idx.by_pcode[b[0]]
            cats.add(alaw.get("category", ""))
            law_set.add(a[0])
            edges_detail.append({
                "from_pcode": a[0],
                "from_law": alaw["name"],
                "from_category": alaw.get("category", ""),
                "from_art": a[1],
                "to_pcode": b[0],
                "to_law": blaw["name"],
                "to_category": blaw.get("category", ""),
                "to_art": b[1],
                "quote": e["quote"],
                "url": e["url"],
            })
        art_cycles.append({
            "scc_size": len(comp),
            "cycle_length": len(edges_detail),
            "cross_law": len(law_set) > 1,
            "involves_statute": bool(cats & {"憲法", "法律"}),
            "edges": edges_detail,
        })
    art_cycles.sort(key=lambda c: (not c["involves_statute"], not c["cross_law"], -c["scc_size"], c["cycle_length"]))

    # Law-level SCCs
    law_nodes: set[str] = set(law_graph.keys())
    law_adj: dict[str, list[str]] = {}
    law_edge_map: dict[tuple[str, str], dict[str, Any]] = {}
    for u, elist in law_graph.items():
        law_adj[u] = []
        for e in elist:
            v = e["to_pcode"]
            law_nodes.add(v)
            law_adj[u].append(v)
            law_edge_map[(u, v)] = e

    raw_law_sccs = tarjan_scc(law_nodes, law_adj)
    law_cycles: list[dict[str, Any]] = []
    for comp in raw_law_sccs:
        cyc = find_shortest_cycle_in_scc(comp, law_adj)
        if not cyc:
            continue
        edges_detail = []
        cats = set()
        for a, b in zip(cyc, cyc[1:]):
            e = law_edge_map[(a, b)]
            cats.add(e["from_category"])
            edges_detail.append(e)
        law_cycles.append({
            "scc_size": len(comp),
            "cycle_length": len(edges_detail),
            "all_statutes": all(e["from_category"] in ("憲法", "法律") for e in edges_detail),
            "involves_statute": bool(cats & {"憲法", "法律"}),
            "members": [{"pcode": p, "name": idx.by_pcode[p]["name"], "category": idx.by_pcode[p].get("category", "")} for p in comp[:20]],
            "cycle_edges": edges_detail,
        })
    law_cycles.sort(key=lambda c: (not c["all_statutes"], not c["involves_statute"], -c["scc_size"], c["cycle_length"]))

    # Longest simple 準用 chains
    print("[audit_logic] Computing deepest 準用 chains ...")
    deepest_chains = find_longest_simple_chains(art_graph, idx, max_depth=12, top_k=20)

    # 2. Penalties & numeric anomalies
    print("[audit_logic] Auditing fines, imprisonment terms & currencies ...")
    penalty_res = audit_penalties(laws)

    # 3. Threshold gaps & overlaps
    print("[audit_logic] Auditing intra-article numeric threshold gaps & overlaps ...")
    threshold_res = audit_thresholds(laws)

    # 4. Core statutes deep audit
    print("[audit_logic] Running deep audit on core statutes ...")
    core_res = audit_core_statutes(idx, art_graph, penalty_res, threshold_res)

    findings = {
        "corpus_fetched_at": corpus.get("fetched_at", ""),
        "summary": {
            "active_laws_scanned": len(idx.active_pcodes),
            "zhunyong_article_edges": total_art_edges,
            "zhunyong_law_edges": total_law_edges,
            "zhunyong_article_sccs": len(art_cycles),
            "zhunyong_article_sccs_statutes": sum(1 for c in art_cycles if c["involves_statute"]),
            "zhunyong_law_sccs": len(law_cycles),
            "zhunyong_law_sccs_all_statutes": sum(1 for c in law_cycles if c["all_statutes"]),
            "zhunyong_self_loops": len(self_loops),
            "max_zhunyong_chain_hops": deepest_chains[0]["hop_count"] if deepest_chains else 0,
            **penalty_res["stats"],
            **threshold_res["stats"],
        },
        "zhunyong": {
            "article_cycles": art_cycles,
            "law_cycles": law_cycles,
            "self_loops": self_loops[:50],
            "deepest_chains": deepest_chains,
        },
        "penalties": penalty_res,
        "thresholds": threshold_res,
        "core_statutes": core_res,
    }

    out_json.parent.mkdir(parents=True, exist_ok=True)
    with out_json.open("w", encoding="utf-8") as f:
        json.dump(findings, f, ensure_ascii=False, indent=2)
    print(f"[audit_logic] Wrote findings to {out_json}")
    print(json.dumps(findings["summary"], ensure_ascii=False, indent=2))
    return findings


def main() -> None:
    parser = argparse.ArgumentParser(description="Taiwan Legal Corpus Formal Logic & Semantic Anomaly Auditor")
    parser.add_argument("--corpus", type=Path, default=Path("data/corpus.json"), help="Path to normalized corpus.json")
    parser.add_argument("--refs", type=Path, default=Path("results/refs_verified.jsonl"), help="Optional refs_verified.jsonl to enrich 準用 graph")
    parser.add_argument("--out", type=Path, default=Path("results/logic_findings.json"), help="Output JSON path")
    args = parser.parse_args()
    run_audit(args.corpus, args.out, args.refs)


if __name__ == "__main__":
    main()
