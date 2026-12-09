#!/usr/bin/env python3
"""
tools/lint_bill.py — Legislative Yuan Draft Bill Linter for lean-tw-law.

Static analyzer & blast-radius checker for proposed Taiwan statutory amendments
against the entire active ROC legal corpus (data/corpus.json).

Usage:
    python3 tools/lint_bill.py --bill tests/demo_bills/delete_civil_184.json
    python3 tools/lint_bill.py --bill draft.json --corpus data/corpus.json --json

Checks performed:
  1. Reverse Blast Radius:
     - Deleting or renumbering an article: finds EVERY external statute (法律),
       administrative order (命令), and internal article (including 前條/次條)
       across all of Taiwan whose citations would break immediately.
     - Modifying an article: if paragraph (項) or item (款) count shrinks, finds
       every corpus citation pointing to a removed paragraph/item.
  2. Forward Citation Verification (against virtual post-bill corpus state):
     - Citations to repealed laws, deleted articles, non-existent articles,
       out-of-range paragraphs, or illegal relative self-references (前條 in Art. 1,
       前項 in Para. 1).
  3. Structural, Institutional & Semantic Drafting Checks:
     - Invalid bill operations (adding an existing article, deleting a missing/deleted one)
     - Numbering gaps or duplicates in items (款) and subitems (目)
     - Unbalanced parentheses / Chinese quotation marks （） 「」 『』 ()
     - Defunct / reorganized ROC agency names with successor suggestions
     - Archaic currency (銀元 / 國幣)
     - Inverted fine / imprisonment ranges (min >= max)
     - Intra-article numeric threshold gaps (< N and > N omitting == N) & overlaps
     - Repeated-character typos (之之, 的的, 應應, 得得, 於於)
"""

from __future__ import annotations

import argparse
import json
import re
import sys
from collections import defaultdict
from pathlib import Path
from typing import Any

# Ensure sibling import from tools/ works regardless of CWD
TOOLS_DIR = Path(__file__).resolve().parent
if str(TOOLS_DIR) not in sys.path:
    sys.path.insert(0, str(TOOLS_DIR))

from audit_logic import (  # noqa: E402
    ART_NUM_PAT,
    FINE_RANGE_RE,
    NUM_CHARS,
    RANGE_ART_RE,
    REL_ART_RE,
    SINGLE_ART_RE,
    TERM_RANGE_RE,
    THRESH_EQ,
    THRESH_GE,
    THRESH_LE,
    THRESH_STRICT_GT,
    THRESH_STRICT_LT,
    LawIndex,
    _norm_art_match,
    normalize_unit_val,
    parse_money_amount,
    parse_term_days,
    parse_zh_number,
)

# ---------------------------------------------------------------------------
# Defunct / Reorganized ROC Agencies Registry
# ---------------------------------------------------------------------------

DEFUNCT_AGENCIES: list[tuple[str, str]] = [
    ("國民大會", "2005年憲法增修條文凍結/廢除職權（改由公民複決或立法院行使）"),
    ("蒙藏委員會", "2017年裁撤，業務併入文化部及大陸委員會"),
    ("臺灣省政府", "2018年去任務化，業務移交國家發展委員會及各中央部會"),
    ("臺灣省諮議會", "2018年去任務化"),
    ("福建省政府", "2019年去任務化"),
    ("臺灣省議會", "1998年精省裁撤"),
    ("行政院新聞局", "2012年裁撤，業務移交文化部、外交部及行政院發言人辦公室"),
    ("行政院衛生署", "2013年改制為「衛生福利部」"),
    ("行政院勞工委員會", "2014年改制為「勞動部」"),
    ("行政院農業委員會", "2023年改制為「農業部」"),
    ("行政院環境保護署", "2023年改制為「環境部」"),
    ("行政院原子能委員會", "2023年改制為「核能安全委員會」"),
    ("科技部", "2022年改制為「國家科學及技術委員會」"),
    ("行政院國家科學委員會", "2014年改制科技部，2022年再改制為「國家科學及技術委員會」"),
    ("行政院經濟建設委員會", "2014年合併改制為「國家發展委員會」"),
    ("行政院研究發展考核委員會", "2014年合併改制為「國家發展委員會」"),
    ("行政院文化建設委員會", "2012年改制為「文化部」"),
    ("行政院體育委員會", "2013年併入「教育部體育署」"),
    ("行政院青年輔導委員會", "2013年併入「教育部青年發展署」"),
    ("行政院海岸巡防署", "2018年改制為「海洋委員會（海巡署）」"),
    ("行政院大陸委員會", "2018年更名為「大陸委員會」"),
    ("行政院國軍退除役官兵輔導委員會", "2013年更名為「國軍退除役官兵輔導委員會」"),
    ("行政院金融監督管理委員會", "2012年更名為「金融監督管理委員會」"),
    ("財政部證券暨期貨管理委員會", "2004年改隸「金融監督管理委員會證券期貨局」"),
    ("交通部電信總局", "2006年裁撤，業務併入「國家通訊傳播委員會（NCC）」"),
    ("內政部入出國及移民署", "2015年更名為「內政部移民署」"),
    ("行政院人事行政局", "2012年改制為「行政院人事行政總處」"),
    ("行政院主計處", "2012年改制為「行政院主計總處」"),
]

