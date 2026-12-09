# REPORT — Formal Verification & Automated Audit of Taiwan (ROC) Laws

> **Corpus snapshot**: Ministry of Justice (全國法規資料庫, `law.moj.gov.tw`), `UpdateDate = 2026/11/27`, fetched `2026-12-09`.
> **Toolchain**: Lean 4 (`leanprover/lean4:v4.19.0`), Python 3.
> **Detailed Sub-Reports**:
> - [`docs/data-schema.md`](docs/data-schema.md) — corpus ingestion & MOJ parsing quirks
> - [`results/structural_report.md`](results/structural_report.md) — cross-references, dangling refs, deleted/repealed citations, numbering & text defects
> - [`results/outdated_report.md`](results/outdated_report.md) — defunct & phantom agencies, living fossils, expired deadlines, unamended unconstitutional laws
> - [`results/logic_report.md`](results/logic_report.md) — Lean 4 constitutional deadlock model, `準用` cycles, penalty/currency anomalies, boundary holes & Bill Linter

---

## 1. Corpus & Formalization Summary

| Metric | Count |
|---|---:|
| Total MOJ laws & orders ingested (`inForce` + `repealed`) | **11,809** (8,283 active / 3,526 repealed) |
| Total articles ingested | **222,172** (218,486 active / 3,686 deleted) |
| Active laws & orders audited (`憲法` / `法律` / `命令`) | **8,283** (7 / 1,022 / 7,254) |
| Active articles audited | **159,231** (plus 3,173 deleted articles in active laws) |
| Statutory citations extracted | **226,568** |
| Verified in-force citations (`refs_verified.jsonl`) | **224,185** (98.95%) |
| Deduplicated structural faults (`structural_faults.json`) | **1,849** (1 憲法 / 396 法律 / 1,452 命令) |
| Outdated / defunct / unconstitutional findings (`outdated_faults.json`) | **1,476** (1,152 live / 324 historical across 689 laws) |
| Directed article-level `準用` edges analyzed | **10,407** across 931 law pairs |
| Lean 4 files & kernel-checked theorems | **176 files · 4,411 theorems** (0 `sorry`, 0 `native_decide`, 0 custom axioms) |
| — Laws / articles formalized in `TwLaw/Generated/Laws/` | **2,408 laws · 77,026 articles** (142 sorted-index proofs) |
| — Cross-references kernel-proved in `TwLaw/Generated/Refs/` | **65,000 refs** (1,198 batch theorems) |
| — Fault certificates kernel-proved in `TwLaw/Generated/Faults/` | **3,001 faults** |
| — Constitutional deadlock theorems in `TwLaw/Constitution/Deadlock.lean` | **24 theorems** |

---

## 2. Fault Breakdown Across All Audits

### 2.1 Structural & Cross-Reference Faults (`1,849` total)

| Kind | 憲法 | 法律 | 命令 | Total | Description |
|---|---:|---:|---:|---:|---|
| `danglingItem` | 0 | 81 | 493 | **574** | Cites a `款`/`目` that does not exist in target article/paragraph |
| `refToRepealed` | 1 | 107 | 256 | **364** | Active law/order cites a repealed (`廢止`) law/order |
| `danglingParagraph` | 0 | 69 | 207 | **276** | Cites `第N項` exceeding target article's actual paragraph count |
| `danglingArticle` | 0 | 64 | 202 | **266** | Cites a `第X條` / `第X條之Y` that does not exist in target law |
| `refToDeleted` | 0 | 52 | 153 | **205** | Active article cites a `（刪除）` (deleted) article |
| `selfRef` | 0 | 11 | 77 | **88** | `前項`/`前三項` inside Paragraph 1 or invalid self-citation |
| `danglingLaw` | 0 | 12 | 25 | **37** | Cites an unknown, renamed, or typo'd law name |
| `textAnomaly` | 0 | 0 | 20 | **20** | Official MOJ repeated words (`第 第`, `規定規定`, `第一項項`, `之之`) |
| `unbalancedParens` | 0 | 0 | 12 | **12** | Unbalanced `（`/`）` or `「`/`」` (Lean `checkBalanced`-decidable) |
| `duplicateNumber` | 0 | 0 | 5 | **5** | Duplicate `款`/`目` numbering (e.g. `六、七、六、九`) |
| `numberingGap` | 0 | 0 | 2 | **2** | Skipped `款` numbering (`四→六`, `六→八`) |

### 2.2 Currency, Defunct Agencies & Constitutionality (`1,476` total)

