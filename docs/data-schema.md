# `lean-tw-law` Corpus Data Schema & MOJ Ingestion Notes

This document specifies the official Taiwan Ministry of Justice (全國法規資料庫, `law.moj.gov.tw`) data ingestion pipeline, the normalized JSON schema produced in `data/corpus.json` and `data/corpus_stats.json`, and empirical edge cases discovered in the raw MOJ Open Data corpus.

## 1. Official Data Sources & Reproducibility

Both archives are downloaded directly from the Taiwan Ministry of Justice Open Data API via [`tools/fetch_moj.py`](../tools/fetch_moj.py) and normalized via [`tools/parse_corpus.py`](../tools/parse_corpus.py):

```bash
python3 tools/fetch_moj.py --force
python3 tools/parse_corpus.py
```

| Source ID | Official Endpoint | Archive | Zip Size | JSON Size (UTF-8, BOM stripped) | MOJ `UpdateDate` | Records |
|---|---|---|---:|---:|---|---:|
| `ch_law` | `https://law.moj.gov.tw/api/ch/law/json` | `ChLaw.json.zip` | 6,136,336 B | 26,210,360 B | `2026/11/27 上午 12:00:00` | 1,351 |
| `ch_order` | `https://law.moj.gov.tw/api/ch/order/json` | `ChOrder.json.zip` | 25,804,137 B | 112,511,475 B | `2026/11/27 上午 12:00:00` | 10,458 |

- **Fetched at**: `2026-12-09T13:55:40+00:00` (recorded in `data/raw/fetch_manifest.json` with SHA-256 digests).
- **Encoding**: Both raw JSON files inside the MOJ ZIP archives are UTF-8 with BOM (`\xef\xbb\xbf`). `fetch_moj.py` decodes with `utf-8-sig` and writes BOM-free UTF-8 JSON.
- **Repealed laws included natively**: Both `ChLaw.json` and `ChOrder.json` already include abolished/repealed laws and orders marked via `LawAbandonNote == "廢"` (100% consistent with `廢止法規＞...` in `LawCategory`; 0 mismatches across all 11,809 records).
- **HTTP quirk**: `law.moj.gov.tw/api/ch/*/json` rejects `HEAD` requests with `405 Method Not Allowed` (`Allow: GET`); use `GET`.

---

## 2. Corpus Statistics

Summary from `data/corpus_stats.json` (generated `data/corpus.json` is 233,954,464 bytes):

| Category | Total Laws | Active (`inForce`) | Repealed (`repealed`) | Total Articles | Active Articles | Deleted Articles | Paragraphs (`項`) | Items (`款`) | Subitems (`目`) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| `憲法` | 9 | 7 | 2 | 218 | 218 | 0 | 295 | 128 | 6 |
| `法律` | 1,342 | 1,022 | 320 | 47,161 | 46,140 | 1,021 | 93,601 | 46,483 | 1,773 |
| `命令` | 10,458 | 7,254 | 3,204 | 174,793 | 172,128 | 2,665 | 315,910 | 287,518 | 53,485 |
| **Total** | **11,809** | **8,283** | **3,526** | **222,172** | **218,486** | **3,686** | **409,806** | **334,129** | **55,264** |

- **Active-only laws (`status == "inForce"`)**: 8,283 laws/orders containing 162,404 articles (159,231 `inForce`, 3,173 `deleted`), 271,788 paragraphs, and 245,919 items.
- **Chapter headers (`ArticleType == "C"`)**: 14,849 total (4,076 in `ChLaw.json`, 10,773 in `ChOrder.json`), converted into `chapter` breadcrumb strings on subsequent articles.
- **Uniqueness invariants verified**:
  - 0 missing or malformed `pcode` values across all 11,809 records.
  - 0 duplicate `pcode` values.
  - 0 duplicate `LawName` values (MOJ disambiguates same-named statutes with date suffixes; see Section 4.1).
  - 0 duplicate `ArticleNo` values within any single law.
  - 0 laws with zero `ArticleType == "A"` articles.
  - 0 `inForce` articles with zero parsed paragraphs.

---

## 3. Exact Schema (`data/corpus.json`)