# ---------------------------------------------------------------------------
# Paragraph / Item Parser for Draft Article Text
# ---------------------------------------------------------------------------

ITEM_LINE_RE = re.compile(r"^\s*([一二三四五六七八九十百]+)、")
SUBITEM_LINE_RE = re.compile(r"^\s*[（(]([一二三四五六七八九十百]+)[）)]")


def parse_draft_paragraphs(content: str) -> list[dict[str, Any]]:
    """Parse MOJ-style article text into paragraphs (項) with nested items (款) & subitems (目)."""
    paragraphs: list[dict[str, Any]] = []
    for raw_line in content.splitlines():
        line = raw_line.strip()
        if not line:
            continue
        m_sub = SUBITEM_LINE_RE.match(line)
        m_item = ITEM_LINE_RE.match(line)
        if m_sub and paragraphs and paragraphs[-1]["items"]:
            num = parse_zh_number(m_sub.group(1))
            paragraphs[-1]["items"][-1]["subitems"].append({
                "raw": m_sub.group(1),
                "num": int(num) if num is not None else None,
                "text": line,
            })
        elif m_item and paragraphs:
            num = parse_zh_number(m_item.group(1))
            paragraphs[-1]["items"].append({
                "raw": m_item.group(1),
                "num": int(num) if num is not None else None,
                "text": line,
                "subitems": [],
            })
        else:
            paragraphs.append({
                "num": len(paragraphs) + 1,
                "text": line,
                "items": [],
            })
    return paragraphs


# ---------------------------------------------------------------------------
# Reverse Blast Radius Finder
# ---------------------------------------------------------------------------

PARA_SUB_RE = re.compile(r"第\s*([一二三四五六七八九十]+)\s*項(?:\s*第\s*([一二三四五六七八九十]+)\s*款)?")


