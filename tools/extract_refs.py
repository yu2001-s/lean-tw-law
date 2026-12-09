#!/usr/bin/env python3
"""
Taiwan Legal Corpus Cross-Reference Extractor (tools/extract_refs.py)

Parses Chinese statutory citations across the Taiwan MOJ legal corpus
(data/corpus.json), supporting:
  - Chinese numerals (一..九千九百九十九, ○/〇/零, 廿/卅/卌, fullwidth/halfwidth digits, 之X suffixes)
  - Inter-law citations via longest-match Reverse Trie with boundary checks
    (avoiding partial-name false matches like 民法 inside 國民法官法)
  - Intra-statute abbreviation/alias resolution (「以下簡稱本法」, 施行細則 parent laws)
  - Official short-name aliases (刑法 -> 中華民國刑法, 憲法 -> 中華民國憲法, etc.)
  - Intra-law and relative citations (本法, 同法, 前條, 次條, 前項, 次項, 前二項, 第一項至第三項, etc.)
  - Chained/coordinated citations (民法第一百八十四條、第一百九十五條及第二百十六條)
  - Inclusive range parsing (第X條至第Y條, 第一款至第五款)
  - Historical/transitional qualifier detection (修正前, 廢止前, 刪除前, 原XX法)

Usage:
  python3 tools/extract_refs.py --test
  python3 tools/extract_refs.py [--corpus data/corpus.json] [--out-dir results]
"""

from __future__ import annotations

import argparse
import json
import os
import re
import sys
import unittest
from collections import Counter, defaultdict
from dataclasses import dataclass, field
from pathlib import Path
from typing import Any, Dict, List, Optional, Set, Tuple


# ---------------------------------------------------------------------------
# 1. Chinese Numeral & Article Number Parsing
# ---------------------------------------------------------------------------

_DIGIT_MAP: Dict[str, int] = {
    "0": 0, "1": 1, "2": 2, "3": 3, "4": 4,
    "5": 5, "6": 6, "7": 7, "8": 8, "9": 9,
    "０": 0, "１": 1, "２": 2, "３": 3, "４": 4,
    "５": 5, "６": 6, "７": 7, "８": 8, "９": 9,
    "零": 0, "○": 0, "〇": 0, "Ｏ": 0,
    "一": 1, "二": 2, "三": 3, "四": 4,
    "五": 5, "六": 6, "七": 7, "八": 8, "九": 9,
    "兩": 2,
    "壹": 1, "貳": 2, "參": 3, "参": 3, "肆": 4,
    "伍": 5, "陸": 6, "柒": 7, "捌": 8, "玖": 9,
}

_UNIT_MAP: Dict[str, int] = {
    "十": 10, "拾": 10,
    "百": 100, "佰": 100,
    "千": 1000, "仟": 1000,
}

_SHORTHAND_MAP: Dict[str, int] = {
    "廿": 20, "念": 20,
    "卅": 30,
    "卌": 40,
}

# Standard Chinese & Arabic numeral characters used in statutory article/para/item numbers
# NOTE: Formal banking numerals (壹貳參肆...) are intentionally excluded so phrases like
# "第四十一條之參加訴訟" are NEVER misparsed as "41-3"!
CN_NUM_CHARS = r"0-9０-９零○〇Ｏ一二三四五六七八九十百千廿卅卌"
CN_REL_COUNT_CHARS = r"二三四五六七八九十兩2-9"