```json
{
  "fetched_at": "2026-12-09T13:55:40+00:00",
  "sources": [
    {
      "id": "ch_law",
      "url": "https://law.moj.gov.tw/api/ch/law/json",
      "file": "ChLaw.json",
      "moj_update_date": "2026/11/27 上午 12:00:00",
      "record_count": 1351,
      "zip_sha256": "...",
      "json_sha256": "..."
    }
  ],
  "stats": {
    "total_laws": 11809,
    "active_laws": 8283,
    "repealed_laws": 3526,
    "by_category": { "憲法": {}, "法律": {}, "命令": {} },
    "total_articles": 222172,
    "active_articles": 218486,
    "deleted_articles": 3686,
    "total_paragraphs": 409806,
    "total_items": 334129,
    "total_subitems": 55264,
    "total_chapter_headers": 14849
  },
  "laws": [
    {
      "pcode": "B0000001",
      "name": "民法",
      "category": "法律",
      "level": "法律",
      "status": "inForce",
      "modified_date": "20210120",
      "effective_date": "",
      "abandon_note": "",
      "url": "https://law.moj.gov.tw/LawClass/LawAll.aspx?pcode=B0000001",
      "articles": [
        {
          "no": "184",
          "raw_no": "第 184 條",
          "chapter": "第 二 編 債 > 第 一 章 通則 > 第 一 節 債之發生 > 第 五 款 侵權行為",
          "status": "inForce",
          "content": "因故意或過失，不法侵害他人之權利者，負損害賠償責任。...",
          "paragraphs": [
            {
              "num": 1,
              "text": "...",
              "items": [
                {
                  "num": "1",
                  "raw": "一",
                  "text": "...",
                  "subitems": [
                    {
                      "num": "1",
                      "raw": "（一）",
                      "text": "..."
                    }
                  ]
                }
              ]
            }
          ]
        }
      ]
    }
  ]
}
```

### Field Notes

- `laws` is deterministically sorted by `(category_order [憲法, 法律, 命令], pcode)`.
- `law.pcode`: Uppercase 8-character MOJ identifier extracted from `LawURL` (`?pcode=...`).
- `law.category`: `"憲法" | "法律" | "命令"` (exact match with raw `LawLevel`).
- `law.status`: `"repealed"` when `abandon_note` is non-empty (`"廢"`), otherwise `"inForce"`.
- `article.no`: Canonical article number — leading `第`, trailing `條`, and whitespace stripped; fullwidth digits converted to ASCII; `之` / `條之` converted to `-` (e.g. `"第 184-1 條"` -> `"184-1"`, `"1"` -> `"1"`).
- `article.chapter`: Hierarchical `" > "`-joined breadcrumb built from preceding `ArticleType == "C"` entries (`編` -> `章` -> `節` -> `款` -> `目`).
- `article.status`: `"deleted"` if stripped `content` matches `^[（(]?\s*(?:本條)?刪除\s*[）)]?[。\.．]?$`, else `"inForce"`. Deleted articles have `"paragraphs": []`.
- `paragraphs[*]`: 1-indexed `項` (`num`: integer `1..N`), `text` (paragraph body excluding child item lines), and `items` (list of `款`/`類` items).
- `items[*]`: `num` (canonical string integer `"1"`, `"2"`, ...), `raw` (original marker such as `"一"`, `"第一類"`), `text`, and `subitems` (list of `目` subitems).
- `subitems[*]`: `num`, `raw` (`"（一）"`, `"（甲）"`, `"1."`, ...), `text`, and an optional nested `"subitems"` key ONLY when a 4th-level subdivision exists (e.g. `所得稅法 第 17 條` `第一項第二款第三目之7` -> `1.`..`8.`, or `所得稅法 第 14 條` `第三類 -> 一、 -> （一）`).

---

## 4. MOJ Edge Cases & Parsing Rules Discovered

Downstream auditors (`extract_refs.py`, `audit_structure.py`, `audit_outdated.py`, `gen_lean.py`) should account for the following empirical MOJ quirks:

### 4.1 Disambiguating ROC-Date Suffixes in `LawName` (181 laws/orders)
To avoid duplicate `LawName` keys between old repealed acts and newly enacted replacements, MOJ appends parenthetical ROC promulgation dates directly inside `LawName` for **181 laws/orders** — including active major statutes:
- `總統副總統選舉罷免法（新 84.08.09 制定）` (`inForce`) vs `總統副總統選舉罷免法（舊 36.03.31 制定）` (`repealed`)
- `最低工資法（112.12.27制定）` (`inForce`)
- `都市計畫法臺灣省施行細則（89.12.29 訂定）` (`inForce`)

**Action for citation matchers**: Index both the verbatim `name` and a suffix-stripped alias (removing trailing `[（(][^）)]*\d{2,3}\.\d{2}\.\d{2}[^）)]*[）)]`), preferring `inForce` laws when an alias matches both an active and a repealed version.

### 4.2 Bare Numeric `ArticleNo` (698 laws/orders)
While 99.6% of articles use `第 N 條` or `第 N-M 條` (7,250 hyphenated articles, all single-hyphen `第 N-N 條`), **698 laws/orders** (957 articles) use bare numbers `"1"`..`"31"` without `第`/`條`. These are primarily constitutional proclamations (`憲法實施之準備程序`, `全國戒嚴令`, `臺灣地區解嚴令`, `宣告動員戡亂時期終止`), `海關進口稅則`, and legacy administrative rules formatted with `一、`..`N、` points.