def _extract_target_citations_in_text(
    text: str,
    target_law_name: str,
    target_pcode: str,
    src_pcode: str,
    src_art: str,
    idx: LawIndex,
) -> list[dict[str, Any]]:
    """
    Find all citations inside `text` that point to `target_pcode`.
    Returns list of {art_no, para_num, item_num, quote, via_relative}.
    """
    hits: list[dict[str, Any]] = []

    if src_pcode != target_pcode:
        # External law: fast pre-filter on law name
        if target_law_name not in text:
            return []
        mentions = idx.find_law_mentions(text)
        for mi, (ms, me, mname, mlaw) in enumerate(mentions):
            if mlaw["pcode"] != target_pcode:
                continue
            # Scan span after law mention up to next sentence break or next law mention
            next_ms = mentions[mi + 1][0] if mi + 1 < len(mentions) else len(text)
            tail = text[me : min(next_ms, me + 120)]
            stop = re.search(r"[。；\n]", tail)
            if stop:
                tail = tail[: stop.start()]
            # Extract ranges & individual articles
            used: list[tuple[int, int]] = []
            for rm in RANGE_ART_RE.finditer(tail):
                a1 = _norm_art_match(rm.group(1), rm.group(2))
                a2 = _norm_art_match(rm.group(3), rm.group(4))
                used.append((rm.start(), rm.end()))
                if a1 and a2:
                    for ano in idx.expand_art_range(target_pcode, a1, a2):
                        quote = text[max(0, ms - 12) : min(len(text), me + rm.end() + 18)].replace("\n", " ").strip()
                        hits.append({"art_no": ano, "para_num": None, "item_num": None, "quote": quote, "via_relative": False})
            for sm in SINGLE_ART_RE.finditer(tail):
                if any(s <= sm.start() and sm.end() <= e for s, e in used):
                    continue
                ano = _norm_art_match(sm.group(1), sm.group(2))
                if not ano:
                    continue
                after_art = tail[sm.end() : sm.end() + 16]
                mp = PARA_SUB_RE.match(after_art)
                pnum = int(parse_zh_number(mp.group(1))) if (mp and parse_zh_number(mp.group(1))) else None
                inum = int(parse_zh_number(mp.group(2))) if (mp and mp.group(2) and parse_zh_number(mp.group(2))) else None
                quote = text[max(0, ms - 12) : min(len(text), me + sm.end() + 20)].replace("\n", " ").strip()
                hits.append({"art_no": ano, "para_num": pnum, "item_num": inum, "quote": quote, "via_relative": False})
    else:
        # Internal citation within the SAME statute
        # Remove spans belonging to external laws so we don't misattribute external articles to self
        ext_mentions = [m for m in idx.find_law_mentions(text) if m[3]["pcode"] != target_pcode]
        ext_ranges: list[tuple[int, int]] = []
        for mi, (ms, me, mname, mlaw) in enumerate(ext_mentions):
            stop = re.search(r"[，。；\n]", text[me : me + 80])
            end_ext = me + (stop.start() if stop else 80)
            ext_ranges.append((ms, end_ext))

        def in_ext(pos: int) -> bool:
            return any(s <= pos < e for s, e in ext_ranges)

        # Ranges
        used_int: list[tuple[int, int]] = []
        for rm in RANGE_ART_RE.finditer(text):
            if in_ext(rm.start()):
                continue
            a1 = _norm_art_match(rm.group(1), rm.group(2))
            a2 = _norm_art_match(rm.group(3), rm.group(4))
            used_int.append((rm.start(), rm.end()))
            if a1 and a2:
                for ano in idx.expand_art_range(target_pcode, a1, a2):
                    quote = text[max(0, rm.start() - 15) : min(len(text), rm.end() + 18)].replace("\n", " ").strip()
                    hits.append({"art_no": ano, "para_num": None, "item_num": None, "quote": quote, "via_relative": False})

        # Single articles
        for sm in SINGLE_ART_RE.finditer(text):
            if in_ext(sm.start()) or any(s <= sm.start() and sm.end() <= e for s, e in used_int):
                continue
            ano = _norm_art_match(sm.group(1), sm.group(2))
            if not ano or ano == src_art:
                continue
            after_art = text[sm.end() : sm.end() + 16]
            mp = PARA_SUB_RE.match(after_art)
            pnum = int(parse_zh_number(mp.group(1))) if (mp and parse_zh_number(mp.group(1))) else None
            inum = int(parse_zh_number(mp.group(2))) if (mp and mp.group(2) and parse_zh_number(mp.group(2))) else None
            quote = text[max(0, sm.start() - 15) : min(len(text), sm.end() + 20)].replace("\n", " ").strip()
            hits.append({"art_no": ano, "para_num": pnum, "item_num": inum, "quote": quote, "via_relative": False})

        # Relative citations (前條, 前二條, 次條)
        for relm in REL_ART_RE.finditer(text):
            if in_ext(relm.start()):
                continue
            resolved = idx.resolve_relative_arts(target_pcode, src_art, relm.group(1))
            after_rel = text[relm.end() : relm.end() + 16]
            mp = PARA_SUB_RE.match(after_rel)
            pnum = int(parse_zh_number(mp.group(1))) if (mp and parse_zh_number(mp.group(1))) else None
            inum = int(parse_zh_number(mp.group(2))) if (mp and mp.group(2) and parse_zh_number(mp.group(2))) else None
            quote = text[max(0, relm.start() - 15) : min(len(text), relm.end() + 20)].replace("\n", " ").strip()
            for ano in resolved:
                hits.append({"art_no": ano, "para_num": pnum, "item_num": inum, "quote": quote, "via_relative": True})

    return hits


