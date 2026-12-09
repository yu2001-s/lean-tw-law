# lean-tw-law — 臺灣現行法規 Lean 4 形式化驗證與自動化稽核

[![Verify Lean 4 Proofs](https://github.com/yu2001-s/lean-tw-law/actions/workflows/verify-lean.yml/badge.svg)](https://github.com/yu2001-s/lean-tw-law/actions/workflows/verify-lean.yml)

Formal verification and automated structural, institutional, and logical audit of **Taiwan (Republic of China) laws in force** in **Lean 4**, inspired by [`lexifina/lean-us-law`](https://github.com/lexifina/lean-us-law).

Every finding in this repository is grounded verbatim in the official Ministry of Justice (法務部全國法規資料庫, `law.moj.gov.tw`) Open Data snapshot (`UpdateDate: 2026/11/27`, fetched `2026-12-09`), with direct links to the official statutes.

> **Full executive write-up**: [`REPORT.md`](REPORT.md)
> **Detailed audit reports**:
> - Cross-references & structural bugs: [`results/structural_report.md`](results/structural_report.md)
> - Defunct/phantom ministries, living fossils & unamended unconstitutional articles: [`results/outdated_report.md`](results/outdated_report.md)
> - Constitutional deadlock Lean 4 proofs, `準用` cycles, boundary holes & Bill Linter: [`results/logic_report.md`](results/logic_report.md)

---

## Corpus Coverage (`law.moj.gov.tw`, 2026-11-27)

| Category | Total Laws | In Force (`現行`) | Repealed (`廢止`) | Active Articles | Deleted Articles (`刪除`) | Paragraphs (`項`) | Items (`款`) |
|---|---:|---:|---:|---:|---:|---:|---:|
| 憲法 (Constitutional) | 9 | 7 | 2 | 218 | 0 | 295 | 128 |
| 法律 (Statutes) | 1,342 | 1,022 | 320 | 46,140 | 1,021 | 93,601 | 46,483 |
| 命令 (Regulations / Orders) | 10,458 | 7,254 | 3,204 | 172,128 | 2,665 | 315,910 | 287,518 |
| **Total Registry** | **11,809** | **8,283** | **3,526** | **218,486** | **3,686** | **409,806** | **334,129** |

Active-only corpus audited: **8,283 active laws & orders** (**159,231 active articles**, **3,173 deleted articles**, **271,788 paragraphs**, **245,919 items**).

---

## Lean 4 Formalization (`TwLaw`, Lean `v4.19.0`)

**176 Lean 4 files · 4,411 theorems · 0 `sorry` · 0 `native_decide` · 0 custom axioms.**

| Layer | Directory | Files | Theorems | What Lean's Kernel Checks |
|---|---|---:|---:|---|
| **Kernel** | [`TwLaw/Kernel/`](TwLaw/Kernel/) | 4 | 46 | Data model (`Law`, `Art`, `Loc`, `Ref`, `Index`, `Fault`, `Evidence`), soundness proofs (`Loc.valid_has`, `Ref.ok_sound`, `Fault.*_sound`) |
| **Constitutional Model** | [`TwLaw/Constitution/Deadlock.lean`](TwLaw/Constitution/Deadlock.lean) | 1 | 24 | "Gödel's Loophole: Taiwan Edition" — formal proofs of passive-dissolution asymmetric deadlock, Constitutional Court quorum paralysis + §30(5)-(6) recusal paradox, Art. 37 vs. Art. 72 countersignature contradiction, and coupled crisis |
| **Corpus Structure** | [`TwLaw/Generated/Laws/`](TwLaw/Generated/Laws/) | 56 | 142 | 2,408 laws & 77,026 articles (all 憲法 + 法律 + fault/ref-participating orders) with kernel-checked sorted article indices |
| **Proved References** | [`TwLaw/Generated/Refs/`](TwLaw/Generated/Refs/) | 91 | 1,198 | **65,000** real Taiwan cross-references proved by `decide` to resolve to existing, in-force provisions |
| **Fault Certificates** | [`TwLaw/Generated/Faults/`](TwLaw/Generated/Faults/) | 18 | 3,001 | **3,001** fault certificates (`danglingArticle`, `danglingParagraph`, `danglingItem`, `refToDeleted`, `refToRepealed`, `selfRef`, `unbalancedParens`, `outdatedAgency`, `heldUnconstitutional`, etc.) |

---

## Headline Findings (All Verified Verbatim Against Official Text)

1. **Civil Code § 1053's 17-year-old broken `前條`**: `民法 §1053` still cites `前條第一款、第二款`, which has pointed to **`§1052-1` (zero items!)** ever since §1052-1 was inserted in 2009.
2. **Unicode lookalike typo in an active 2026 statute**: `大眾捷運法 §7` (amended `2026-01-14`) prints **`都巿計畫法`** using U+5DFF **`巿`** (*fú*, "apron") instead of U+5E02 **`市`** (*shì*, "city").
3. **3 Phantom Ministries That Never Existed in ROC History**: `交通及建設部`, `經濟及能源部`, and `環境資源部` (proposed in 2010 restructuring, never established) still hold **live statutory authority** in `國家發展委員會組織法 §3`, `金融監督管理委員會組織法 §9`, and `國營港務股份有限公司設置條例` (7 articles!).
4. **41 Unamended Unconstitutional Articles Still On The Books**: Across 14 active laws (`監督寺廟條例` & `耕地三七五減租條例` 20+ yrs unamended; `集會遊行法` 11+ yrs; `刑法` STILL carrying 5 struck-down articles: §47, §48, §90 強制工作, §140 侮辱職務罪, §141-1 藐視國會罪; `勞基法 §49` 釋字807; `憲法訴訟法 §4/§30/§95` 114年憲判字第1號; `入出國及移民法 §56/§79` 115年憲判字第7號).
5. **Exact Mathematical Boundary Holes (`< N` and `> N`, omitting `== N`)**:
   - `所得稅法 §14` 第九類（退職所得） omits exact **`30萬元 × 年資`** (`未達` vs `超過`).
   - `專利審查官資格條例 §6` omits **`3年`** and **`5年`**.
   - `多層次傳銷保護機構設立及管理辦法 §21` makes annual revenue of **`== 500萬元`** match **both** NT$20,000 and NT$10,000 fee tiers!
   - `憲法訴訟法 §30(5)-(6)` (`R > 7 ∧ S - R ≥ 7`) proved in Lean 4 to have **zero solutions** with even 1 vacancy (`S ≤ 14`) and a unique point `(15, 8, 7)` at full strength.
6. **Mutual `準用` Cycles & 5-Hop Chains**: Verified article-level SCC cycles in `法院組織法 §86 ↔ §94` and `金融機構執行共同申報及盡職審查作業辦法 §37 ↔ §38`, plus 3 verified **5-hop `準用` chains** (e.g., `投保法 §10-2 → 證交法 §165-1 → §14-4 → 公司法 §227 → §196 → §29`).
7. **Museum-Grade Living Fossils Still `inForce`**: `1934` £1.5M Boxer Indemnity railway bonds signed by the 1938-abolished **`鐵道部`** (`民國二十三年六釐英金庚款公債條例`), `1946` `國父陵園管理委員會組織條例` (under `國民政府`), `1947` `訓政結束程序法`, `1949` `全國戒嚴令` (citing repealed `動員戡亂時期臨時條款`), and **9 active statutes** mixing legacy silver-dollar `元` fines (3× NTD) and `新臺幣` fines in the same statute!
8. **Impossible `前項` in Paragraph 1 & Drafting Slips**: `銀行法 §108(1)(4)` writes `前三項` inside Paragraph 1 Item 4 (meant `前三款`); `農地重劃條例施行細則 §28` numbers its items `六、七、六、九`; `用戶用電設備裝置規則 §712` skips `五、`; 12 unbalanced parentheses/brackets; 20 repeated-word typos (`第 第 九章`, `規定規定`, `第一項項`, `之之`).

---

## Legislative Yuan Bill Linter (`tools/lint_bill.py`)

Lint a proposed Taiwan statutory amendment draft against the entire 8,283-law corpus before Legislative Yuan reading:

```bash
python3 tools/lint_bill.py --bill tests/demo_bills/01_delete_civil_1138.json
python3 tools/lint_bill.py --bill tests/demo_bills/02_shrink_lsa_56_and_delete_11.json
python3 tools/lint_bill.py --bill tests/demo_bills/03_buggy_draft_bill.json
```

Computes **reverse blast radius** (every law & order nationwide whose citations would break), **forward citation validity**, **defunct agencies**, **archaic currency**, **inverted penalty ranges**, **threshold boundary holes**, **unbalanced brackets**, and **numbering gaps**.

---

## Reproducing the Pipeline

```bash
# 1. Fetch official MOJ Open Data & build normalized corpus (data/corpus.json)
python3 tools/fetch_moj.py
python3 tools/parse_corpus.py

# 2. Run all three automated audits
python3 tools/extract_refs.py
python3 tools/audit_structure.py
python3 tools/audit_outdated.py
python3 tools/audit_logic.py

# 3. Regenerate Lean 4 modules from corpus + verified outputs
python3 tools/gen_lean.py

# 4. Verify all 4,411 Lean 4 theorems (locally or via cloudrun / GitHub Actions)
python3 tests/test_kernel.py
# Or offload to cloud VM:
cloudrun run -- 'set -o pipefail; python3 tests/test_kernel.py | tee results/lean_verification.txt'
```

## Licence

MIT / CC0 for code & analysis; quoted statutory texts are official public legal texts of the Republic of China (Taiwan) published by the Ministry of Justice (`law.moj.gov.tw`, not subject to copyright under Article 9 of the Copyright Act / 著作權法第 9 條).