### 4.3 Deleted Article Variants (3,686 total)
All deleted articles in the MOJ corpus match one of 5 exact strings:
- `（刪除）`: 3,652
- `（刪除）。`: 30
- `（本條刪除）`: 3
- `(刪除) 。`: 1
- `(刪除)`: 1

### 4.4 Paragraph / Item / Subitem (`項` / `款` / `目`) Parsing Edge Cases
`tools/parse_corpus.py` handles every formatting pattern verified across all 222,172 articles:
1. **Space-delimited Chinese numeral items (`一　...` / `一  ...` / `一 ...`)**: **401 articles** — including **15 articles of the 1947 ROC Constitution** (`中華民國憲法` Arts. 26, 27, 30, 57, 64, 69, 86, 91, 107, 108, 109, 110, 113, 167, 174) and `公務人員協會法 第 12 條` (`十 財產之處分。`) — use fullwidth or ASCII space(s) instead of `、` after the numeral.
2. **Compound-numeral prose guard**: Unindented lines starting with prose compounds like `一、二等親` or `一、二審` are NOT misclassified as item `一、`.
3. **Indented continuation lines (35,807 lines)**: Legacy MOJ dumps hard-wrap long item/paragraph text with 1–8 leading spaces (e.g. `行政院原住民族委員會組織條例`, `宣誓條例 第 6 條`, `地方制度法 第 20 條`, `所得稅法 第 4 條`, `印花稅法 第 6/7 條`). Any indented non-marker line attaches to the active node and never creates a spurious `項`.
4. **Sandwiched continuation paragraphs inside lists**: Unindented prose lines occurring strictly between item `k` and item `k+1` (without resetting to item `1`) — such as explanatory clauses inside `所得稅法 第 14 條` (`第一類`..`第十類` and `第九類` item `一、` -> `二、`) — attach to item `k` rather than splitting a new `項`.
5. **`第X類` item enumerations**: `土地法 第 2 條` (`第一類`..`第四類`), `所得稅法 第 14 條` (`第一類`..`第十類`), and `海關進口稅則` (`第 1 類`..`第 21 類`) parse as items of their enclosing paragraph.
6. **Heavenly Stems (`甲、乙、丙...` / `（甲）（乙）`)**: Indented `甲、`..`庚、` (`海上捕獲條例 第 25 條`) and parenthesized `（甲）`..`（丙）` (`海關進口稅則`) parse as subitems, while unindented prose like `乙、丙類調頻廣播電臺...` (`無線廣播電視電臺設置使用管理辦法 第 4 條`) remains a regular paragraph.
7. **ASCII tables & fraction formulas**: 8,422 box-drawing lines (`┌┬┐│─...`, e.g. `行刑累進處遇條例 第 19 條`) and multi-line ASCII fraction formulas (`立法院各委員會組織法 第 3-3 條`, `加值型及非加值型營業稅法 第 15-1 條`) stay attached to their enclosing paragraph/item.

### 4.5 Notable Raw MOJ Text Quirks & Curiosities
- **Constitutional entries still marked `inForce` (`LawAbandonNote == ""`)**: `A0000015 全國戒嚴令`, `A0000004 訓政結束程序法`, `A0000003 憲法實施之準備程序`, plus `戒嚴法` (last modified `19490114`).
- **Duplicated chapter prefix typos in official MOJ headers**: `第 第 九 章 屠宰工作`, `第 第 十 章 外展農務工作`, `第 第 十一 章 農林牧或養殖漁業工作`.
- **Active statutes whose single-line Paragraph 1 references `前項`**: `社會工作師法 第 43 條`, `動產擔保交易法 第 36 條`, `少年觀護所設置及實施通則 第 33 條`, `國際機場園區發展條例 第 29 條`, `有線廣播電視法 第 10 條` (verified verbatim in raw MOJ `ChLaw.json`).

---

## 5. Verification Summary

`data/corpus.json` passed 22/22 automated structural assertions against verbatim MOJ text across `中華民國憲法` (Arts. 57, 107, 108, 174), `民法` (Arts. 184, 195, 1052, 1138), `中華民國刑法` (Arts. 10, 185-3, 339-4), `勞動基準法` (Arts. 2, 11, 12, 24, 30, 32), `所得稅法` (Arts. 4, 14, 17), `土地法` (Art. 2), and `立法院各委員會組織法` (Art. 3-3), plus full-corpus self-citation and over-split audits (maximum paragraph count across all active `憲法`/`法律` is 15, matching `道路交通管理處罰條例 第 35 條` and `企業併購法 第 27 條`).