def find_reverse_blast_radius(
    laws: list[dict[str, Any]],
    idx: LawIndex,
    target_pcode: str,
    target_art_nos: set[str],
    para_limits: dict[str, int],
) -> dict[str, list[dict[str, Any]]]:
    """
    Scan ALL active laws & orders for citations to `target_pcode` articles in `target_art_nos`
    (for delete/renumber) or out-of-range paragraphs for `para_limits` (for modify shrinking paragraphs).
    Returns mapping: target_art_no -> list of impacted citations.
    """
    target_law = idx.by_pcode[target_pcode]
    target_name = target_law["name"]
    impacted: dict[str, list[dict[str, Any]]] = defaultdict(list)
    seen: set[tuple[str, str, str, int | None]] = set()

    for law in laws:
        if law.get("status") != "inForce":
            continue
        spcode = law["pcode"]
        sname = law["name"]
        scat = law.get("category", "")
        surl = law.get("url", "")
        is_self = spcode == target_pcode

        for art in law.get("articles", []):
            if art.get("status") != "inForce":
                continue
            sart = art["no"]
            content = art.get("content", "")
            if not is_self and target_name not in content:
                continue

            cits = _extract_target_citations_in_text(content, target_name, target_pcode, spcode, sart, idx)
            for c in cits:
                t_art = c["art_no"]
                pnum = c["para_num"]
                reason = None
                if t_art in target_art_nos:
                    reason = "article_removed_or_renumbered"
                elif t_art in para_limits and pnum is not None and pnum > para_limits[t_art]:
                    reason = f"paragraph_removed (cites 第{pnum}項, new text has only {para_limits[t_art]} 項)"

                if reason:
                    key = (t_art, spcode, sart, pnum)
                    if key not in seen:
                        seen.add(key)
                        impacted[t_art].append({
                            "citing_pcode": spcode,
                            "citing_law": sname,
                            "citing_category": scat,
                            "citing_art": sart,
                            "is_internal": is_self,
                            "via_relative": c["via_relative"],
                            "cited_para": pnum,
                            "cited_item": c["item_num"],
                            "reason": reason,
                            "quote": c["quote"],
                            "url": surl,
                        })

    # Sort each list: statutes first, then internal, then orders
    for t_art in impacted:
        impacted[t_art].sort(
            key=lambda r: (
                0 if (not r["is_internal"] and r["citing_category"] in ("憲法", "法律")) else (1 if r["is_internal"] else 2),
                r["citing_pcode"],
                r["citing_art"],
            )
        )
    return dict(impacted)


# ---------------------------------------------------------------------------
# Drafting & Forward Citation Checks on New / Modified Article Text
# ---------------------------------------------------------------------------

BRACKET_PAIRS = [("（", "）"), ("(", ")"), ("「", "」"), ("『", "』")]
TYPO_PATTERNS = [
    ("之之", "重複字「之之」"),
    ("的的", "重複字「的的」"),
    ("應應", "重複字「應應」"),
    ("得得", "重複字「得得」"),
    ("於於", "重複字「於於」"),
    ("為為", "重複字「為為」"),
]