| Kind | Total | Live Authority / Substantive | Historical / Transitional | 憲法 | 法律 | 命令 |
|---|---:|---:|---:|---:|---:|---:|
| `outdatedAgency` | **1,075** | **931** | 144 | 35 | 399 | 641 |
| `expiredDeadline` | **46** | **46** | 0 | 0 | 6 | 40 |
| `archaicRelic` | **314** | **134** | 180 | 13 | 182 | 119 |
| `heldUnconstitutional` | **41** | **41** | 0 | 0 | 40 | 1 |

### 2.3 Formal Logic & Semantic Anomalies

| Category | Verified Result |
|---|---|
| Lean 4 ROC Constitutional Deadlock Proofs | **24 theorems** (passive-dissolution trap, Court quorum paralysis, CCPA §30(5)-(6) recusal paradox, Art. 37 vs. Art. 72 contradiction, coupled crisis) |
| Mutual `準用` SCC cycles | **2** (`法院組織法 §86 ↔ §94`, `金融機構執行共同申報及盡職審查作業辦法 §37 ↔ §38`) |
| Deepest verified `準用` chains | **5 hops** (3 chains across up to 3 statutes) |
| Active `法律` mixing legacy silver-dollar `元` & `新臺幣` fines | **9 statutes** (`立法院職權行使法`, `勞工保險條例`, `自來水法`, `水利法`, `建築法`, `平均地權條例`, `下水道法`, `鐵路法`, `動物保護法`) |
| Active `法律` with exclusive legacy silver-dollar `元` fines | **14 statutes** (incl. `民法 §33/§43`, `破產法 §153`, `自衛槍枝管理條例 §17/§18`, `強迫入學條例 §9`) |
| Exact `< N` / `> N` threshold boundary holes | **9 highlighted strict holes** (`所得稅法 §14` 退職所得 `== 30萬×年資`, `專利審查官資格條例 §6`, etc.) |
| Conflicting `≤ N` / `≥ N` tier overlaps | `多層次傳銷保護機構設立及管理辦法 §21` (`== 500萬元` hits both NT$20k and NT$10k tiers!) |
| Self-contradictory `超過/逾 X 以上` phrasing | **113** occurrences (**27** in active `法律`, incl. `憲法訴訟法 §30`, `道交條例 §86`, `土地稅法 §16/§33`) |

---

## 3. Most Interesting Verbatim Findings

1. **`民法 §1053` (`danglingItem`)**: Still cites `前條第一款、第二款`, pointing since 2009 to `§1052-1` which has zero items.
2. **`大眾捷運法 §7` (`danglingLaw`, mod `2026-01-14`)**: Literally writes **`都巿計畫法`** with U+5DFF `巿` (*fú*) instead of U+5E02 `市` (*shì*).
3. **3 Phantom Ministries That Never Existed**: `交通及建設部`, `經濟及能源部`, and `環境資源部` still exercise live statutory power in `國家發展委員會組織法 §3`, `金融監督管理委員會組織法 §9`, and `國營港務股份有限公司設置條例` (§1/2/5/7/11).
4. **41 Unamended Unconstitutional Articles**: Including `監督寺廟條例` & `耕地三七五減租條例` (void since 2006), `集會遊行法` (void since 2015), `刑法` §47/§48/§90/§140/§141-1, `勞基法` §49, `立法院職權行使法` (17 arts), `憲法訴訟法` §4/§30/§95 (114年憲判字第1號), `入出國及移民法` §56/§79 (115年憲判字第7號).
5. **`刑事訴訟法 §284-1` (`danglingArticle`, mod `2026-05-13`)**: Still cites non-existent `洗錢防制法 §15-1` (renumbered in July 2024).
6. **`證券交易法 §28-3` & `金融控股公司法 §24/§26` (`danglingParagraph`)**: Still cite `公司法 §156(6)-(7)` and `§163(2)` eight years after the 2018 Company Act overhaul removed them.
7. **`中華民國刑法施行法 §9` & `民法親屬編施行法 §5` (`refToDeleted`)**: Still reference deleted `刑法 §239` (adultery) and deleted `民法 §987` (women's 6-month remarriage waiting period).
8. **`銀行法 §108(1)(4)` (`selfRef`)**: Writes `前三項` inside Paragraph 1 Item 4 (meant `前三款`).
9. **`所得稅法 §14` 第九類 & `憲法訴訟法 §30(5)-(6)`**: Exact mathematical holes (`30萬元×年資` falls between `未達` and `超過`; `R > 7 ∧ S - R ≥ 7` has zero solutions for any `S ≤ 14`, proved in Lean 4!).
10. **1934 Boxer Indemnity Bonds (`民國二十三年六釐英金庚款公債條例`) & 1949 `全國戒嚴令`**: Still marked `inForce` in the official MOJ database, citing the 1938-abolished `鐵道部`, `國民政府`, and the 1991-repealed `動員戡亂時期臨時條款`.