def parse_cn_int(raw: str) -> Optional[int]:
    """Parse Chinese/Arabic/fullwidth integer in range 0..99999."""
    s = re.sub(r"\s+", "", raw)
    if not s:
        return None

    # Fast path: pure ASCII or fullwidth digits
    if all(c in "0123456789０１２３４５６７８９" for c in s):
        val = int("".join(str(_DIGIT_MAP[c]) for c in s))
        return val

    # Check if any unit or shorthand character exists
    has_unit = any((c in _UNIT_MAP or c in _SHORTHAND_MAP) for c in s)
    if not has_unit:
        # Positional digits (e.g. 一 -> 1, 一八四 -> 184, 一○八 -> 108, 二○五 -> 205)
        digits: List[str] = []
        for c in s:
            if c not in _DIGIT_MAP:
                return None
            digits.append(str(_DIGIT_MAP[c]))
        return int("".join(digits))

    total = 0
    cur = 0
    has_cur = False
    seen_zero = False
    last_unit = 0

    for c in s:
        if c in _SHORTHAND_MAP:
            total += _SHORTHAND_MAP[c]
            cur = 0
            has_cur = False
            seen_zero = False
            last_unit = 10
        elif c in _UNIT_MAP:
            unit = _UNIT_MAP[c]
            mult = cur if has_cur else 1
            total += mult * unit
            cur = 0
            has_cur = False
            seen_zero = False
            last_unit = unit
        elif c in _DIGIT_MAP:
            d = _DIGIT_MAP[c]
            if d == 0:
                seen_zero = True
                cur = 0
                has_cur = False
            else:
                if has_cur:
                    # Unexpected consecutive digits with units (e.g. malformed)
                    return None
                cur = d
                has_cur = True
        else:
            return None

    if has_cur:
        if not seen_zero and last_unit >= 100:
            # e.g., 一百五 -> 150 (rare in law, but standard Chinese)
            # Wait: check 一百一 -> 110; 一百零一 -> seen_zero is True -> 101
            total += cur * (last_unit // 10)
        else:
            total += cur

    return total


def parse_art_no(main_raw: str, suffix_raws: Optional[List[str]] = None) -> Optional[str]:
    """Convert raw article number + optional 之X suffixes to canonical '184' or '184-1'."""
    s = re.sub(r"\s+", "", main_raw)
    if not s:
        return None

    # Handle pre-hyphenated forms like "184-1" or "184-1-2"
    if "-" in s and not suffix_raws:
        parts = s.split("-")
        nums = [parse_cn_int(p) for p in parts]
        if any(n is None or n <= 0 or n > 9999 for n in nums):
            return None
        return "-".join(str(n) for n in nums)

    main_num = parse_cn_int(s)
    if main_num is None or main_num <= 0 or main_num > 9999:
        return None

    parts_out = [str(main_num)]
    if suffix_raws:
        for suf in suffix_raws:
            sn = parse_cn_int(suf)
            if sn is None or sn <= 0 or sn > 999:
                return None
            parts_out.append(str(sn))
    return "-".join(parts_out)


def art_sort_key(art_no: str) -> Tuple[int, ...]:
    """Sortable tuple for canonical article numbers: '10' < '10-1' < '10-2' < '11'."""
    out: List[int] = []
    for p in art_no.split("-"):
        try:
            out.append(int(p))
        except ValueError:
            out.append(0)
    return tuple(out)


# ---------------------------------------------------------------------------
# 2. Reverse Trie for Longest-Match Law Name Lookup
# ---------------------------------------------------------------------------

class ReverseTrie:
    """Matches the longest registered law name ending at position `end_pos` in text."""

    def __init__(self) -> None:
        self.root: Dict[str, Any] = {}

    def add(self, name: str, payload: Any) -> None:
        node = self.root
        for ch in reversed(name):
            nxt = node.get(ch)
            if nxt is None:
                nxt = {}
                node[ch] = nxt
            node = nxt
        node[""] = (name, payload)

    def longest_ending_at(self, text: str, end_pos: int) -> Optional[Tuple[int, str, Any]]:
        """Return (start_pos, matched_name, payload) for longest match ending at end_pos."""
        node = self.root
        best: Optional[Tuple[int, str, Any]] = None
        i = end_pos - 1
        while i >= 0:
            ch = text[i]
            nxt = node.get(ch)
            if nxt is None:
                break
            node = nxt
            val = node.get("")
            if val is not None:
                best = (i, val[0], val[1])
            i -= 1
        return best


# Characters that CANNOT immediately precede a short (<=4 char) law name when it is
# actually a false suffix of an unknown compound word/law name.
_INVALID_LEFT_FOR_SHORT_LAW = set(
    "國地外際軍海空陸農漁工礦林水難市縣省鄉鎮村里鄰"
)

# Short law names that are especially prone to false substring matches
_SHORT_SENSITIVE_LAWS = {
    "民法", "刑法", "憲法", "公司法", "銀行法", "保險法", "信託法", "票據法",
    "海商法", "土地法", "建築法", "關稅法", "所得稅法", "營業稅法", "貨物稅條例",
    "藥事法", "醫師法", "藥師法", "護理人員法", "律師法", "會計師法", "建築師法",
    "專利法", "商標法", "著作權法", "水利法", "森林法", "漁業法", "礦業法",
    "商港法", "航業法", "鐵路法", "公路法", "郵政法", "電信法", "氣象法",
    "國籍法", "戶籍法", "兵役法", "警械使用條例", "警察法", "消防法", "訴願法",
    "統計法", "會計法", "決算法", "預算法", "審計法", "國庫法", "公債法",
    "戒嚴法", "赦免法", "請願法", "集會遊行法", "國有財產法", "破產法", "提存法",
    "公證法", "非訟事件法", "強制執行法", "仲裁法", "監獄行刑法", "羈押法",
    "少年事件處理法", "行政執行法", "行政程序法", "行政訴訟法", "行政罰法",
    "國家賠償法", "政府採購法", "公平交易法", "消費者保護法", "勞動基準法",
    "工會法", "團體協約法", "勞資爭議處理法", "就業服務法", "性別平等工作法",
    "教育基本法", "國民教育法", "大學法", "教師法", "醫療法", "傳染病防治法",
    "食品衛生管理法", "食品安全衛生管理法", "廢棄物清理法", "水污染防治法",
    "空氣污染防制法", "噪音管制法", "環境影響評估法", "野生動物保育法",
    "文化資產保存法", "都市計畫法", "區域計畫法", "國土計畫法", "平均地權條例",
    "土地稅法", "房屋稅條例", "契稅條例", "遺產及贈與稅法", "稅捐稽徵法",
    "印花稅法", "娛樂稅法", "使用牌照稅法", "證券交易法", "期貨交易法",
    "銀行法", "信用合作社法", "農業金融法", "金融控股公司法", "洗錢防制法",
    "營業秘密法", "個人資料保護法", "資通安全管理法",
}

# Valid trigger/boundary characters allowed right before ANY law name (even 2-char like 民法/刑法)
_SAFE_LEFT_BOUNDARY = set(
    " \t\r\n，。、；：「」『』（）()【】《》〈〉—–-"
    "依按從照就除於在為係屬具受經由向對以將把被令使致因如若倘凡僅但惟而且又再則即乃仍亦均皆各每未不無非免別另"
    "及與或暨並等犯違觸準適參比查對視推認規所關涉牴優排限核辦處移追執徵課減申繳退給發補賠助獎保監審許登設組任遴選罷考核懲退撫資遣救津年負請行主提聲通公送計"
    "之者時前後內外中上下間至自得應須可曾已"
)

# Multi-character prefixes that make a following law name a DIFFERENT (unindexed/foreign/local) law
_BLOCKED_LEFT_PHRASES = (
    "外國", "國際", "大陸", "大陸地區", "香港", "澳門", "美國", "日本", "歐盟",
    "地方法", "自治", "直轄市", "縣（市）", "縣(市)", "臺北市", "新北市", "桃園市",
    "臺中市", "臺南市", "高雄市", "台北市", "台中市", "台南市",
    "民刑", "商事", "普通", "特別", "實體", "程序", "成文", "習慣", "自然",
    "難民", "國民", "市民", "全民", "農民", "漁民", "勞工", "原住民", "榮民", "選民", "軍民",
    "人民", "公民", "殖民", "移民", "僑民", "遊民", "災民", "貧民",
    "外商", "工商", "通商", "電商", "經商", "從商", "營商", "券商", "包商", "廠商",
    "中央", "地方", "國營", "公營", "民營", "私營", "聯營", "合營",
    "違章", "公有", "國有", "私有", "共有", "市有", "縣有",
    "軍事", "海軍", "陸軍", "空軍", "國軍", "陸海空軍",
)

# Historical / transitional patterns immediately preceding a citation (anchored near end of prefix)
_HISTORICAL_RE = re.compile(
    r"(?:"
    r"修正(?:公布|施行|生效|通過|發布)?前"
    r"|刪除(?:公布|施行|生效)?前"
    r"|廢止(?:公布|施行|生效)?前"
    r"|失效前|停止適用前"
    r"|之條文施行前|修正條文施行前"
    r"|原依|原經依|原已依|原係依|原領有依|原適用"
    r"|舊法|原法|事實發生時之?|行為時之?"
    r"|中華民國[一二三四五六七八九十百○〇零0-9]+年(?:[一二三四五六七八九十○〇零0-9]+月(?:[一二三四五六七八九十○〇零0-9]+日)?)?(?:修正|刪除|廢止)(?:公布|施行|生效)?前"
    r"|民國[一二三四五六七八九十百○〇零0-9]+年(?:[一二三四五六七八九十○〇零0-9]+月(?:[一二三四五六七八九十○〇零0-9]+日)?)?(?:修正|刪除|廢止)(?:公布|施行|生效)?前"
    r"|本(?:法|條例|規則|辦法|細則|準則|標準|規程|通則|綱要)(?:中華民國[一二三四五六七八九十百○〇零0-9]+年[一二三四五六七八九十○〇零0-9]+月[一二三四五六七八九十○〇零0-9]+日)?(?:修正|制定)?施行前(?:已依|依|之|原)"
    r")[^。；\n]{0,18}$"
)

# Effective-date / amendment-history clauses (e.g. "中華民國109年修正之民法第X條...自112年施行")
_EFFECTIVE_DATE_CLAUSE_RE = re.compile(
    r"(?:中華民國|民國)[一二三四五六七八九十百○〇零0-9]+年[一二三四五六七八九十○〇零0-9]+月[一二三四五六七八九十○〇零0-9]+日(?:修正|增訂|制定|公布)之"
)
_EFFECTIVE_DATE_TAIL_RE = re.compile(r"自(?:中華民國|民國|公布|發布|[一二三四五六七八九十百○〇零0-9]+年)[^。；\n]{0,20}施行")

# Statutory suffix endings for detecting danglingLaw candidates
_LAW_SUFFIX_PAT = r"(?:增修條文|施行細則|施行法|暫行條例|特別條例|組織通則|組織條例|組織規程|組織準則|組織法|管理條例|管理辦法|管理規則|處罰條例|自治條例|條例|通則|細則|規則|辦法|準則|標準|規程|綱要|法|律)"

# Generic non-law words ending in 法/條例/規則/辦法 etc. to NEVER flag as danglingLaw
_GENERIC_LAW_NAMES = {
    "本法", "同法", "該法", "他法", "前法", "後法", "原法", "舊法", "新法",
    "母法", "子法", "各法", "各該法", "相關法", "有關法", "其他法", "現行法",
    "相關法律", "其他法律", "有關法律", "其他法規", "相關法規", "有關法規",
    "中央法規", "地方法規", "自治法規", "行政法規", "國際法", "國際公法", "國際私法",
    "外國法", "本國法", "國內法", "實體法", "程序法", "普通法", "特別法", "基本法",
    "民刑法", "商事法", "民事法", "刑事法", "行政法", "公法", "私法", "成文法",
    "習慣法", "自然法", "地方法", "軍法", "家法", "方法", "作法", "做法", "說法",
    "看法", "想法", "用法", "算法", "計算法", "抽樣法", "分析法", "檢驗法", "測定法",
    "試驗法", "評價法", "估價法", "攤銷法", "折舊法", "直線法", "權益法", "成本法",
    "市價法", "比較法", "收益法", "比例法", "療法", "書法", "文法", "語法", "憲政法",
    "本條例", "同條例", "該條例", "他條例", "原條例", "舊條例", "新條例", "各該條例",
    "自治條例", "管理條例", "組織條例", "特別條例", "暫行條例",
    "本規則", "同規則", "該規則", "他規則", "原規則", "舊規則", "新規則", "自治規則",
    "本細則", "同細則", "該細則", "他細則", "原細則", "舊細則", "新細則", "施行細則",
    "本辦法", "同辦法", "該辦法", "他辦法", "原辦法", "舊辦法", "新辦法", "管理辦法",
    "本準則", "同準則", "該準則", "他準則", "原準則", "舊準則", "新準則",
    "本標準", "同標準", "該標準", "他標準", "原標準", "舊標準", "新標準",
    "本規程", "同規程", "該規程", "他規程", "原規程", "舊規程", "新規程",
    "本通則", "同通則", "該通則", "他通則", "原通則", "舊通則", "新通則",
    "本綱要", "同綱要", "該綱要", "他綱要", "原綱要", "舊綱要", "新綱要",
    "本憲法", "本增修條文", "施行法", "有關辦法", "相關辦法", "其他辦法",
    "單行法", "單行法規", "特別刑法", "附屬刑法", "刑事特別法", "各該法律",
    "原法律", "新法律", "舊法律", "前項法律", "前開法律", "上開法律", "該等法律",
    "各該條例", "相關條例", "有關條例", "其他條例",
    "相關規則", "有關規則", "其他規則", "相關細則", "有關細則", "其他細則",
    "相關準則", "有關準則", "其他準則", "相關標準", "有關標準", "其他標準",
}

_LOCAL_OR_FOREIGN_PREFIXES = (
    "臺北市", "新北市", "桃園市", "臺中市", "臺南市", "高雄市",
    "台北市", "台中市", "台南市", "基隆市", "新竹市", "嘉義市",
    "新竹縣", "苗栗縣", "彰化縣", "南投縣", "雲林縣", "嘉義縣",
    "屏東縣", "宜蘭縣", "花蓮縣", "臺東縣", "台東縣", "澎湖縣",
    "金門縣", "連江縣", "直轄市", "縣（市）", "縣(市)", "鄉（鎮",
    "外國", "國際", "聯合國", "大陸", "中國大陸", "香港", "澳門",
    "美國", "日本", "英國", "法國", "德國", "歐盟", "世界貿易組織",
)

# Historical remedy / transitional justice laws whose primary purpose is referencing repealed regimes
_HISTORICAL_REMEDY_LAW_KEYWORDS = (
    "回復條例", "補償條例", "賠償條例", "促進轉型正義", "二二八事件",
    "戒嚴時期", "威權統治時期", "動員戡亂時期終止", "不當黨產",
    "國家人權博物館", "平復司法不法",
)


# ---------------------------------------------------------------------------
# 3. Data Structures
# ---------------------------------------------------------------------------

@dataclass
class ParsedRef:
    src_pcode: str
    src_law: str
    src_category: str
    src_art: str
    src_para: int                  # 1-based paragraph index (0 if article header/unknown)
    src_item: Optional[str]        # e.g. "2" if inside item 2
    dst_pcode: Optional[str]       # None if danglingLaw
    dst_law: str                   # Target law name (or raw unresolved candidate)
    dst_category: str              # Target law category or ""
    dst_law_status: str            # "inForce" | "repealed" | "missing"
    dst_art: Optional[str]         # Canonical art no e.g. "184", "339-4", or None for law-only ref
    dst_para: Optional[int]        # 1-based para num if specified
    dst_item: Optional[str]        # Item num string if specified
    dst_subitem: Optional[str]     # Subitem num string if specified
    ref_kind: str                  # "inter" | "intra" | "relative" | "law_only" | "dangling_law"
    verb: str                      # "準用" | "依" | "適用" | "違反" | "其他"
    quote: str                     # Verbatim Chinese quote
    is_historical: bool = False
    is_range: bool = False
    is_range_endpoint: bool = False
    range_group_id: Optional[int] = None
    relative_expr: Optional[str] = None    # e.g. "前條", "次條", "前項", "前二項"
    explicit_self_art: bool = False        # True if text explicitly wrote 本法第X條/本條 (not relative)
    had_prior_para_mention: bool = False   # True if another 第X項 was mentioned earlier in same para
    span: Tuple[int, int] = (0, 0)

    @property
    def dst_sub(self) -> str:
        if self.dst_para is not None:
            if self.dst_item is not None:
                if self.dst_subitem is not None:
                    return f"{self.dst_para}/{self.dst_item}/{self.dst_subitem}"
                return f"{self.dst_para}/{self.dst_item}"
            return str(self.dst_para)
        if self.dst_item is not None:
            if self.dst_subitem is not None:
                return f"1/{self.dst_item}/{self.dst_subitem}"
            return f"1/{self.dst_item}"
        return ""


# ---------------------------------------------------------------------------
# 4. Corpus Index
# ---------------------------------------------------------------------------

class CorpusIndex:
    """Fast lookup tables and Reverse Trie built over data/corpus.json."""

    def __init__(self, corpus: Dict[str, Any]) -> None:
        self.corpus = corpus
        self.laws: List[Dict[str, Any]] = corpus.get("laws", [])
        self.by_pcode: Dict[str, Dict[str, Any]] = {}
        self.by_name_all: Dict[str, List[Dict[str, Any]]] = defaultdict(list)
        self.by_name_best: Dict[str, Dict[str, Any]] = {}
        self.art_map: Dict[str, Dict[str, Dict[str, Any]]] = {}       # pcode -> {art_no -> art}
        self.art_list: Dict[str, List[Dict[str, Any]]] = {}           # pcode -> [arts in order]
        self.art_idx_map: Dict[str, Dict[str, int]] = {}              # pcode -> {art_no -> first idx}
        self.rev_trie = ReverseTrie()
        self.repealed_names: Dict[str, Dict[str, Any]] = {}
        self.official_aliases: Dict[str, str] = {}                    # alias -> pcode

        self._build()

    def _law_priority(self, law: Dict[str, Any]) -> Tuple[int, int, str]:
        # Prefer inForce > repealed, 憲法/法律 > 命令, newer modified_date
        status_rank = 2 if law.get("status") == "inForce" else 0
        cat = law.get("category", "")
        cat_rank = 3 if cat == "憲法" else (2 if cat == "法律" else 1)
        mod = law.get("modified_date") or ""
        return (status_rank, cat_rank, mod)

    def _build(self) -> None:
        # Regex to strip trailing MOJ disambiguation suffixes like
        # "（新 84.08.09 制定）", "（112.12.27制定）", "（採國際財務報導準則版本）"
        paren_suffix_re = re.compile(r"[（(][^）)\n]{2,25}[）)]$")

        for law in self.laws:
            pcode = law["pcode"]
            name = law["name"].strip()
            self.by_pcode[pcode] = law
            self.by_name_all[name].append(law)
            stripped = paren_suffix_re.sub("", name).strip()
            if stripped and stripped != name and len(stripped) >= 4:
                self.by_name_all[stripped].append(law)

            arts = law.get("articles", [])
            self.art_list[pcode] = arts
            amap: Dict[str, Dict[str, Any]] = {}
            imap: Dict[str, int] = {}
            for idx, art in enumerate(arts):
                no = art["no"]
                if no not in amap:
                    amap[no] = art
                    imap[no] = idx
            self.art_map[pcode] = amap
            self.art_idx_map[pcode] = imap

        for name, candidates in self.by_name_all.items():
            best = max(candidates, key=self._law_priority)
            self.by_name_best[name] = best
            if len(name) >= 2:
                self.rev_trie.add(name, best["pcode"])
            # Track laws whose BEST version is repealed (never repealed if an active version shares name!)
            if best.get("status") == "repealed":
                self.repealed_names[name] = best

        # Official short-name & code-book aliases (中華民國刑法 -> 刑法, 民法總則 -> 民法, etc.)
        alias_targets = {
            "刑法": "中華民國刑法",
            "刑法總則": "中華民國刑法",
            "刑法分則": "中華民國刑法",
            "憲法": "中華民國憲法",
            "憲法增修條文": "中華民國憲法增修條文",
            "刑法施行法": "中華民國刑法施行法",
            "憲法訴訟法": "憲法訴訟法",
            "營業稅法": "加值型及非加值型營業稅法",
            "民法總則": "民法",
            "民法債編": "民法",
            "民法物權編": "民法",
            "民法親屬編": "民法",
            "民法繼承編": "民法",
        }
        for alias, full_name in alias_targets.items():
            if alias not in self.by_name_best and full_name in self.by_name_best:
                target_pcode = self.by_name_best[full_name]["pcode"]
                self.official_aliases[alias] = target_pcode
                self.rev_trie.add(alias, target_pcode)

        # Dynamic: if a law is named "中華民國<X>" and "<X>" isn't registered, register "<X>"
        for name, law in list(self.by_name_best.items()):
            if name.startswith("中華民國") and len(name) >= 6:
                short = name[4:]
                if short not in self.by_name_best and short not in self.official_aliases:
                    self.official_aliases[short] = law["pcode"]
                    self.rev_trie.add(short, law["pcode"])

    def extract_law_aliases(self, law: Dict[str, Any]) -> Tuple[Dict[str, str], Set[str]]:
        """
        Extract intra-statute alias definitions like 勞動基準法（以下簡稱本法）.
        Returns (aliases_to_pcode, external_alias_names).
        """
        aliases: Dict[str, str] = {}
        external_aliases: Set[str] = set()
        name = law["name"].strip()
        pcode = law["pcode"]

        # Self-references by law type
        self_markers = ("本法", "本條例", "本規則", "本辦法", "本細則", "本準則",
                        "本標準", "本規程", "本通則", "本綱要", "本憲法", "本增修條文")
        for m in self_markers:
            aliases[m] = pcode

        # Explicit （以下簡稱...） scanning across active articles
        alias_re = re.compile(r"[（(]以下(?:簡稱|稱)([^）)\s，。；、]{2,20})[）)]")
        seen_explicit: Set[str] = set()

        for art in law.get("articles", []):
            if art.get("status") != "inForce":
                continue
            content = art.get("content", "")
            if "以下" not in content:
                continue
            for m in alias_re.finditer(content):
                alias = m.group(1).strip()
                if alias in seen_explicit:
                    continue
                # Find longest known law name ending right before the opening paren
                # (also allow an intervening 第X條, e.g. "國家情報工作法第十八條（以下簡稱本法）")
                probe_end = m.start()
                m_art_pre = re.search(rf"第\s*[{CN_NUM_CHARS}]+\s*條(?:\s*之\s*[{CN_NUM_CHARS}]+)*$", content[:probe_end])
                if m_art_pre and alias in ("本法", "本條例", "本通則"):
                    probe_end = m_art_pre.start()
                match = self.rev_trie.longest_ending_at(content, probe_end)
                if match is not None:
                    start_pos, matched_name, target_pcode = match
                    if self._check_left_boundary(content, start_pos, matched_name):
                        aliases[alias] = target_pcode
                        seen_explicit.add(alias)
                        # Also bind "<Alias>施行細則" -> "<FullLaw>施行細則" if it exists in corpus
                        full_law_name = self.by_pcode[target_pcode]["name"]
                        er_law = self.by_name_best.get(full_law_name + "施行細則")
                        if er_law is not None and (alias + "施行細則") not in seen_explicit:
                            aliases[alias + "施行細則"] = er_law["pcode"]
                            seen_explicit.add(alias + "施行細則")
                        continue
                # If alias itself ends with statutory suffix (e.g. 創櫃辦法, 上櫃審查準則),
                # record it as a declared external/self-regulatory alias so we don't flag danglingLaw!
                if re.search(rf"{_LAW_SUFFIX_PAT}$", alias):
                    external_aliases.add(alias)

        # Fallback for 施行細則 / 施行法 if 本法 / 本條例 wasn't explicitly bound via 以下簡稱
        if name.endswith("施行細則") or name.endswith("施行法"):
            parent_name = name[:-4] if name.endswith("施行細則") else name[:-3]
            parent_law = self.by_name_best.get(parent_name)
            if parent_law is not None:
                if parent_name.endswith("法") and "本法" not in seen_explicit:
                    aliases["本法"] = parent_law["pcode"]
                elif parent_name.endswith("條例") and "本條例" not in seen_explicit:
                    aliases["本條例"] = parent_law["pcode"]
                elif parent_name.endswith("通則") and "本通則" not in seen_explicit:
                    aliases["本通則"] = parent_law["pcode"]

        # Fallback for administrative orders (命令): if Art 1 says "依<ParentStatute>第X條...訂定之"
        # and 本法 / 本條例 was not explicitly bound yet, bind it to that authorizing parent statute!
        if law.get("category") == "命令" and law.get("articles"):
            first_art = law["articles"][0]
            c1 = first_art.get("content", "")
            m_enab = re.search(rf"第\s*[{CN_NUM_CHARS}]+\s*條", c1)
            if m_enab:
                gm = self.rev_trie.longest_ending_at(c1, m_enab.start())
                if gm is not None and gm[2] != pcode and self._check_left_boundary(c1, gm[0], gm[1]):
                    pname = self.by_pcode[gm[2]]["name"]
                    if pname.endswith("法") and "本法" not in seen_explicit and aliases.get("本法") == pcode:
                        aliases["本法"] = gm[2]
                    elif pname.endswith("條例") and "本條例" not in seen_explicit and aliases.get("本條例") == pcode:
                        aliases["本條例"] = gm[2]

        # Inside 中華民國憲法增修條文, 本憲法 / 憲法 -> 中華民國憲法
        if name == "中華民國憲法增修條文" and "中華民國憲法" in self.by_name_best:
            const_pcode = self.by_name_best["中華民國憲法"]["pcode"]
            aliases["本憲法"] = const_pcode
            aliases["憲法"] = const_pcode

        return aliases, external_aliases

    def _check_left_boundary(self, text: str, start_pos: int, matched_name: str) -> bool:
        """Verify matched_name at start_pos is not a false suffix of an unindexed compound name."""
        if start_pos == 0:
            return True
        prev_char = text[start_pos - 1]
        if prev_char in " \t\r\n，。、；：「」『』（）()【】《》〈〉—–-":
            return True

        # Check multi-char blocked prefixes for short/sensitive law names
        if len(matched_name) <= 4 or matched_name in _SHORT_SENSITIVE_LAWS:
            prefix_win = text[max(0, start_pos - 6):start_pos]
            for bp in _BLOCKED_LEFT_PHRASES:
                if prefix_win.endswith(bp):
                    # Special case: "依中華民國刑法" -> 中華民國刑法 is already matched as 6 chars,
                    # not 刑法. If we got here with 刑法, e.g. "外國刑法" or "軍刑法" -> block!
                    return False
            if len(matched_name) <= 4 and prev_char in _INVALID_LEFT_FOR_SHORT_LAW:
                return False

        return True

    def is_historical_context(self, text: str, start_pos: int) -> bool:
        """Check if citation at start_pos is qualified by 修正前 / 廢止前 / 刪除前 / 原XX法 / 施行日期條款."""
        # Look back within the same sentence
        win_start = max(0, start_pos - 160)
        prefix = text[win_start:start_pos]
        for sep in ("。", "；", "\n"):
            idx = prefix.rfind(sep)
            if idx != -1:
                prefix = prefix[idx + 1:]

        # Effective-date clause for historical amendment (e.g. "中華民國109年12月25日修正之民法第981條...自112年1月1日施行")
        if _EFFECTIVE_DATE_CLAUSE_RE.search(prefix):
            tail_end = text.find("。", start_pos)
            if tail_end == -1:
                tail_end = min(len(text), start_pos + 220)
            sent_tail = text[start_pos:tail_end]
            if _EFFECTIVE_DATE_TAIL_RE.search(sent_tail) or "施行" in sent_tail[:120]:
                return True

        # Check shorter immediate prefix (last 55 chars of sentence) for 修正前/廢止前/原依 etc.
        short_pre = prefix[-55:]
        if _HISTORICAL_RE.search(short_pre):
            return True

        # Check immediate 1-2 chars: 原 / 舊 right before law name or 第X條
        trimmed = short_pre.rstrip(" 之")
        if trimmed.endswith(("修正前", "刪除前", "廢止前", "修正施行前", "施行前之原")):
            return True
        if trimmed.endswith("原") or trimmed.endswith("舊"):
            if len(trimmed) == 1 or trimmed[-2] in " \t，。、；：「（(依按準適用違反之為係與及或":
                return True
        return False


# ---------------------------------------------------------------------------
# 5. Citation Parser Engine
# ---------------------------------------------------------------------------

# Citation verb classification from immediate left context
_VERB_PATTERNS: List[Tuple[str, re.Pattern]] = [
    ("準用", re.compile(r"(?:準用|比照)(?:本|同|前|次|該)?[^，。；]{0,25}$")),
    ("違反", re.compile(r"(?:違反|違背|觸犯|犯)[^，。；]{0,25}$")),
    ("適用", re.compile(r"(?:適用|不適用)[^，。；]{0,25}$")),
    ("依", re.compile(r"(?:依據|依照|依|按|照)[^，。；]{0,25}$")),
]


def classify_verb(text: str, start_pos: int) -> str:
    """Classify the governing legal verb immediately preceding a citation."""
    win = text[max(0, start_pos - 35):start_pos]
    for sep in ("。", "；", "\n"):
        idx = win.rfind(sep)
        if idx != -1:
            win = win[idx + 1:]
    # Check closest verb occurrence
    best_verb = "其他"
    best_pos = -1
    for verb, pat in (
        ("準用", re.compile(r"準用")),
        ("違反", re.compile(r"違反|違背|觸犯")),
        ("適用", re.compile(r"適用")),
        ("依", re.compile(r"依據|依照|依|按")),
    ):
        for m in pat.finditer(win):
            if m.start() > best_pos:
                best_pos = m.start()
                best_verb = verb
    # Also check trailing "準用之" after citation (handled by caller if needed)
    return best_verb


# Atomic citation token regexes (non-capturing variants for composition in _FULL_SPEC_RE)
# Negative lookahead after 之<num> prevents matching 之一般/之一定/之二分之一/之三年以上 as 之1/之2/之3!
_ZHI_BAD_FOLLOW = r"(?!般|定|切|致|律|貫|併|同|體|次|半|概|步|起|直|再|旦|經|向|方|面|系|列|種|類|個|名|年|月|日|時|分|秒|元|億|萬|千|百|倍|成|折|分之|以上|以下|以內)"
_ART_NUM_NC = (
    rf"第\s*[{CN_NUM_CHARS}]+(?:-[0-9]+)?\s*條"
    rf"(?:\s*之\s*[{CN_NUM_CHARS}]+{_ZHI_BAD_FOLLOW})*"
)
_PARA_NUM_NC = rf"第\s*[{CN_NUM_CHARS}]+\s*項"
_ITEM_NUM_NC = rf"第\s*[{CN_NUM_CHARS}]+\s*款"
_SUBITEM_NUM_NC = rf"第\s*[{CN_NUM_CHARS}]+\s*目"

_REL_ART_NC = rf"前\s*[{CN_REL_COUNT_CHARS}]?\s*條|次條|本條|同條"
_REL_PARA_NC = rf"前\s*[{CN_REL_COUNT_CHARS}]?\s*項|次項|本項|同項"
_REL_ITEM_NC = rf"前\s*[{CN_REL_COUNT_CHARS}]?\s*款|次款|本款|同款"
_REL_SUBITEM_NC = rf"前\s*[{CN_REL_COUNT_CHARS}]?\s*目|次目|本目|同目"

# Optional intra-spec qualifiers allowed between 項 and 款 (e.g. 第一項但書第一款, 第二項所列第一款)
_SUB_QUAL_NC = r"(?:前段|後段|中段|但書|本文|所列|所定|所稱)?"

# Named parsing regexes for individual tokens
_ART_NUM_RE = re.compile(
    rf"第\s*(?P<art_main>[{CN_NUM_CHARS}]+(?:-[0-9]+)?)\s*條"
    rf"(?P<art_suf>(?:\s*之\s*[{CN_NUM_CHARS}]+)*)"
)
_REL_ART_RE = re.compile(rf"^(?:{_REL_ART_NC})$")
_REL_PARA_RE = re.compile(rf"^(?:{_REL_PARA_NC})$")
_REL_ITEM_RE = re.compile(rf"^(?:{_REL_ITEM_NC})$")
_REL_SUBITEM_RE = re.compile(rf"^(?:{_REL_SUBITEM_NC})$")

# Full atomic spec (article + optional para + optional item + optional subitem)
# OR (para + optional item + optional subitem)
# OR (item + optional subitem)
_FULL_SPEC_RE = re.compile(
    rf"(?:"
    rf"(?P<art_part>{_ART_NUM_NC}|{_REL_ART_NC})"
    rf"(?:\s*(?P<p_after_a>{_PARA_NUM_NC}|{_REL_PARA_NC}))?"
    rf"(?:\s*{_SUB_QUAL_NC}\s*(?P<i_after_a>{_ITEM_NUM_NC}|{_REL_ITEM_NC}))?"
    rf"(?:\s*(?P<s_after_a>{_SUBITEM_NUM_NC}|{_REL_SUBITEM_NC}))?"
    rf"|"
    rf"(?P<para_only>{_PARA_NUM_NC}|{_REL_PARA_NC})"
    rf"(?:\s*{_SUB_QUAL_NC}\s*(?P<i_after_p>{_ITEM_NUM_NC}|{_REL_ITEM_NC}))?"
    rf"(?:\s*(?P<s_after_p>{_SUBITEM_NUM_NC}|{_REL_SUBITEM_NC}))?"
    rf"|"
    rf"(?P<item_only>{_ITEM_NUM_NC})"
    rf"(?:\s*(?P<s_after_i>{_SUBITEM_NUM_NC}|{_REL_SUBITEM_NC}))?"
    rf")"
)

# Connector between chained specs: allow brief qualifiers (前段/後段/但書/各款/之...罪/規定) before 、/及/或/與/暨/至
_CHAIN_CONN_RE = re.compile(
    r"^(?:\s*(?:前段|後段|中段|但書|本文|各款|各目|規定|所定|情形|之[一-龥]{1,8})?\s*(?P<conn>、|及|或|與|暨|至)\s*)"
)

# Suffix extraction inside art_suf like "之一" or "之一之二"
_ZHI_RE = re.compile(rf"之\s*([{CN_NUM_CHARS}]+)")

# Dangling law candidate regex: strong trigger + <CandidateName><Suffix> followed by 第X條
_DANGLING_LAW_CAND_RE = re.compile(
    rf"(?P<trig>依據|依照|依|準用|適用|違反|違背|觸犯|犯|按|照|除|受|經|符合|合於)"
    rf"(?P<name>[一-龥]{{2,30}}?{_LAW_SUFFIX_PAT})"
    rf"(?=\s*第\s*[{CN_NUM_CHARS}]+\s*條)"
)

# Repealed law mention without article number (triggered by citation verb or followed by 規定/辦理/處斷)
_LAW_ONLY_TRIGGER_BEFORE = re.compile(
    r"(?:依據|依照|依|準用|適用|違反|違背|觸犯|犯|按|照|參照|比照)$"
)
_LAW_ONLY_AFTER_BLOCK = re.compile(
    r"^(?:施行細則|施行法|條例|辦法|規則|細則|準則|標準|規程|綱要|通則|增修條文|法|律|委員會|審議會|局|署|處|院|部)"
)
_LAW_ONLY_AFTER_CONFIRM = re.compile(
    r"^(?:之?規定|辦理|處罰|處斷|執行|施行|所定|所稱|之罪|之相關規定|有關規定|規定辦理|為之)"
)


def _extract_art_no_from_spec(art_text: str) -> Optional[str]:
    m = _ART_NUM_RE.fullmatch(art_text.strip())
    if not m:
        return None
    sufs = _ZHI_RE.findall(m.group("art_suf") or "")
    return parse_art_no(m.group("art_main"), sufs)


def _extract_num_from_unit(unit_text: str, unit_char: str) -> Optional[int]:
    m = re.fullmatch(rf"第\s*([{CN_NUM_CHARS}]+)\s*{unit_char}", unit_text.strip())
    if not m:
        return None
    return parse_cn_int(m.group(1))


def _extract_rel_count(rel_text: str) -> int:
    s = re.sub(r"\s+", "", rel_text)
    if len(s) == 2:
        return 1
    mid = s[1:-1]
    n = parse_cn_int(mid)
    return n if n is not None and n >= 1 else 1


def _find_paragraph_spans(art: Dict[str, Any]) -> List[Tuple[int, int, int, Optional[str]]]:
    """
    Map character spans in art['content'] to (start, end, para_num, item_num).
    Falls back cleanly if content/paragraphs don't align verbatim.
    """
    content = art.get("content", "")
    paragraphs = art.get("paragraphs", [])
    if not paragraphs or not content:
        return [(0, len(content), 1, None)]

    # Split content by lines and map each line to its paragraph (and item if any)
    spans: List[Tuple[int, int, int, Optional[str]]] = []
    pos = 0
    for p in paragraphs:
        pnum = int(p.get("num", 1))
        ptext = p.get("text", "")
        # Find ptext starting from pos
        idx = content.find(ptext[:30], pos) if ptext else pos
        if idx == -1:
            idx = pos
        p_start = idx
        # Advance across items belonging to this paragraph
        p_end = idx + len(ptext)
        items = p.get("items", [])
        if not items:
            spans.append((p_start, p_end, pnum, None))
            pos = p_end
        else:
            # First record the lead-in text of paragraph before item 1
            spans.append((p_start, p_end, pnum, None))
            cur_pos = p_end
            for it in items:
                it_num = str(it.get("num", ""))
                it_text = it.get("text", "")
                it_raw = it.get("raw", "")
                search_key = (it_text or it_raw)[:25]
                fidx = content.find(search_key, cur_pos) if search_key else cur_pos
                if fidx == -1:
                    fidx = cur_pos
                it_end = fidx + len(it_text)
                for sub in it.get("subitems", []):
                    stext = sub.get("text", "")
                    if stext:
                        sidx = content.find(stext[:20], it_end)
                        if sidx != -1:
                            it_end = max(it_end, sidx + len(stext))
                spans.append((fidx, it_end, pnum, it_num))
                cur_pos = it_end
            pos = cur_pos

    if not spans:
        return [(0, len(content), 1, None)]
    return spans


def _loc_for_offset(spans: List[Tuple[int, int, int, Optional[str]]], offset: int) -> Tuple[int, Optional[str]]:
    best_para = 1
    best_item: Optional[str] = None
    for s, e, pnum, it_num in spans:
        if s <= offset < e:
            return pnum, it_num
        if s <= offset:
            best_para = pnum
            best_item = it_num
    return best_para, best_item


class ReferenceExtractor:
    """Extracts and resolves cross-references across the entire Taiwan legal corpus."""

    _REP_SUFFIX_ANCHOR_RE = re.compile(
        r"(?:增修條文|施行細則|施行法|暫行條例|特別條例|組織通則|組織條例|組織規程|組織準則|組織法|管理條例|管理辦法|管理規則|處罰條例|條例|通則|細則|規則|辦法|準則|標準|規程|綱要|條款|戒嚴令|法|律)"
    )
    _INLINE_ALIAS_DECL_RE = re.compile(r"[（(]以下(?:簡稱|稱)[^）)\n]{1,24}[）)]$")
    _ORG_SELF_REF_RE = re.compile(r"(本(?:院|部|會|署|局|處|府|館|所|校))(組織(?:法|條例|通則|規程))$")

    def __init__(self, index: CorpusIndex) -> None:
        self.index = index
        self._range_gid = 0
        # Fast Reverse Trie of repealed law names (replaces slow 3500-branch regex!)
        self._rep_trie = ReverseTrie()
        for name, rlaw in index.repealed_names.items():
            if len(name) >= 3:
                self._rep_trie.add(name, rlaw)

    def _next_range_gid(self) -> int:
        self._range_gid += 1
        return self._range_gid

    def extract_law(self, law: Dict[str, Any]) -> List[ParsedRef]:
        """Extract all cross-references from all inForce articles of a single law."""
        if law.get("status") != "inForce":
            return []
        law_aliases, external_aliases = self.index.extract_law_aliases(law)
        # Build per-law alias reverse trie (small: just aliases defined in this law)
        alias_trie = ReverseTrie()
        for alias, target_pcode in law_aliases.items():
            alias_trie.add(alias, target_pcode)

        refs: List[ParsedRef] = []
        for art in law.get("articles", []):
            if art.get("status") != "inForce":
                continue
            refs.extend(self.extract_article(law, art, law_aliases, alias_trie, external_aliases))
        return refs

    def _resolve_parent_org_law(self, cur_law_name: str, org_suffix: str) -> Optional[str]:
        """Resolve '本府組織法' / '本院組織法' / '本會組織條例' from longest agency prefix."""
        # Try longest matching agency prefix first (e.g. 行政院公共工程委員會 before 行政院!)
        candidates: List[str] = []
        for marker in ("委員會", "總署", "總局", "研究院", "府", "院", "部", "會", "署", "局", "處", "館", "所", "校"):
            start = 0
            while True:
                idx = cur_law_name.find(marker, start)
                if idx == -1:
                    break
                candidates.append(cur_law_name[:idx + len(marker)])
                start = idx + 1
        # Sort longest agency prefix first
        candidates.sort(key=len, reverse=True)
        for agency in candidates:
            for suf in (org_suffix, "組織法" if org_suffix == "組織條例" else "組織條例"):
                tlaw = self.index.by_name_best.get(agency + suf)
                if tlaw is not None:
                    return tlaw["pcode"]
        return None

    def _resolve_law_before(
        self,
        text: str,
        pos: int,
        cur_law: Dict[str, Any],
        law_aliases: Dict[str, str],
        alias_trie: ReverseTrie,
        last_explicit_pcode: Optional[str],
        external_aliases: Optional[Set[str]] = None,
    ) -> Tuple[Optional[str], str, str, int, bool]:
        """
        Look immediately before `pos` for a law name, intra-statute alias, or 同法/本法.
        Returns (target_pcode, target_law_name, ref_kind_hint, law_start_pos, explicit_law).
        """
        p = pos
        while p > 0 and text[p - 1] in " \t":
            p -= 1

        # 0. Skip inline parenthetical alias declaration right before 第X條:
        # e.g. "訴願法（以下簡稱本法）第五十二條" -> step back to end of "訴願法"!
        m_decl = self._INLINE_ALIAS_DECL_RE.search(text[:p])
        if m_decl:
            p = m_decl.start()
            while p > 0 and text[p - 1] in " \t":
                p -= 1

        # 0b. Skip international treaties / conventions right before 第X條 (e.g. 巴黎公約第六條之三)
        if re.search(r"(?:公約|條約|協定|憲章|議定書|宣言|規約)$", text[:p]):
            return None, "", "treaty_skip", p, True

        # 1. Check 同法 / 該法 / 同條例 / 該條例 / 同辦法 / 該辦法 etc.
        m_same = re.search(r"((?:同|該)(?:法|條例|規則|辦法|細則|準則|標準|規程|通則|綱要))$", text[:p])
        if m_same:
            # If no prior explicit law in paragraph yet, scan backward in same paragraph for any named law
            target_pcode = last_explicit_pcode
            if target_pcode is None:
                # Look back in text[:m_same.start()] for a known law name (even without 第X條)
                win_lo = max(0, m_same.start() - 250)
                win_txt = text[win_lo:m_same.start()]
                for am in reversed(list(self._REP_SUFFIX_ANCHOR_RE.finditer(win_txt))):
                    gm = self.index.rev_trie.longest_ending_at(win_txt, am.end())
                    if gm is not None and gm[2] != cur_law["pcode"] and self.index._check_left_boundary(win_txt, gm[0], gm[1]):
                        target_pcode = gm[2]
                        break
            target_pcode = target_pcode or cur_law["pcode"]
            tlaw = self.index.by_pcode[target_pcode]
            kind = "inter" if target_pcode != cur_law["pcode"] else "intra"
            return target_pcode, tlaw["name"], kind, m_same.start(), True

        # 1b. Check 本府組織法 / 本院組織法 / 本會組織條例 / 本部組織法 etc.
        m_org = self._ORG_SELF_REF_RE.search(text[:p])
        if m_org:
            org_pcode = self._resolve_parent_org_law(cur_law["name"], m_org.group(2))
            if org_pcode is not None:
                tlaw = self.index.by_pcode[org_pcode]
                kind = "inter" if org_pcode != cur_law["pcode"] else "intra"
                return org_pcode, tlaw["name"], kind, m_org.start(), True
            # Even if parent organic act isn't matched by prefix, treat as dangling_law candidate
            # rather than blaming the child order's article table!
            return None, m_org.group(0), "org_self_unresolved", m_org.start(), True

        # 2. Check global ReverseTrie (official law names + official short aliases)
        g_match = self.index.rev_trie.longest_ending_at(text, p)
        # 3. Check per-law alias trie (includes 本法, 本條例, 以下簡稱XX)
        a_match = alias_trie.longest_ending_at(text, p)

        # Pick longest valid match between global trie and per-law alias trie
        best_choice = None
        if g_match is not None:
            g_start, g_name, g_pcode = g_match
            if self.index._check_left_boundary(text, g_start, g_name):
                best_choice = (len(g_name), g_start, g_name, g_pcode, "global")

        if a_match is not None:
            a_start, a_name, a_pcode = a_match
            # Self-markers (本法 etc.) don't need short-law left check, just shouldn't be inside a word like 原本法?
            # Actually 原本法 -> historical check handles 原!
            if best_choice is None or len(a_name) > best_choice[0]:
                best_choice = (len(a_name), a_start, a_name, a_pcode, "alias")

        if best_choice is not None:
            _, start_pos, matched_name, target_pcode, source = best_choice
            tlaw = self.index.by_pcode[target_pcode]
            kind = "inter" if target_pcode != cur_law["pcode"] else "intra"
            return target_pcode, tlaw["name"], kind, start_pos, True

        # 4. Check if there is an UNINDEXED law name ending at `p` (potential danglingLaw!)
        # Match RIGHTMOST strong citation trigger + clean non-clause candidate ending with statutory suffix
        win_start = max(0, p - 45)
        sub = text[win_start:p]
        m_dang = re.search(
            rf"(?:依據|依照|依|準用|適用|違反|違背|觸犯|犯|按|照|除|受|經|符合|合於)"
            rf"(?P<cand>[^，。、；：「」『』（）()\s依按從照就除於為係屬具受經由向對以將把被令使致因如若倘凡僅但惟而且又再則即乃仍亦均皆各每未無非免別另及與或暨並等]{{2,28}}{_LAW_SUFFIX_PAT})$",
            sub,
        )
        if m_dang:
            cand = m_dang.group("cand")
            if external_aliases and cand in external_aliases:
                return None, cand, "external_alias_skip", win_start + m_dang.start("cand"), True
            if self._is_plausible_dangling_law(cand):
                cand_start = win_start + m_dang.start("cand")
                return None, cand, "dangling_law", cand_start, True

        # 5. Bare intra-law reference (no law name before 第X條)
        return cur_law["pcode"], cur_law["name"], "intra", pos, False

    def _is_plausible_dangling_law(self, cand: str) -> bool:
        """Filter out generic phrases, local ordinances, foreign laws, and verb-contaminated strings."""
        if cand in _GENERIC_LAW_NAMES:
            return False
        if len(cand) < 4:
            return False
        if cand in self.index.by_name_best or cand in self.index.official_aliases:
            return False
        for pref in _LOCAL_OR_FOREIGN_PREFIXES:
            if cand.startswith(pref):
                return False
        if "自治條例" in cand or "自治規則" in cand:
            return False
        # Exclude pure generic "<X>法律" / "<X>法規"
        if cand.endswith(("法律", "法規", "法令")):
            return False
        # Strip statutory suffix before checking for clause/verb contamination
        stem = re.sub(rf"{_LAW_SUFFIX_PAT}$", "", cand)
        if len(stem) < 2:
            return False
        if any(bad in stem for bad in (
            "之", "者", "或", "前", "後", "其", "該", "各", "本", "同", "原", "舊", "新",
            "他", "別", "另", "依", "按", "照", "經", "受", "由", "向", "為", "係", "屬",
            "免", "得", "應", "須", "所", "於", "以", "將", "把", "被",
            "修正", "廢止", "刪除", "施行", "公布", "規定", "條", "項", "款", "目",
        )):
            return False
        return True

    def _resolve_relative_art(
        self, cur_pcode: str, cur_art_no: str, rel_text: str
    ) -> List[Tuple[Optional[str], str]]:
        """
        Resolve 前條 / 次條 / 前二條 / 本條 / 同條 relative to cur_art_no.
        Returns list of (resolved_art_no_or_None, relative_label).
        """
        s = re.sub(r"\s+", "", rel_text)
        if s in ("本條", "同條"):
            return [(cur_art_no, s)]
        arts = self.index.art_list.get(cur_pcode, [])
        idx = self.index.art_idx_map.get(cur_pcode, {}).get(cur_art_no)
        if idx is None:
            return [(None, s)]

        if s == "次條":
            if idx + 1 < len(arts):
                return [(arts[idx + 1]["no"], s)]
            return [(None, s)]

        if s.startswith("前"):
            cnt = _extract_rel_count(s)
            if idx < cnt:
                return [(None, s)]
            return [(arts[idx - k]["no"], s) for k in range(cnt, 0, -1)]

        return [(None, s)]

    def _expand_art_range(
        self, target_pcode: Optional[str], start_art: str, end_art: str
    ) -> List[Tuple[str, bool]]:
        """
        Expand an article range start_art..end_art.
        Returns list of (art_no, is_endpoint).
        If target_pcode exists and both endpoints are found in order, include endpoints + active articles in between.
        Always includes start_art and end_art as endpoints so missing/deleted endpoints are caught!
        """
        if start_art == end_art:
            return [(start_art, True)]
        if target_pcode is None or target_pcode not in self.index.art_list:
            return [(start_art, True), (end_art, True)]

        imap = self.index.art_idx_map[target_pcode]
        arts = self.index.art_list[target_pcode]
        i1 = imap.get(start_art)
        i2 = imap.get(end_art)
        if i1 is None or i2 is None or i1 >= i2:
            # Return endpoints so auditor catches dangling/inverted endpoints
            return [(start_art, True), (end_art, True)]

        out: List[Tuple[str, bool]] = [(start_art, True)]
        for k in range(i1 + 1, i2):
            # Only emit active intermediate articles (deleted articles inside a range are normal)
            if arts[k].get("status") == "inForce":
                out.append((arts[k]["no"], False))
        out.append((end_art, True))
        return out

    def extract_article(
        self,
        law: Dict[str, Any],
        art: Dict[str, Any],
        law_aliases: Dict[str, str],
        alias_trie: ReverseTrie,
        external_aliases: Optional[Set[str]] = None,
    ) -> List[ParsedRef]:
        content = art.get("content", "")
        if not content:
            return []

        pcode = law["pcode"]
        law_name = law["name"]
        law_cat = law.get("category", "")
        art_no = art["no"]
        para_spans = _find_paragraph_spans(art)

        refs: List[ParsedRef] = []
        covered_spans: List[Tuple[int, int]] = []

        # Track anaphoric state per paragraph AND per sentence (reset on 。；\n)
        last_explicit_pcode_by_para: Dict[int, str] = {}
        had_para_mention_by_para: Dict[int, bool] = defaultdict(bool)
        last_cited_art_in_para: Dict[int, Tuple[Optional[str], str, Optional[str]]] = {}
        last_explicit_law_in_sent: Optional[Tuple[str, int]] = None   # (pcode, offset)
        last_cited_art_in_sent: Optional[Tuple[Optional[str], str, str, int]] = None  # (pcode, law, art, offset)

        # Parent statute fallback for XXX施行法 and XXX施行細則
        parent_statute_pcode: Optional[str] = None
        if law_name.endswith("施行細則"):
            plaw = self.index.by_name_best.get(law_name[:-4])
            if plaw is not None:
                parent_statute_pcode = plaw["pcode"]
        elif law_name.endswith("施行法"):
            plaw = self.index.by_name_best.get(law_name[:-3])
            if plaw is not None:
                parent_statute_pcode = plaw["pcode"]

        def _same_sentence(prev_off: int, cur_off: int) -> bool:
            seg = content[prev_off:cur_off]
            return not any(c in seg for c in ("。", "；", "\n"))

        # Detect law explicitly named in paragraph lead-in (for lists like 陸海空軍刑法 Art 76: "犯刑法下列之罪者：\n一、...第一百零九條")
        para_lead_law: Dict[int, str] = {}
        for cp in art.get("paragraphs", []):
            pt = cp.get("text") or ""
            if pt:
                for am in reversed(list(self._REP_SUFFIX_ANCHOR_RE.finditer(pt))):
                    gm = self.index.rev_trie.longest_ending_at(pt, am.end())
                    if gm is not None and gm[2] != pcode and self.index._check_left_boundary(pt, gm[0], gm[1]):
                        para_lead_law[int(cp.get("num", 1))] = gm[2]
                        break

        pos = 0
        n = len(content)
        while pos < n:
            m = _FULL_SPEC_RE.search(content, pos)
            if m is None:
                break

            match_start = m.start()
            match_end = m.end()
            src_para, src_item = _loc_for_offset(para_spans, match_start)

            # Determine if this match starts a chain of specs
            has_art = m.group("art_part") is not None
            has_para_only = m.group("para_only") is not None
            has_item_only = m.group("item_only") is not None

            # Determine governing law for the start of this chain
            last_exp = last_explicit_pcode_by_para.get(src_para)
            is_exp_law = False
            if has_art:
                art_text = m.group("art_part").strip()
                is_rel_art = _REL_ART_RE.match(art_text) is not None
                if is_rel_art:
                    if art_text == "同條" and src_para in last_cited_art_in_para:
                        cur_dst_pcode, cur_dst_law, _ = last_cited_art_in_para[src_para]
                        cur_ref_kind = "inter" if cur_dst_pcode != pcode else "relative"
                        chain_start = match_start
                    else:
                        cur_dst_pcode = pcode
                        cur_dst_law = law_name
                        cur_ref_kind = "relative"
                        chain_start = match_start
                else:
                    cur_dst_pcode, cur_dst_law, cur_ref_kind, chain_start, is_exp_law = (
                        self._resolve_law_before(
                            content, match_start, law, law_aliases, alias_trie, last_exp, external_aliases
                        )
                    )
                    if cur_ref_kind in ("org_self_unresolved", "treaty_skip", "external_alias_skip"):
                        # Skip unresolved agency organic-act shorthand, treaties, or declared external self-reg rules
                        pos = match_end
                        continue
                    if is_exp_law and cur_dst_pcode is not None:
                        last_explicit_pcode_by_para[src_para] = cur_dst_pcode
                        last_explicit_law_in_sent = (cur_dst_pcode, match_start)
                    elif not is_exp_law:
                        # Anaphoric sentence-level carry-over for bare 第X條 (and 第X條第N項/第M款):
                        # e.g. "刑法第一百條之預備內亂罪、第一百零一條..." OR
                        #      "民法第三十三條...事件、第五十一條第三項..." (where cur_law Art 51 lacks para 3!)
                        ano_probe = _extract_art_no_from_spec(art_text)
                        p_probe_a = (
                            _extract_num_from_unit(m.group("p_after_a"), "項")
                            if m.group("p_after_a") and not _REL_PARA_RE.match(m.group("p_after_a").strip())
                            else None
                        )
                        i_probe_a = (
                            _extract_num_from_unit(m.group("i_after_a"), "款")
                            if m.group("i_after_a") and not _REL_ITEM_RE.match(m.group("i_after_a").strip())
                            else None
                        )
                        if ano_probe:
                            cur_a = self.index.art_map.get(pcode, {}).get(ano_probe)
                            cur_fails = (
                                cur_a is None
                                or (p_probe_a is not None and p_probe_a > len(cur_a.get("paragraphs", [])))
                                or (
                                    i_probe_a is not None
                                    and not any(
                                        any(str(it.get("num")) == str(i_probe_a) for it in cp.get("items", []))
                                        for cp in cur_a.get("paragraphs", [])
                                    )
                                )
                            )
                            if cur_fails:
                                # Candidate 1: last explicit law cited earlier in same sentence
                                cand_pcodes: List[str] = []
                                if (
                                    last_explicit_law_in_sent is not None
                                    and _same_sentence(last_explicit_law_in_sent[1], match_start)
                                ):
                                    cand_pcodes.append(last_explicit_law_in_sent[0])
                                # Candidate 2: any law name mentioned (even without 第X條) earlier in same sentence
                                sent_lo = max(
                                    content.rfind("。", 0, match_start),
                                    content.rfind("；", 0, match_start),
                                    content.rfind("\n", 0, match_start),
                                ) + 1
                                sent_pre = content[sent_lo:match_start]
                                for am in reversed(list(self._REP_SUFFIX_ANCHOR_RE.finditer(sent_pre))):
                                    gm = self.index.rev_trie.longest_ending_at(sent_pre, am.end())
                                    if gm is not None and gm[2] != pcode and gm[2] not in cand_pcodes and self.index._check_left_boundary(sent_pre, gm[0], gm[1]):
                                        cand_pcodes.append(gm[2])
                                        break
                                # Candidate 3: law explicitly named in current paragraph's lead-in text
                                if src_para in para_lead_law and para_lead_law[src_para] not in cand_pcodes:
                                    cand_pcodes.append(para_lead_law[src_para])
                                # Candidate 4: parent statute for XXX施行法
                                if parent_statute_pcode is not None and parent_statute_pcode not in cand_pcodes:
                                    cand_pcodes.append(parent_statute_pcode)
                                for cpcode in cand_pcodes:
                                    ca = self.index.art_map.get(cpcode, {}).get(ano_probe)
                                    if ca is None:
                                        continue
                                    if p_probe_a is not None and p_probe_a > len(ca.get("paragraphs", [])):
                                        continue
                                    if i_probe_a is not None and not any(
                                        any(str(it.get("num")) == str(i_probe_a) for it in cp.get("items", []))
                                        for cp in ca.get("paragraphs", [])
                                    ):
                                        continue
                                    cur_dst_pcode = cpcode
                                    cur_dst_law = self.index.by_pcode[cpcode]["name"]
                                    cur_ref_kind = "inter" if cpcode != pcode else "intra"
                                    last_explicit_law_in_sent = (cpcode, match_start)
                                    break
            else:
                # Para-only or item-only start!
                # Check if a known law name immediately precedes 第N項 (e.g. 動員戡亂時期臨時條款第十項)!
                is_rel_p = has_para_only and (_REL_PARA_RE.match(m.group("para_only").strip()) is not None)
                if has_para_only and not is_rel_p:
                    g_pre = self.index.rev_trie.longest_ending_at(content, match_start)
                    if g_pre is not None and self.index._check_left_boundary(content, g_pre[0], g_pre[1]):
                        # Law directly structured by 項 (like 動員戡亂時期臨時條款第十項)
                        tlaw = self.index.by_pcode[g_pre[2]]
                        is_hist_p = self.index.is_historical_context(content, g_pre[0])
                        q_p = content[max(0, g_pre[0] - 6):min(n, match_end + 6)].strip()
                        self._emit_ref(
                            refs, law, art, src_para, src_item,
                            tlaw["pcode"], tlaw["name"], None, None, None, None,
                            "law_only", classify_verb(content, g_pre[0]), q_p, is_hist_p,
                            span=(g_pre[0], match_end),
                        )
                        covered_spans.append((g_pre[0], match_end))
                        pos = match_end
                        continue
                cur_dst_pcode = pcode
                cur_dst_law = law_name
                cur_ref_kind = "relative" if is_rel_p else "intra"
                chain_start = match_start

            is_hist = self.index.is_historical_context(content, chain_start)
            verb = classify_verb(content, chain_start)

            # Parse chain of specs separated by 、/及/或/與/暨/至
            chain_items: List[Tuple[Optional[str], re.Match]] = [(None, m)]
            scan_pos = match_end
            while scan_pos < n:
                cm = _CHAIN_CONN_RE.match(content[scan_pos:])
                if not cm:
                    break
                conn = cm.group("conn")
                next_pos = scan_pos + cm.end()
                nm = _FULL_SPEC_RE.match(content, next_pos)
                if nm is None:
                    break
                # NEVER chain relative 前項/次項/前條/次條 onto a DIFFERENT cited law/article!
                # (e.g., "憲法第九十七條第二項及前項" -> 前項 is current article's para, NOT 憲法 Art 97!)
                nm_para_only = nm.group("para_only")
                nm_art_part = nm.group("art_part")
                if nm_para_only and _REL_PARA_RE.match(nm_para_only.strip()):
                    if cur_dst_pcode != pcode or has_art:
                        break
                if nm_art_part and _REL_ART_RE.match(nm_art_part.strip()):
                    rel_a_s = re.sub(r"\s+", "", nm_art_part)
                    if rel_a_s != "同條" and cur_dst_pcode != pcode:
                        break
                chain_items.append((conn, nm))
                scan_pos = nm.end()

            chain_end = scan_pos
            covered_spans.append((chain_start, chain_end))

            # Check trailing "準用之" right after chain if verb was "其他"
            if verb == "其他":
                after_win = content[chain_end:min(n, chain_end + 15)]
                if "準用" in after_win:
                    verb = "準用"

            # Walk the chain maintaining hierarchical state (dst_pcode, dst_art, dst_para)
            state_pcode = cur_dst_pcode
            state_law = cur_dst_law
            state_art: Optional[str] = art_no if not has_art else None
            state_para: Optional[int] = None
            state_item: Optional[str] = None
            state_ref_kind = cur_ref_kind

            # Anaphoric sentence-level carry-over for bare 第N項 / 第M款 when current article lacks it
            # e.g. "除第六十八條第一項規定交付郵政機關或依第二項之規定辦理者外" -> 第二項 belongs to 第六十八條!
            if (
                not has_art
                and last_cited_art_in_sent is not None
                and _same_sentence(last_cited_art_in_sent[3], match_start)
            ):
                lp, ll, la, _ = last_cited_art_in_sent
                if lp is not None and la is not None and (lp != pcode or la != art_no):
                    target_a = self.index.art_map.get(lp, {}).get(la)
                    if target_a is not None and target_a.get("status") == "inForce":
                        if has_para_only and not (_REL_PARA_RE.match(m.group("para_only").strip())):
                            p_probe = _extract_num_from_unit(m.group("para_only"), "項")
                            cur_n_p = len(art.get("paragraphs", []))
                            tgt_n_p = len(target_a.get("paragraphs", []))
                            if p_probe is not None and p_probe > cur_n_p and p_probe <= tgt_n_p:
                                state_pcode, state_law, state_art = lp, ll, la
                                state_ref_kind = "inter" if lp != pcode else "intra"
                        elif has_item_only:
                            i_probe = _extract_num_from_unit(m.group("item_only"), "款")
                            if i_probe is not None:
                                i_str = str(i_probe)
                                cur_has = any(
                                    any(str(it.get("num")) == i_str for it in cp.get("items", []))
                                    for cp in art.get("paragraphs", [])
                                )
                                tgt_has = any(
                                    any(str(it.get("num")) == i_str for it in tp.get("items", []))
                                    for tp in target_a.get("paragraphs", [])
                                )
                                if not cur_has and tgt_has:
                                    state_pcode, state_law, state_art = lp, ll, la
                                    state_ref_kind = "inter" if lp != pcode else "intra"

            # Anaphoric paragraph-level fallback for bare 第M款 when current article has ZERO items
            # e.g. "違反第五十六條第一款規定者...。違反第二款規定者..." -> 第二款 belongs to 第五十六條!
            if (
                not has_art
                and not has_para_only
                and has_item_only
                and state_pcode == pcode
                and state_art == art_no
                and src_para in last_cited_art_in_para
            ):
                lp, ll, la = last_cited_art_in_para[src_para]
                if lp is not None and la is not None and (lp != pcode or la != art_no):
                    cur_has_any_items = any(bool(cp.get("items")) for cp in art.get("paragraphs", []))
                    i_probe = _extract_num_from_unit(m.group("item_only"), "款")
                    if not cur_has_any_items and i_probe is not None:
                        target_a = self.index.art_map.get(lp, {}).get(la)
                        if target_a is not None and any(
                            any(str(it.get("num")) == str(i_probe) for it in tp.get("items", []))
                            for tp in target_a.get("paragraphs", [])
                        ):
                            state_pcode, state_law, state_art = lp, ll, la
                            state_ref_kind = "inter" if lp != pcode else "intra"

            # Chain-level anaphoric check: if bare-article chain stayed on cur_law because first art existed
            # in BOTH cur_law and last_explicit_law_in_sent (e.g., 刑事訴訟法 Art 481 citing 刑法 Art 98 paras 2,3;
            # 非訟事件法 Art 59 citing 民法 Art 51 para 3), switch chain to last_explicit_law_in_sent if it
            # resolves a later token that fails on cur_law!
            if (
                has_art
                and not is_exp_law
                and state_pcode == pcode
                and len(chain_items) >= 2
            ):
                alt_pcodes: List[str] = []
                if last_explicit_law_in_sent is not None and _same_sentence(last_explicit_law_in_sent[1], match_start):
                    alt_pcodes.append(last_explicit_law_in_sent[0])
                if src_para in para_lead_law and para_lead_law[src_para] not in alt_pcodes:
                    alt_pcodes.append(para_lead_law[src_para])
                if alt_pcodes:
                    # Probe whether any token in chain fails on pcode while succeeding on alt_pcode
                    cur_chain_ok = True
                    probe_art = _extract_art_no_from_spec(m.group("art_part").strip())
                    for _, ctok in chain_items:
                        ca_txt = ctok.group("art_part")
                        if ca_txt and not _REL_ART_RE.match(ca_txt.strip()):
                            probe_art = _extract_art_no_from_spec(ca_txt)
                        cp_txt = ctok.group("p_after_a") or ctok.group("para_only")
                        if probe_art is None:
                            continue
                        cur_a_obj = self.index.art_map.get(pcode, {}).get(probe_art)
                        if cur_a_obj is None:
                            cur_chain_ok = False
                            break
                        if cp_txt and not _REL_PARA_RE.match(cp_txt.strip()):
                            cp_n = _extract_num_from_unit(cp_txt, "項")
                            if cp_n is not None and cp_n > len(cur_a_obj.get("paragraphs", [])):
                                cur_chain_ok = False
                                break
                    if not cur_chain_ok:
                        for ap in alt_pcodes:
                            alt_ok = True
                            probe_art = _extract_art_no_from_spec(m.group("art_part").strip())
                            for _, ctok in chain_items:
                                ca_txt = ctok.group("art_part")
                                if ca_txt and not _REL_ART_RE.match(ca_txt.strip()):
                                    probe_art = _extract_art_no_from_spec(ca_txt)
                                cp_txt = ctok.group("p_after_a") or ctok.group("para_only")
                                if probe_art is None:
                                    continue
                                alt_a_obj = self.index.art_map.get(ap, {}).get(probe_art)
                                if alt_a_obj is None:
                                    alt_ok = False
                                    break
                                if cp_txt and not _REL_PARA_RE.match(cp_txt.strip()):
                                    cp_n = _extract_num_from_unit(cp_txt, "項")
                                    if cp_n is not None and cp_n > len(alt_a_obj.get("paragraphs", [])):
                                        alt_ok = False
                                        break
                            if alt_ok:
                                state_pcode = ap
                                state_law = self.index.by_pcode[ap]["name"]
                                state_ref_kind = "inter" if ap != pcode else "intra"
                                break

            prev_emitted_art: Optional[str] = None
            prev_emitted_para: Optional[int] = None
            prev_emitted_item: Optional[int] = None

            for idx_in_chain, (conn, tok) in enumerate(chain_items):
                t_start = tok.start()
                t_end = tok.end()
                q_start = chain_start if idx_in_chain == 0 else t_start
                quote = content[max(0, q_start - 4):min(n, t_end + 4)].strip()
                # Cleaner quote starting at citation verb/law if first in chain
                if idx_in_chain == 0:
                    q_lo = max(0, chain_start - 6)
                    for sep in ("。", "，", "；", "\n"):
                        si = content.rfind(sep, q_lo, chain_start)
                        if si != -1:
                            q_lo = si + 1
                            break
                    quote = content[q_lo:min(n, chain_end + 4)].strip()

                t_art_part = tok.group("art_part")
                t_para_part = tok.group("p_after_a") or tok.group("para_only")
                t_item_part = tok.group("i_after_a") or tok.group("i_after_p") or tok.group("item_only")
                t_sub_part = tok.group("s_after_a") or tok.group("s_after_p") or tok.group("s_after_i")

                # Re-check historical context if later in chain (rare, e.g. "及修正前第X條")
                # Also mark "第X條第Y項之刪除" (effective-date record of deletion) as historical!
                after_tok = content[t_end:min(n, t_end + 8)]
                tok_hist = (
                    is_hist
                    or after_tok.startswith("之刪除")
                    or (idx_in_chain > 0 and self.index.is_historical_context(content, t_start))
                )

                # Resolve article(s) for this token
                resolved_arts: List[Tuple[Optional[str], Optional[str], bool]] = []
                # Tuple: (art_no, rel_expr, explicit_self_art)
                if t_art_part is not None:
                    # Reset lower levels when a new article is specified
                    state_para = None
                    state_item = None
                    if _REL_ART_RE.match(t_art_part.strip()) is not None:
                        rel_s = re.sub(r"\s+", "", t_art_part)
                        if rel_s == "同條" and src_para in last_cited_art_in_para:
                            lp, ll, la = last_cited_art_in_para[src_para]
                            state_pcode, state_law = lp, ll
                            resolved_arts = [(la, "同條", False)]
                        else:
                            for ra, rlabel in self._resolve_relative_art(pcode, art_no, rel_s):
                                resolved_arts.append((ra, rlabel, False))
                    else:
                        ano = _extract_art_no_from_spec(t_art_part)
                        if ano is not None:
                            is_exp_self = (state_pcode == pcode and ano == art_no)
                            resolved_arts = [(ano, None, is_exp_self)]
                else:
                    # Inherit current state_art (which is art_no for bare 第N項 / 第M款)
                    resolved_arts = [(state_art, None, False)]

                # Resolve paragraph(s) for this token
                resolved_paras: List[Tuple[Optional[int], Optional[str], bool]] = []
                # Tuple: (para_num, rel_expr, had_prior_para_mention)
                had_prior_p = had_para_mention_by_para[src_para]
                if t_para_part is not None:
                    state_item = None
                    if _REL_PARA_RE.match(t_para_part.strip()) is not None:
                        rel_p = re.sub(r"\s+", "", t_para_part)
                        if rel_p in ("本項", "同項"):
                            resolved_paras = [(src_para, rel_p, had_prior_p)]
                        elif rel_p == "次項":
                            resolved_paras = [(src_para + 1, "次項", had_prior_p)]
                        elif rel_p.startswith("前"):
                            cnt = _extract_rel_count(rel_p)
                            # Always emit targets even if <= 0 so auditor catches 前項 in para 1!
                            for k in range(cnt, 0, -1):
                                resolved_paras.append((src_para - k, rel_p, had_prior_p))
                    else:
                        pnum = _extract_num_from_unit(t_para_part, "項")
                        if pnum is not None:
                            resolved_paras = [(pnum, None, had_prior_p)]
                            had_para_mention_by_para[src_para] = True
                else:
                    resolved_paras = [(state_para, None, had_prior_p)]

                # Resolve item for this token
                resolved_item: Optional[str] = None
                rel_item_expr: Optional[str] = None
                if t_item_part is not None:
                    if _REL_ITEM_RE.match(t_item_part.strip()) is not None:
                        rel_item_expr = re.sub(r"\s+", "", t_item_part)
                        # Only resolve relative item if inside an item
                        if src_item is not None and src_item.isdigit():
                            cur_it_i = int(src_item)
                            if rel_item_expr in ("本款", "同款"):
                                resolved_item = src_item
                            elif rel_item_expr == "次款":
                                resolved_item = str(cur_it_i + 1)
                            elif rel_item_expr.startswith("前"):
                                cnt = _extract_rel_count(rel_item_expr)
                                resolved_item = str(cur_it_i - cnt)
                        else:
                            # Cannot safely determine current item; skip relative item
                            resolved_item = None
                    else:
                        inum = _extract_num_from_unit(t_item_part, "款")
                        if inum is not None:
                            resolved_item = str(inum)
                else:
                    resolved_item = state_item if (t_art_part is None and t_para_part is None) else None

                # Resolve subitem for this token
                resolved_subitem: Optional[str] = None
                if t_sub_part is not None and _REL_SUBITEM_RE.match(t_sub_part.strip()) is None:
                    snum = _extract_num_from_unit(t_sub_part, "目")
                    if snum is not None:
                        resolved_subitem = str(snum)

                # Handle ranges ("至")
                if conn == "至":
                    gid = self._next_range_gid()
                    # Case 1: Article range (e.g. 第十條至第十五條)
                    if (
                        t_art_part is not None
                        and prev_emitted_art is not None
                        and resolved_arts
                        and resolved_arts[0][0] is not None
                    ):
                        end_a = resolved_arts[0][0]
                        # Mark previous ref as range endpoint
                        if refs:
                            refs[-1].is_range = True
                            refs[-1].is_range_endpoint = True
                            refs[-1].range_group_id = gid
                        expanded = self._expand_art_range(state_pcode, prev_emitted_art, end_a)
                        # Skip index 0 (already emitted as prev_emitted_art)
                        for ea, is_ep in expanded[1:]:
                            self._emit_ref(
                                refs, law, art, src_para, src_item,
                                state_pcode, state_law, ea,
                                resolved_paras[0][0] if is_ep else None,
                                resolved_item if is_ep else None,
                                resolved_subitem if is_ep else None,
                                state_ref_kind, verb, quote, tok_hist,
                                is_range=True, is_range_endpoint=is_ep, range_group_id=gid,
                                span=(chain_start, chain_end),
                            )
                        state_art = end_a
                        prev_emitted_art = end_a
                        continue

                    # Case 2: Paragraph range (e.g. 第一項至第三項)
                    if (
                        t_art_part is None
                        and t_para_part is not None
                        and prev_emitted_para is not None
                        and resolved_paras
                        and resolved_paras[0][0] is not None
                    ):
                        end_p = resolved_paras[0][0]
                        if refs:
                            refs[-1].is_range = True
                            refs[-1].is_range_endpoint = True
                            refs[-1].range_group_id = gid
                        if prev_emitted_para < end_p and (end_p - prev_emitted_para) <= 50:
                            for ep_num in range(prev_emitted_para + 1, end_p + 1):
                                is_ep = (ep_num == end_p)
                                self._emit_ref(
                                    refs, law, art, src_para, src_item,
                                    state_pcode, state_law, state_art, ep_num,
                                    resolved_item if is_ep else None,
                                    resolved_subitem if is_ep else None,
                                    state_ref_kind, verb, quote, tok_hist,
                                    is_range=True, is_range_endpoint=is_ep, range_group_id=gid,
                                    span=(chain_start, chain_end),
                                )
                        else:
                            # Inverted or huge range: still emit end_p as endpoint
                            self._emit_ref(
                                refs, law, art, src_para, src_item,
                                state_pcode, state_law, state_art, end_p,
                                resolved_item, resolved_subitem,
                                state_ref_kind, verb, quote, tok_hist,
                                is_range=True, is_range_endpoint=True, range_group_id=gid,
                                span=(chain_start, chain_end),
                            )
                        state_para = end_p
                        prev_emitted_para = end_p
                        continue

                    # Case 3: Item range (e.g. 第一款至第五款)
                    if (
                        t_art_part is None
                        and t_para_part is None
                        and t_item_part is not None
                        and prev_emitted_item is not None
                        and resolved_item is not None
                        and resolved_item.isdigit()
                    ):
                        end_i = int(resolved_item)
                        if refs:
                            refs[-1].is_range = True
                            refs[-1].is_range_endpoint = True
                            refs[-1].range_group_id = gid
                        if prev_emitted_item < end_i and (end_i - prev_emitted_item) <= 100:
                            for ei_num in range(prev_emitted_item + 1, end_i + 1):
                                is_ep = (ei_num == end_i)
                                self._emit_ref(
                                    refs, law, art, src_para, src_item,
                                    state_pcode, state_law, state_art, state_para,
                                    str(ei_num), resolved_subitem if is_ep else None,
                                    state_ref_kind, verb, quote, tok_hist,
                                    is_range=True, is_range_endpoint=is_ep, range_group_id=gid,
                                    span=(chain_start, chain_end),
                                )
                        else:
                            self._emit_ref(
                                refs, law, art, src_para, src_item,
                                state_pcode, state_law, state_art, state_para,
                                str(end_i), resolved_subitem,
                                state_ref_kind, verb, quote, tok_hist,
                                is_range=True, is_range_endpoint=True, range_group_id=gid,
                                span=(chain_start, chain_end),
                            )
                        state_item = str(end_i)
                        prev_emitted_item = end_i
                        continue

                # Standard (non-range) emission
                for ra, rel_art_expr, exp_self in resolved_arts:
                    for rp, rel_para_expr, had_p in resolved_paras:
                        rel_expr = rel_art_expr or rel_para_expr or rel_item_expr
                        rkind = state_ref_kind
                        if rel_expr and state_pcode == pcode:
                            rkind = "relative"
                        self._emit_ref(
                            refs, law, art, src_para, src_item,
                            state_pcode, state_law, ra, rp,
                            resolved_item, resolved_subitem,
                            rkind, verb, quote, tok_hist,
                            relative_expr=rel_expr,
                            explicit_self_art=exp_self,
                            had_prior_para_mention=had_p,
                            span=(chain_start, chain_end),
                        )
                        if ra is not None:
                            state_art = ra
                            prev_emitted_art = ra
                            last_cited_art_in_para[src_para] = (state_pcode, state_law, ra)
                            last_cited_art_in_sent = (state_pcode, state_law, ra, t_end)
                        if rp is not None:
                            state_para = rp
                            prev_emitted_para = rp
                        if resolved_item is not None and resolved_item.isdigit():
                            state_item = resolved_item
                            prev_emitted_item = int(resolved_item)

            pos = chain_end

        # Second pass: fast suffix-anchored Reverse Trie check for law-only citations to REPEALED laws
        seen_rep_spans: Set[Tuple[int, int]] = set()
        for am in self._REP_SUFFIX_ANCHOR_RE.finditer(content):
            r_end = am.end()
            # Ensure it's not a substring of a longer law name or agency name
            if _LAW_ONLY_AFTER_BLOCK.match(content[r_end:]):
                continue
            rm = self._rep_trie.longest_ending_at(content, r_end)
            if rm is None:
                continue
            r_start, rep_name, rep_law = rm
            if (r_start, r_end) in seen_rep_spans:
                continue
            seen_rep_spans.add((r_start, r_end))
            # Skip if already part of an article-level citation span
            if any(cs <= r_start and r_end <= ce for cs, ce in covered_spans):
                continue
            # Ensure a longer law name (possibly active!) doesn't end at r_end
            g_match = self.index.rev_trie.longest_ending_at(content, r_end)
            if g_match is not None and len(g_match[1]) > len(rep_name):
                continue
            if not self.index._check_left_boundary(content, r_start, rep_name):
                continue
            # Require either citation verb before OR statutory confirmation after
            before_win = content[max(0, r_start - 8):r_start]
            after_win = content[r_end:min(n, r_end + 12)]
            if not (_LAW_ONLY_TRIGGER_BEFORE.search(before_win) or _LAW_ONLY_AFTER_CONFIRM.match(after_win)):
                continue
            # Exclude historical remedy statutes or historical qualifiers
            is_hist = self.index.is_historical_context(content, r_start)
            if any(kw in law_name for kw in _HISTORICAL_REMEDY_LAW_KEYWORDS):
                is_hist = True
            src_para, src_item = _loc_for_offset(para_spans, r_start)
            quote = content[max(0, r_start - 8):min(n, r_end + 10)].strip()
            verb = classify_verb(content, r_start)
            refs.append(
                ParsedRef(
                    src_pcode=pcode,
                    src_law=law_name,
                    src_category=law_cat,
                    src_art=art_no,
                    src_para=src_para,
                    src_item=src_item,
                    dst_pcode=rep_law["pcode"],
                    dst_law=rep_law["name"],
                    dst_category=rep_law.get("category", ""),
                    dst_law_status="repealed",
                    dst_art=None,
                    dst_para=None,
                    dst_item=None,
                    dst_subitem=None,
                    ref_kind="law_only",
                    verb=verb,
                    quote=quote,
                    is_historical=is_hist,
                    span=(r_start, r_end),
                )
            )

        return refs

    def _emit_ref(
        self,
        refs: List[ParsedRef],
        law: Dict[str, Any],
        art: Dict[str, Any],
        src_para: int,
        src_item: Optional[str],
        dst_pcode: Optional[str],
        dst_law: str,
        dst_art: Optional[str],
        dst_para: Optional[int],
        dst_item: Optional[str],
        dst_subitem: Optional[str],
        ref_kind: str,
        verb: str,
        quote: str,
        is_historical: bool,
        is_range: bool = False,
        is_range_endpoint: bool = False,
        range_group_id: Optional[int] = None,
        relative_expr: Optional[str] = None,
        explicit_self_art: bool = False,
        had_prior_para_mention: bool = False,
        span: Tuple[int, int] = (0, 0),
    ) -> None:
        if dst_pcode is not None and dst_pcode in self.index.by_pcode:
            tlaw = self.index.by_pcode[dst_pcode]
            dst_cat = tlaw.get("category", "")
            dst_status = tlaw.get("status", "inForce")
        else:
            dst_cat = ""
            dst_status = "missing"

        # Mark historical remedy laws when citing repealed laws
        if dst_status == "repealed" and any(kw in law["name"] for kw in _HISTORICAL_REMEDY_LAW_KEYWORDS):
            is_historical = True

        refs.append(
            ParsedRef(
                src_pcode=law["pcode"],
                src_law=law["name"],
                src_category=law.get("category", ""),
                src_art=art["no"],
                src_para=src_para,
                src_item=src_item,
                dst_pcode=dst_pcode,
                dst_law=dst_law,
                dst_category=dst_cat,
                dst_law_status=dst_status,
                dst_art=dst_art,
                dst_para=dst_para,
                dst_item=dst_item,
                dst_subitem=dst_subitem,
                ref_kind=ref_kind,
                verb=verb,
                quote=quote,
                is_historical=is_historical,
                is_range=is_range,
                is_range_endpoint=is_range_endpoint,
                range_group_id=range_group_id,
                relative_expr=relative_expr,
                explicit_self_art=explicit_self_art,
                had_prior_para_mention=had_prior_para_mention,
                span=span,
            )
        )


# ---------------------------------------------------------------------------
# 6. Verification & Resolution Helper
# ---------------------------------------------------------------------------

def _is_deleted_text(text: str) -> bool:
    t = re.sub(r"\s+", "", text or "")
    return t in ("（刪除）", "(刪除)", "刪除", "（已刪除）", "(已刪除)")


def resolve_ref_status(index: CorpusIndex, ref: ParsedRef) -> Tuple[str, str]:
    """
    Verify a ParsedRef against CorpusIndex.
    Returns (outcome, resolved_dst_sub) where outcome is one of:
      "ok" | "danglingLaw" | "refToRepealed" | "danglingArticle" |
      "refToDeleted" | "danglingParagraph" | "danglingItem" | "invalidRelative"
    """
    if ref.dst_pcode is None or ref.dst_law_status == "missing":
        return "danglingLaw", ""
    if ref.dst_law_status == "repealed":
        return "refToRepealed", ""
    if ref.dst_art is None:
        if ref.relative_expr in ("前條", "次條") or (ref.relative_expr and ref.relative_expr.startswith("前") and ref.relative_expr.endswith("條")):
            return "invalidRelative", ""
        return "ok", ""

    t_amap = index.art_map.get(ref.dst_pcode, {})
    tart = t_amap.get(ref.dst_art)
    if tart is None:
        return "danglingArticle", ""
    if tart.get("status") == "deleted":
        return "refToDeleted", ""

    paras = tart.get("paragraphs", [])
    n_paras = len(paras)

    # Check paragraph
    if ref.dst_para is not None:
        if ref.dst_para <= 0 or ref.dst_para > n_paras:
            return "danglingParagraph", str(ref.dst_para)
        target_p = paras[ref.dst_para - 1]
        if ref.dst_item is not None:
            it_map = {str(it.get("num")): it for it in target_p.get("items", [])}
            if ref.dst_item not in it_map:
                return "danglingItem", f"{ref.dst_para}/{ref.dst_item}"
            target_it = it_map[ref.dst_item]
            if _is_deleted_text(target_it.get("text", "")):
                return "refToDeleted", f"{ref.dst_para}/{ref.dst_item}"
            if ref.dst_subitem is not None:
                sub_map = {str(s.get("num")): s for s in target_it.get("subitems", [])}
                if ref.dst_subitem not in sub_map:
                    return "danglingItem", f"{ref.dst_para}/{ref.dst_item}/{ref.dst_subitem}"
                if _is_deleted_text(sub_map[ref.dst_subitem].get("text", "")):
                    return "refToDeleted", f"{ref.dst_para}/{ref.dst_item}/{ref.dst_subitem}"
                return "ok", f"{ref.dst_para}/{ref.dst_item}/{ref.dst_subitem}"
            return "ok", f"{ref.dst_para}/{ref.dst_item}"
        return "ok", str(ref.dst_para)

    # Item specified without paragraph (e.g. 第三十六條第一款 or bare 第一款)
    if ref.dst_item is not None:
        # 1. If intra-law bare item in same article, check src_para first, then preceding paras
        if ref.dst_pcode == ref.src_pcode and ref.dst_art == ref.src_art:
            search_order: List[int] = []
            if 1 <= ref.src_para <= n_paras:
                search_order.append(ref.src_para - 1)
            for pi in range(min(ref.src_para - 2, n_paras - 1), -1, -1):
                search_order.append(pi)
            for pi in range(n_paras):
                if pi not in search_order:
                    search_order.append(pi)
            for pi in search_order:
                it_map = {str(it.get("num")): it for it in paras[pi].get("items", [])}
                if ref.dst_item in it_map:
                    target_it = it_map[ref.dst_item]
                    if _is_deleted_text(target_it.get("text", "")):
                        return "refToDeleted", f"{pi + 1}/{ref.dst_item}"
                    if ref.dst_subitem is not None:
                        sub_map = {str(s.get("num")): s for s in target_it.get("subitems", [])}
                        if ref.dst_subitem in sub_map:
                            if _is_deleted_text(sub_map[ref.dst_subitem].get("text", "")):
                                return "refToDeleted", f"{pi + 1}/{ref.dst_item}/{ref.dst_subitem}"
                            return "ok", f"{pi + 1}/{ref.dst_item}/{ref.dst_subitem}"
                    else:
                        return "ok", f"{pi + 1}/{ref.dst_item}"
            return "danglingItem", f"1/{ref.dst_item}"
        else:
            # Cross-article or inter-law `第X條第M款` (omitted 項)
            for pi, p in enumerate(paras):
                it_map = {str(it.get("num")): it for it in p.get("items", [])}
                if ref.dst_item in it_map:
                    target_it = it_map[ref.dst_item]
                    if _is_deleted_text(target_it.get("text", "")):
                        return "refToDeleted", f"{pi + 1}/{ref.dst_item}"
                    if ref.dst_subitem is not None:
                        sub_map = {str(s.get("num")): s for s in target_it.get("subitems", [])}
                        if ref.dst_subitem in sub_map:
                            if _is_deleted_text(sub_map[ref.dst_subitem].get("text", "")):
                                return "refToDeleted", f"{pi + 1}/{ref.dst_item}/{ref.dst_subitem}"
                            return "ok", f"{pi + 1}/{ref.dst_item}/{ref.dst_subitem}"
                    else:
                        return "ok", f"{pi + 1}/{ref.dst_item}"
            return "danglingItem", f"1/{ref.dst_item}"

    return "ok", ""


# ---------------------------------------------------------------------------
# 7. CLI Entrypoint (Produces refs_verified.jsonl + refs_summary.json)
# ---------------------------------------------------------------------------

def run_extraction(corpus_path: Path, out_dir: Path) -> Dict[str, Any]:
    with corpus_path.open("r", encoding="utf-8") as f:
        corpus = json.load(f)

    index = CorpusIndex(corpus)
    extractor = ReferenceExtractor(index)

    out_dir.mkdir(parents=True, exist_ok=True)
    verified_path = out_dir / "refs_verified.jsonl"
    summary_path = out_dir / "refs_summary.json"

    total_extracted = 0
    total_verified = 0
    by_kind: Counter = Counter()
    by_verb: Counter = Counter()
    by_src_cat: Counter = Counter()
    by_outcome: Counter = Counter()
    cited_laws: Counter = Counter()
    cited_articles: Counter = Counter()
    historical_skipped = 0

    with verified_path.open("w", encoding="utf-8") as vf:
        for law in index.laws:
            if law.get("status") != "inForce":
                continue
            law_refs = extractor.extract_law(law)
            for ref in law_refs:
                total_extracted += 1
                outcome, resolved_sub = resolve_ref_status(index, ref)
                by_outcome[outcome] += 1
                if ref.is_historical:
                    historical_skipped += 1
                if outcome == "ok" and ref.dst_pcode is not None and ref.dst_art is not None:
                    total_verified += 1
                    by_kind[ref.ref_kind] += 1
                    by_verb[ref.verb] += 1
                    by_src_cat[ref.src_category] += 1
                    cited_laws[f"{ref.dst_pcode}|{ref.dst_law}"] += 1
                    cited_articles[f"{ref.dst_pcode}|{ref.dst_law}|{ref.dst_art}"] += 1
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

    summary = {
        "total_extracted": total_extracted,
        "total_verified": total_verified,
        "historical_refs": historical_skipped,
        "by_outcome": dict(by_outcome),
        "verified_by_kind": dict(by_kind),
        "verified_by_verb": dict(by_verb),
        "verified_by_src_category": dict(by_src_cat),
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

    return summary


# ---------------------------------------------------------------------------
# 8. Comprehensive Unit Tests (--test)
# ---------------------------------------------------------------------------

class TestExtractRefs(unittest.TestCase):
    def test_chinese_numerals(self) -> None:
        cases = {
            "一": 1, "二": 2, "九": 9, "十": 10, "十一": 11, "十九": 19,
            "二十": 20, "二十一": 21, "廿": 20, "廿五": 25, "卅": 30, "卅一": 31,
            "九十九": 99, "一百": 100, "一百零一": 101, "一百○一": 101, "一百〇一": 101,
            "一百十": 110, "一百十一": 111, "一百一十一": 111, "一百八十四": 184,
            "二百十五": 215, "三百三十九": 339, "一千": 1000, "一千零五": 1005,
            "一千零十五": 1015, "一千一百三十八": 1138, "九千九百九十九": 9999,
            "一○八": 108, "一八四": 184, "184": 184, "１８４": 184, "０": 0,
            "兩": 2,
        }
        for raw, expected in cases.items():
            self.assertEqual(parse_cn_int(raw), expected, f"Failed on {raw}")

    def test_art_no_parsing(self) -> None:
        self.assertEqual(parse_art_no("一百八十四"), "184")
        self.assertEqual(parse_art_no("三百三十九", ["四"]), "339-4")
        self.assertEqual(parse_art_no("十", ["一", "二"]), "10-1-2")
        self.assertEqual(parse_art_no("184-1"), "184-1")
        self.assertEqual(art_sort_key("10") < art_sort_key("10-1") < art_sort_key("11"), True)

    def _make_mock_corpus(self) -> Dict[str, Any]:
        return {
            "laws": [
                {
                    "pcode": "B0000001", "name": "民法", "category": "法律", "status": "inForce",
                    "url": "https://law.moj.gov.tw/LawClass/LawAll.aspx?pcode=B0000001",
                    "articles": [
                        {"no": "184", "status": "inForce", "content": "第一項內容\n第二項內容",
                         "paragraphs": [
                             {"num": 1, "text": "第一項內容", "items": []},
                             {"num": 2, "text": "第二項內容", "items": []},
                         ]},
                        {"no": "195", "status": "inForce", "content": "人格權保護",
                         "paragraphs": [{"num": 1, "text": "人格權保護", "items": []}]},
                        {"no": "216", "status": "inForce", "content": "損害賠償範圍",
                         "paragraphs": [{"num": 1, "text": "損害賠償範圍", "items": []}]},
                    ],
                },
                {
                    "pcode": "C0000001", "name": "中華民國刑法", "category": "法律", "status": "inForce",
                    "url": "https://law.moj.gov.tw/LawClass/LawAll.aspx?pcode=C0000001",
                    "articles": [
                        {"no": "339-4", "status": "inForce",
                         "content": "犯第三百三十九條詐欺罪而有下列情形之一者：\n一、冒用政府機關。\n二、三人以上共同犯之。",
                         "paragraphs": [
                             {"num": 1, "text": "犯第三百三十九條詐欺罪而有下列情形之一者：",
                              "items": [
                                  {"num": "1", "raw": "一", "text": "一、冒用政府機關。", "subitems": []},
                                  {"num": "2", "raw": "二", "text": "二、三人以上共同犯之。", "subitems": []},
                              ]}
                         ]},
                        {"no": "339", "status": "inForce", "content": "詐欺罪",
                         "paragraphs": [{"num": 1, "text": "詐欺罪", "items": []}]},
                    ],
                },
                {
                    "pcode": "A0030320", "name": "國民法官法", "category": "法律", "status": "inForce",
                    "url": "https://law.moj.gov.tw/LawClass/LawAll.aspx?pcode=A0030320",
                    "articles": [
                        {"no": "5", "status": "inForce", "content": "適用國民法官法案件",
                         "paragraphs": [{"num": 1, "text": "適用國民法官法案件", "items": []}]},
                    ],
                },
                {
                    "pcode": "N0030001", "name": "勞動基準法", "category": "法律", "status": "inForce",
                    "url": "https://law.moj.gov.tw/LawClass/LawAll.aspx?pcode=N0030001",
                    "articles": [
                        {"no": "2", "status": "inForce",
                         "content": "本法用詞，定義如下：\n一、勞工。\n二、雇主。\n三、工資。",
                         "paragraphs": [
                             {"num": 1, "text": "本法用詞，定義如下：",
                              "items": [
                                  {"num": "1", "raw": "一", "text": "一、勞工。", "subitems": []},
                                  {"num": "2", "raw": "二", "text": "二、雇主。", "subitems": []},
                                  {"num": "3", "raw": "三", "text": "三、工資。", "subitems": []},
                              ]}
                         ]},
                        {"no": "85", "status": "inForce", "content": "施行細則由中央主管機關定之。",
                         "paragraphs": [{"num": 1, "text": "施行細則由中央主管機關定之。", "items": []}]},
                    ],
                },
                {
                    "pcode": "N0030002", "name": "勞動基準法施行細則", "category": "命令", "status": "inForce",
                    "url": "https://law.moj.gov.tw/LawClass/LawAll.aspx?pcode=N0030002",
                    "articles": [
                        {"no": "1", "status": "inForce",
                         "content": "本細則依勞動基準法（以下簡稱本法）第八十五條規定訂定之。",
                         "paragraphs": [{"num": 1, "text": "本細則依勞動基準法（以下簡稱本法）第八十五條規定訂定之。", "items": []}]},
                        {"no": "2", "status": "inForce",
                         "content": "依本法第二條第一款至第三款計算。",
                         "paragraphs": [{"num": 1, "text": "依本法第二條第一款至第三款計算。", "items": []}]},
                    ],
                },
                {
                    "pcode": "Z0000001", "name": "懲治盜匪條例", "category": "法律", "status": "repealed",
                    "url": "https://law.moj.gov.tw/LawClass/LawAll.aspx?pcode=Z0000001",
                    "articles": [],
                },
                {
                    "pcode": "T0000001", "name": "測試法", "category": "法律", "status": "inForce",
                    "url": "https://law.moj.gov.tw/LawClass/LawAll.aspx?pcode=T0000001",
                    "articles": [
                        {"no": "1", "status": "inForce",
                         "content": "依民法第一百八十四條第一項、第一百九十五條及第二百十六條辦理。準用刑法第三百三十九條之四第一項第二款。依國民法官法第五條辦理。",
                         "paragraphs": [{"num": 1, "text": "依民法第一百八十四條第一項、第一百九十五條及第二百十六條辦理。準用刑法第三百三十九條之四第一項第二款。依國民法官法第五條辦理。", "items": []}]},
                        {"no": "2", "status": "inForce",
                         "content": "依前條規定，違反懲治盜匪條例規定。中華民國八十八年修正前民法第九百九十九條不適用之。",
                         "paragraphs": [{"num": 1, "text": "依前條規定，違反懲治盜匪條例規定。中華民國八十八年修正前民法第九百九十九條不適用之。", "items": []}]},
                        {"no": "3", "status": "deleted", "content": "（刪除）", "paragraphs": []},
                        {"no": "4", "status": "inForce",
                         "content": "依本法第三條及第九十九條規定。\n前項規定於第二項準用之。",
                         "paragraphs": [
                             {"num": 1, "text": "依本法第三條及第九十九條規定。", "items": []},
                             {"num": 2, "text": "前項規定於第二項準用之。", "items": []},
                         ]},
                    ],
                },
            ]
        }

    def test_inter_law_and_boundary(self) -> None:
        idx = CorpusIndex(self._make_mock_corpus())
        ext = ReferenceExtractor(idx)
        test_law = idx.by_pcode["T0000001"]
        refs = ext.extract_law(test_law)

        # Check Art 1 citations
        art1 = [r for r in refs if r.src_art == "1"]
        targets = [(r.dst_law, r.dst_art, r.dst_sub, r.verb) for r in art1]
        self.assertIn(("民法", "184", "1", "依"), targets)
        self.assertIn(("民法", "195", "", "依"), targets)
        self.assertIn(("民法", "216", "", "依"), targets)
        self.assertIn(("中華民國刑法", "339-4", "1/2", "準用"), targets)
        self.assertIn(("國民法官法", "5", "", "依"), targets)
        # Ensure 民法 was NOT matched inside 國民法官法
        self.assertNotIn(("民法", "5", "", "依"), targets)

    def test_enforcement_rule_alias(self) -> None:
        idx = CorpusIndex(self._make_mock_corpus())
        ext = ReferenceExtractor(idx)
        rule = idx.by_pcode["N0030002"]
        refs = ext.extract_law(rule)
        art2 = [r for r in refs if r.src_art == "2"]
        # 本法 in 勞動基準法施行細則 must resolve to 勞動基準法 (N0030001)!
        self.assertTrue(all(r.dst_pcode == "N0030001" for r in art2))
        self.assertEqual([r.dst_item for r in art2], ["1", "2", "3"])
        for r in art2:
            outcome, sub = resolve_ref_status(idx, r)
            self.assertEqual(outcome, "ok")

    def test_repealed_historical_deleted_dangling(self) -> None:
        idx = CorpusIndex(self._make_mock_corpus())
        ext = ReferenceExtractor(idx)
        refs = ext.extract_law(idx.by_pcode["T0000001"])

        art2 = [r for r in refs if r.src_art == "2"]
        rep = [r for r in art2 if r.dst_law == "懲治盜匪條例"]
        self.assertEqual(len(rep), 1)
        self.assertEqual(resolve_ref_status(idx, rep[0])[0], "refToRepealed")
        self.assertFalse(rep[0].is_historical)

        hist = [r for r in art2 if r.dst_law == "民法" and r.dst_art == "999"]
        self.assertEqual(len(hist), 1)
        self.assertTrue(hist[0].is_historical)

        art4 = [r for r in refs if r.src_art == "4"]
        outcomes = {(r.dst_art, r.dst_para): resolve_ref_status(idx, r)[0] for r in art4}
        self.assertEqual(outcomes[("3", None)], "refToDeleted")
        self.assertEqual(outcomes[("99", None)], "danglingArticle")
        self.assertEqual(outcomes[("4", 1)], "ok")


def main() -> None:
    parser = argparse.ArgumentParser(description="Extract cross-references from Taiwan MOJ corpus")
    parser.add_argument("--test", action="store_true", help="Run built-in unit tests")
    parser.add_argument("--corpus", type=Path, default=Path("data/corpus.json"))
    parser.add_argument("--out-dir", type=Path, default=Path("results"))
    args = parser.parse_args()

    if args.test:
        suite = unittest.defaultTestLoader.loadTestsFromTestCase(TestExtractRefs)
        res = unittest.TextTestRunner(verbosity=2).run(suite)
        sys.exit(0 if res.wasSuccessful() else 1)

    summary = run_extraction(args.corpus, args.out_dir)
    print(json.dumps(summary, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