def check_text_quality(
    art_no: str,
    new_content: str,
    target_pcode: str,
    virtual_art_status: dict[str, str],
    virtual_art_para_count: dict[str, int],
    idx: LawIndex,
) -> list[dict[str, Any]]:
    diags: list[dict[str, Any]] = []

    def add(severity: str, code: str, message: str, quote: str = "") -> None:
        diags.append({
            "severity": severity,
            "code": code,
            "art_no": art_no,
            "message": message,
            "quote": quote,
        })

    # 1. Unbalanced brackets / quotes
    for op, cl in BRACKET_PAIRS:
        c_op = new_content.count(op)
        c_cl = new_content.count(cl)
        if c_op != c_cl:
            add(
                "ERROR",
                "UNBALANCED_BRACKETS",
                f"括號/引號「{op}{cl}」不對稱：左括號 {c_op} 個、右括號 {c_cl} 個。",
                new_content[:120].replace("\n", " "),
            )

    # 2. Item (款) and Subitem (目) numbering gaps / duplicates
    paras = parse_draft_paragraphs(new_content)
    for p in paras:
        item_nums = [it["num"] for it in p["items"] if it["num"] is not None]
        if item_nums:
            expected = list(range(1, len(item_nums) + 1))
            if item_nums != expected:
                add(
                    "ERROR",
                    "ITEM_NUMBERING_GAP",
                    f"第 {p['num']} 項之「款」編號異常：實際為 {item_nums}，預期應為連續序列 {expected}。",
                    " / ".join(it["text"][:30] for it in p["items"]),
                )
        for it in p["items"]:
            sub_nums = [sb["num"] for sb in it["subitems"] if sb["num"] is not None]
            if sub_nums:
                expected_s = list(range(1, len(sub_nums) + 1))
                if sub_nums != expected_s:
                    add(
                        "ERROR",
                        "SUBITEM_NUMBERING_GAP",
                        f"第 {p['num']} 項第 {it['num']} 款之「目」編號異常：實際為 {sub_nums}，預期應為 {expected_s}。",
                        " / ".join(sb["text"][:30] for sb in it["subitems"]),
                    )

    # 3. Defunct / reorganized ROC agency names
    for agency, note in DEFUNCT_AGENCIES:
        if agency in new_content:
            pos = new_content.find(agency)
            q = new_content[max(0, pos - 15) : min(len(new_content), pos + len(agency) + 25)].replace("\n", " ").strip()
            add(
                "ERROR",
                "DEFUNCT_AGENCY",
                f"條文草案引用已裁撤或改制機關「{agency}」：{note}。",
                q,
            )

    # 4. Archaic currency (銀元 / 國幣)
    for archaic in ("銀元", "國幣"):
        if archaic in new_content:
            pos = new_content.find(archaic)
            q = new_content[max(0, pos - 15) : min(len(new_content), pos + 25)].replace("\n", " ").strip()
            add(
                "ERROR",
                "ARCHAIC_CURRENCY",
                f"條文草案使用已廢止之舊幣別「{archaic}」，應改以「新臺幣」計價。",
                q,
            )

    # 5. Inverted fine ranges (min >= max)
    for m in FINE_RANGE_RE.finditer(new_content):
        v1 = parse_money_amount(m.group(2), m.group(3))
        v2 = parse_money_amount(m.group(5), m.group(6))
        if v1 is not None and v2 is not None and v1 >= v2:
            add(
                "ERROR",
                "INVERTED_FINE_RANGE",
                f"罰則金額上下限倒置或相等：下限 {int(v1):,} 元 >= 上限 {int(v2):,} 元。",
                m.group(0),
            )

    # 6. Inverted imprisonment / detention ranges (min >= max)
    for m in TERM_RANGE_RE.finditer(new_content):
        d1 = parse_term_days(m.group(1), m.group(2))
        d2 = parse_term_days(m.group(3), m.group(4))
        if d1 is not None and d2 is not None and d1 >= d2:
            add(
                "ERROR",
                "INVERTED_TERM_RANGE",
                f"刑期上下限倒置或相等：下限（約 {d1:.0f} 日）>= 上限（約 {d2:.0f} 日）。",
                m.group(0),
            )

    # 7. Numeric threshold gaps (< X and > X omitting == X)
    occ: dict[tuple[float, str], dict[str, list[str]]] = defaultdict(
        lambda: {"lt": [], "gt": [], "le": [], "ge": [], "eq": []}
    )
    for kind, rx in (
        ("lt", THRESH_STRICT_LT),
        ("gt", THRESH_STRICT_GT),
        ("le", THRESH_LE),
        ("ge", THRESH_GE),
        ("eq", THRESH_EQ),
    ):
        for m in rx.finditer(new_content):
            nv = normalize_unit_val(m.group(1), m.group(2))
            if nv is not None:
                occ[nv][kind].append(m.group(0))
    for (val, unit), b in occ.items():
        if b["lt"] and b["gt"] and not b["le"] and not b["ge"] and not b["eq"]:
            v_str = str(int(val)) if val.is_integer() else str(val)
            add(
                "WARNING",
                "THRESHOLD_GAP",
                f"數值門檻存在邊界漏洞：同時出現「{b['lt'][0]}」(< {v_str}{unit}) 與「{b['gt'][0]}」(> {v_str}{unit})，恰好等於 {v_str}{unit} 時無規範涵蓋。",
                f"{b['lt'][0]} ... {b['gt'][0]}",
            )

    # 8. Repeated character typos
    for pat, desc in TYPO_PATTERNS:
        if pat in new_content:
            pos = new_content.find(pat)
            q = new_content[max(0, pos - 12) : min(len(new_content), pos + 14)].replace("\n", " ").strip()
            add("WARNING", "REPEATED_CHAR_TYPO", f"疑似贅字：{desc}。", q)

    # 9. Illegal relative self-references (前項 in paragraph 1; 前條 in article 1)
    if paras and "前項" in paras[0]["text"]:
        add(
            "ERROR",
            "FORWARD_SELF_REF",
            "第 1 項條文出現「前項」，但第 1 項之前並無前項。",
            paras[0]["text"][:100],
        )
    if art_no == "1" and "前條" in new_content:
        add(
            "ERROR",
            "FORWARD_SELF_REF",
            "第 1 條條文出現「前條」，但第 1 條之前並無前條。",
            new_content[:100].replace("\n", " "),
        )

    # 10. Forward citation verification (inter-law & intra-law against post-bill corpus)
    mentions = idx.find_law_mentions(new_content)
    ext_spans: list[tuple[int, int]] = []
    for mi, (ms, me, mname, mlaw) in enumerate(mentions):
        mpcode = mlaw["pcode"]
        next_ms = mentions[mi + 1][0] if mi + 1 < len(mentions) else len(new_content)
        tail = new_content[me : min(next_ms, me + 100)]
        stop = re.search(r"[。；\n]", tail)
        if stop:
            tail = tail[: stop.start()]
        ext_spans.append((ms, me + len(tail)))

        if mlaw.get("status") != "inForce":
            add(
                "ERROR",
                "FORWARD_REF_TO_REPEALED_LAW",
                f"草案引用已廢止法規「{mname}」（{mpcode}）。",
                new_content[max(0, ms - 10) : min(len(new_content), me + 25)].replace("\n", " ").strip(),
            )
            continue

        for sm in SINGLE_ART_RE.finditer(tail):
            ano = _norm_art_match(sm.group(1), sm.group(2))
            if not ano:
                continue
            q = new_content[max(0, ms - 8) : min(len(new_content), me + sm.end() + 18)].replace("\n", " ").strip()
            if mpcode == target_pcode:
                st = virtual_art_status.get(ano)
                p_cnt = virtual_art_para_count.get(ano, 0)
            else:
                art_obj = idx.art_map.get(mpcode, {}).get(ano)
                st = art_obj.get("status") if art_obj else None
                p_cnt = len(art_obj.get("paragraphs", [])) if art_obj else 0

            if st is None:
                add("ERROR", "FORWARD_DANGLING_ARTICLE", f"草案引用不存在之條文：{mname}第 {ano} 條。", q)
            elif st == "deleted":
                add("ERROR", "FORWARD_REF_TO_DELETED_ARTICLE", f"草案引用已刪除之條文：{mname}第 {ano} 條（刪除）。", q)
            else:
                after_art = tail[sm.end() : sm.end() + 14]
                mp = PARA_SUB_RE.match(after_art)
                if mp:
                    pnum = parse_zh_number(mp.group(1))
                    if pnum is not None and p_cnt > 0 and int(pnum) > p_cnt:
                        add(
                            "ERROR",
                            "FORWARD_DANGLING_PARAGRAPH",
                            f"草案引用 {mname}第 {ano} 條第 {int(pnum)} 項，但該條僅有 {p_cnt} 項。",
                            q,
                        )

    # Intra-law explicit citations outside external-law spans
    for sm in SINGLE_ART_RE.finditer(new_content):
        if any(s <= sm.start() < e for s, e in ext_spans):
            continue
        ano = _norm_art_match(sm.group(1), sm.group(2))
        if not ano:
            continue
        q = new_content[max(0, sm.start() - 12) : min(len(new_content), sm.end() + 18)].replace("\n", " ").strip()
        st = virtual_art_status.get(ano)
        p_cnt = virtual_art_para_count.get(ano, 0)
        if st is None:
            add("ERROR", "FORWARD_DANGLING_ARTICLE", f"草案引用本法不存在之條文：第 {ano} 條。", q)
        elif st == "deleted":
            add("ERROR", "FORWARD_REF_TO_DELETED_ARTICLE", f"草案引用本法已刪除（或由本草案刪除）之條文：第 {ano} 條。", q)
        else:
            after_art = new_content[sm.end() : sm.end() + 14]
            mp = PARA_SUB_RE.match(after_art)
            if mp:
                pnum = parse_zh_number(mp.group(1))
                if pnum is not None and p_cnt > 0 and int(pnum) > p_cnt:
                    add(
                        "ERROR",
                        "FORWARD_DANGLING_PARAGRAPH",
                        f"草案引用本法第 {ano} 條第 {int(pnum)} 項，但該條（修正後）僅有 {p_cnt} 項。",
                        q,
                    )

    return diags


# ---------------------------------------------------------------------------
# Bill Linter Core
# ---------------------------------------------------------------------------

def lint_bill(bill: dict[str, Any], corpus: dict[str, Any]) -> dict[str, Any]:
    laws = corpus["laws"]
    idx = LawIndex(laws)

    target_pcode = bill.get("target_pcode")
    target_law_name = bill.get("target_law")
    if target_pcode and target_pcode in idx.by_pcode:
        target_law = idx.by_pcode[target_pcode]
    elif target_law_name and target_law_name in idx.by_name:
        target_law = idx.by_name[target_law_name]
        target_pcode = target_law["pcode"]
    else:
        raise SystemExit(f"Target law not found in corpus: name={target_law_name!r}, pcode={target_pcode!r}")

    target_law_name = target_law["name"]
    changes = bill.get("changes", [])

    # Build virtual post-bill state of target_law
    virtual_art_status: dict[str, str] = {}
    virtual_art_para_count: dict[str, int] = {}
    for a in target_law.get("articles", []):
        virtual_art_status[a["no"]] = a.get("status", "inForce")
        virtual_art_para_count[a["no"]] = len(a.get("paragraphs", [])) or len(parse_draft_paragraphs(a.get("content", "")))

    diagnostics: list[dict[str, Any]] = []
    removed_or_renumbered_arts: set[str] = set()
    shrunk_para_limits: dict[str, int] = {}

    # Pass 1: validate ops & update virtual state
    for ch in changes:
        op = ch["op"]
        art_no = str(ch["art_no"])
        cur_art = idx.art_map[target_pcode].get(art_no)

        if op == "delete":
            if cur_art is None:
                diagnostics.append({
                    "severity": "ERROR",
                    "code": "INVALID_DELETE_MISSING",
                    "art_no": art_no,
                    "message": f"無法刪除第 {art_no} 條：該條不存在於現行《{target_law_name}》。",
                    "quote": "",
                })
            elif cur_art.get("status") == "deleted":
                diagnostics.append({
                    "severity": "WARNING",
                    "code": "INVALID_DELETE_ALREADY_DELETED",
                    "art_no": art_no,
                    "message": f"第 {art_no} 條在現行《{target_law_name}》早已為（刪除）狀態。",
                    "quote": "",
                })
            else:
                virtual_art_status[art_no] = "deleted"
                removed_or_renumbered_arts.add(art_no)

        elif op == "renumber":
            new_no = str(ch["new_art_no"])
            if cur_art is None or cur_art.get("status") == "deleted":
                diagnostics.append({
                    "severity": "ERROR",
                    "code": "INVALID_RENUMBER_MISSING",
                    "art_no": art_no,
                    "message": f"無法變更條次：第 {art_no} 條不存在或已刪除。",
                    "quote": "",
                })
            else:
                if new_no in virtual_art_status and virtual_art_status[new_no] == "inForce":
                    diagnostics.append({
                        "severity": "ERROR",
                        "code": "RENUMBER_COLLISION",
                        "art_no": art_no,
                        "message": f"變更條次衝突：目標條號第 {new_no} 條已存在現行條文。",
                        "quote": "",
                    })
                virtual_art_status.pop(art_no, None)
                virtual_art_status[new_no] = "inForce"
                virtual_art_para_count[new_no] = virtual_art_para_count.get(art_no, 1)
                removed_or_renumbered_arts.add(art_no)

        elif op == "add":
            if cur_art is not None and cur_art.get("status") == "inForce":
                diagnostics.append({
                    "severity": "ERROR",
                    "code": "DUPLICATE_ADD_ARTICLE",
                    "art_no": art_no,
                    "message": f"無法增訂第 {art_no} 條：現行《{target_law_name}》已有現行第 {art_no} 條。",
                    "quote": "",
                })
            new_text = ch.get("new_content", "")
            virtual_art_status[art_no] = "inForce"
            virtual_art_para_count[art_no] = len(parse_draft_paragraphs(new_text))

        elif op == "modify":
            if cur_art is None:
                diagnostics.append({
                    "severity": "ERROR",
                    "code": "INVALID_MODIFY_MISSING",
                    "art_no": art_no,
                    "message": f"無法修正第 {art_no} 條：該條不存在於現行《{target_law_name}》。",
                    "quote": "",
                })
            else:
                old_p = virtual_art_para_count.get(art_no, 0)
                new_text = ch.get("new_content", "")
                new_p = len(parse_draft_paragraphs(new_text))
                virtual_art_status[art_no] = "inForce"
                virtual_art_para_count[art_no] = new_p
                if new_p < old_p:
                    shrunk_para_limits[art_no] = new_p

    # Pass 2: Reverse blast radius across the ENTIRE active corpus
    blast_radius = find_reverse_blast_radius(
        laws, idx, target_pcode, removed_or_renumbered_arts, shrunk_para_limits
    )
    for t_art, impacts in blast_radius.items():
        ext_statutes = [r for r in impacts if not r["is_internal"] and r["citing_category"] in ("憲法", "法律")]
        ext_orders = [r for r in impacts if not r["is_internal"] and r["citing_category"] not in ("憲法", "法律")]
        internal = [r for r in impacts if r["is_internal"]]
        diagnostics.append({
            "severity": "ERROR",
            "code": "REVERSE_BLAST_RADIUS",
            "art_no": t_art,
            "message": (
                f"刪除/變動《{target_law_name}》第 {t_art} 條將立即造成全國 {len(impacts)} 處現行條文引用斷裂"
                f"（外部法律 {len(ext_statutes)} 處、行政命令 {len(ext_orders)} 處、本法內部 {len(internal)} 處）！"
            ),
            "quote": impacts[0]["quote"] if impacts else "",
        })

    # Pass 3: Forward citation & text quality checks on all added/modified articles
    for ch in changes:
        if ch["op"] in ("add", "modify"):
            art_no = str(ch["art_no"])
            new_content = ch.get("new_content", "")
            diagnostics.extend(
                check_text_quality(art_no, new_content, target_pcode, virtual_art_status, virtual_art_para_count, idx)
            )

    err_cnt = sum(1 for d in diagnostics if d["severity"] == "ERROR")
    warn_cnt = sum(1 for d in diagnostics if d["severity"] == "WARNING")

    return {
        "bill_title": bill.get("title", "(untitled bill)"),
        "target_law": target_law_name,
        "target_pcode": target_pcode,
        "changes_count": len(changes),
        "error_count": err_cnt,
        "warning_count": warn_cnt,
        "status": "FAIL" if err_cnt > 0 else ("WARN" if warn_cnt > 0 else "PASS"),
        "diagnostics": diagnostics,
        "blast_radius": blast_radius,
    }


def format_report(result: dict[str, Any], max_blast_show: int = 12) -> str:
    lines: list[str] = []
    lines.append("=" * 78)
    lines.append(f"  LEGISLATIVE YUAN BILL LINTER (lean-tw-law)")
    lines.append(f"  Bill   : {result['bill_title']}")
    lines.append(f"  Target : {result['target_law']} ({result['target_pcode']}) | Changes: {result['changes_count']}")
    lines.append(f"  Status : {result['status']}  (Errors: {result['error_count']}, Warnings: {result['warning_count']})")
    lines.append("=" * 78)

    if not result["diagnostics"]:
        lines.append("\n  [PASS] No structural, forward-citation, or reverse blast-radius issues found.\n")
        return "\n".join(lines)

    lines.append("\n[Diagnostics]")
    for i, d in enumerate(result["diagnostics"], 1):
        lines.append(f"  {i}. [{d['severity']}] ({d['code']}) 第 {d['art_no']} 條")
        lines.append(f"     {d['message']}")
        if d.get("quote"):
            lines.append(f"     Quote: 「{d['quote']}」")

    if result["blast_radius"]:
        lines.append("\n[Reverse Blast Radius Detail]")
        for t_art, impacts in result["blast_radius"].items():
            ext_laws = len({r["citing_pcode"] for r in impacts if not r["is_internal"] and r["citing_category"] in ("憲法", "法律")})
            ext_ord = len({r["citing_pcode"] for r in impacts if not r["is_internal"] and r["citing_category"] not in ("憲法", "法律")})
            lines.append(
                f"  Target: 《{result['target_law']}》第 {t_art} 條 → {len(impacts)} broken citations "
                f"across {ext_laws} external statutes + {ext_ord} orders (+ internal refs)"
            )
            for r in impacts[:max_blast_show]:
                scope = "本法內部" if r["is_internal"] else r["citing_category"]
                rel_tag = " [相對引用]" if r["via_relative"] else ""
                lines.append(
                    f"    - [{scope}] 《{r['citing_law']}》({r['citing_pcode']}) 第 {r['citing_art']} 條{rel_tag}: 「{r['quote']}」"
                )
            if len(impacts) > max_blast_show:
                lines.append(f"    ... and {len(impacts) - max_blast_show} more impacted citations.")

    lines.append("")
    return "\n".join(lines)


def main() -> None:
    parser = argparse.ArgumentParser(description="Taiwan Legislative Yuan Draft Bill Linter")
    parser.add_argument("--bill", type=Path, required=True, help="Path to draft bill JSON file")
    parser.add_argument("--corpus", type=Path, default=Path("data/corpus.json"), help="Path to corpus.json")
    parser.add_argument("--json", action="store_true", help="Emit JSON output instead of human-readable report")
    parser.add_argument("--max-blast", type=int, default=12, help="Max blast-radius rows printed per article")
    parser.add_argument("--no-fail", action="store_true", help="Always exit 0 even when errors are detected")
    args = parser.parse_args()

    with args.bill.open("r", encoding="utf-8") as f:
        bill = json.load(f)
    with args.corpus.open("r", encoding="utf-8") as f:
        corpus = json.load(f)

    result = lint_bill(bill, corpus)
    if args.json:
        print(json.dumps(result, ensure_ascii=False, indent=2))
    else:
        print(format_report(result, max_blast_show=args.max_blast))

    if not args.no_fail and result["error_count"] > 0:
        sys.exit(1)


if __name__ == "__main__":
    main()
