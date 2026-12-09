# Formal Logic, Constitutional Model & Bill Linter Audit Report (`lean-tw-law`)

> **Corpus snapshot**: Taiwan Ministry of Justice (全國法規資料庫) Open Data (`UpdateDate: 2026/11/27`, fetched `2026-12-09`) — **8,283 active laws & orders** (`7` 憲法, `1,022` 法律, `7,254` 命令; `159,231` active articles) out of `11,809` total records.  
> **Lean 4 verification**: `leanprover/lean4:v4.19.0`, `TwLaw/Constitution/Deadlock.lean` — **24 kernel-verified theorems**, **0 `sorry`**, **0 `native_decide`**, **0 custom axioms**.

---

## Executive Summary

| Track / Audit Dimension | Metric | Verified Count |
|---|---|---:|
| **Track A: Constitutional Formalization** | Kernel-proved Lean 4 theorems (`TwLaw.Constitution`) | **24** (0 `sorry`, 0 `native_decide`) |
| **Track B.1: `準用` Reference Graph** | Directed article-level / law-level `準用` edges (merged w/ `refs_verified.jsonl`) | **10,407** / **931** |
| **Track B.1: Circular `準用` Cycles** | Verified article-level SCC cycles (`法律` / `命令`) | **2** (`1` 法律 + `1` 命令) |
| **Track B.1: Deepest `準用` Chain** | Maximum verified simple `準用` hop depth | **5 hops** (3 verified 5-hop chains) |
| **Track B.2: Fine & Term Ranges** | Fine ranges / prison-term ranges parsed (`min >= max`) | **2,479** / **625** (`0` inverted) |
| **Track B.2: Mixed-Currency Statutes** | Active `法律` mixing legacy `元` (銀元) & `新臺幣` fines (no umbrella clause) | **9** statutes |
| **Track B.2: Legacy Silver-Dollar Statutes** | Active `法律` with legacy `元` fines only (excluding umbrella NTD laws) | **14** statutes |
| **Track B.3: Threshold Boundary Holes** | Exact `< N` and `> N` gaps omitting `== N` (`法律` / `命令`) | **30** raw (`6` 法律, `24` 命令; **9** confirmed strict holes highlighted) |
| **Track B.3: Condition-Tier Overlaps** | Adjacent numbered brackets with `<= N` and `>= N` | **43** (`多層次傳銷保護機構設立及管理辦法 §21` dual-fee conflict verified) |
| **Track B.3: Self-Contradictory Bounds** | `超過/逾 X 以上` or `未滿 X 以下` phrases (`法律` / total) | **27** 法律 / **113** total |
| **Track B.4: Bill Linter Demo Suite** | Real CLI runs across `tests/demo_bills/` (3 draft bills) | **3/3** verified (`56` + `22` blast-radius breaks, `13` drafting bugs caught) |

---

## Track A — "Gödel's Loophole: Taiwan Edition" (`TwLaw/Constitution/Deadlock.lean`)

Inspired by `lexifina/lean-us-law`'s `Godel/` formalization of the US Constitution, `TwLaw/Constitution/Deadlock.lean` models key institutional mechanics of the **ROC Constitution (中華民國憲法)**, **Additional Articles (中華民國憲法增修條文, 7th revision, 2005)**, and **Constitutional Court Procedure Act (憲法訴訟法, Jan. 23, 2025 amendment as recorded in MOJ)** as exact finite-state transition systems and deontic constraints in Lean 4 (`Init`-only, zero external dependencies).

### Summary of 24 Kernel-Verified Theorems

| Section | Constitutional / Statutory Basis | Key Theorems | Formal Result |
|---|---|---|---|
| **Part 1: Asymmetric Executive–Legislative Deadlock** | 增修條文第2條第5項、第3條第2項第2款、第3款 | `no_unilateral_dissolution`, `no_executive_exit_from_override`, `asymmetric_deadlock_reachable`, `unbounded_override_cycle`, `emergency_blocks_dissolution`, `active_dissolution_escapes_deadlock` | Because dissolution is strictly **passive** (gated on a passed LY vote of no confidence `不信任案`), if LY never files no-confidence, the President/Executive has **no lawful unilateral exit** (`s.dissolved = false` on all traces). Repeated pass → reconsideration → override → accept forms an **unbounded cycle** (`∀ k : Nat`, `deadlockCycles = k` is reachable with `dissolved = false`). Even after no-confidence, martial law/emergency decrees block dissolution (Add. Art. 2(5)). By contrast, parameterizing the rule to `activeAllowed` (e.g. French Art. 12) yields a 1-step lawful exit. |
| **Part 2: Constitutional Court Quorum Paralysis** | 增修條文第5條第1–2項、憲法訴訟法第30條第2–6項 (2025) | `court_invariant_le_max`, `court_paralysis_reachable`, `court_paralysis_absorbing`, `unconst_ruling_impossible_in_paralysis`, `fixed_quorum_paralysis_iff`, `relative_quorum_prevents_paralysis`, `holdover_eliminates_paralysis` | Under the 2025 fixed floor (`participationQuorum = 10`, `unconstQuorum = 9`, `maxJustices = 15`), staggered 8-year term expirations (e.g., 7 expirations: `15 → 8`) reach `sitting = 8 < 10`. Once `sitting < Q`, persistent LY confirmation refusal (`NoLYConfirmation`) traps the Court in an **absorbing paralysis state** (`sitting` monotonically non-increasing, `canAdjudicate = false`, `pendingChallenges` never decreases). Proves two minimal institutional fixes: **(A) Relative quorum** (`⌈2/3·n⌉ ≤ n` for all `n ≥ 1`, pre-2025 `現有總額` rule), and **(B) Holdover clause (留任條款, cf. Germany BVerfGG § 4(4))** — keeping `Q = 10` unchanged while guarding `termExpires` so `sitting - k ≥ Q` makes `canAdjudicate = true` a **global inductive invariant** across all traces. |
| **Part 2 (Bonus): CCPA § 30 Para. 5–6 Recusal Paradox** | 憲法訴訟法第30條第5項、第6項 (2025 MOJ text) | `ccpa_art30_recusal_unsatisfiable_with_any_vacancy`, `ccpa_art30_recusal_unique_solution_at_15` | Verbatim text of Art. 30(5) triggers the recusal exception when recused justices `R` are `超過七人以上` (strictly `R > 7`, i.e., `R ≥ 8`), while Art. 30(6) prohibits adjudication whenever unrecused justices `S - R < 7` (`S - R ≥ 7`). Combined with `S ≤ 15` (Add. Art. 5(1)): with **even 1 vacancy** (`S ≤ 14`), **no integer `R` satisfies both clauses (`False`)**; at full strength (`S = 15`), there is **exactly one** valid point: `S = 15, R = 8, S - R = 7`. |
| **Part 3: Countersignature vs. Promulgation Tension** | 憲法第37條、第72條、增修條文第2條第2項 | `statute_not_exempt_from_countersignature`, `promulgation_countersignature_contradiction`, `obligation_forces_countersignature` | Add. Art. 2(2) exempts appointment/dismissal orders and LY dissolution orders from Art. 37 countersignature, but **not** statute promulgation (`exemptFromArt37 .statutePromulgation = false`). Once reconsideration is overridden/exhausted, Art. 72 (`must promulgate within 10 days`) and Art. 37 (`promulgation requires Premier countersignature`) are **mutually unsatisfiable** (`¬ ∃ o, ...`) if the Premier withholds countersignature; conversely, joint compliance logically forces `countersignedByPremier = true`. |
| **Part 4: Combined Deadlock Without Judicial Arbiter** | All of the above coupled in `ConstitutionalSystem` | `combined_deadlock_no_judicial_arbiter` | Proves existence of a lawfully reachable joint state from normal peacetime institutions where simultaneously: (1) an overridden bill cannot be escaped by unilateral dissolution, (2) withheld countersignature triggers the Art. 37 vs. Art. 72 contradiction, and (3) the Constitutional Court is trapped in absorbing quorum paralysis with no judicial arbiter to resolve the dispute. |

### Axiom Audit (`lean --stdin`)

All 24 theorems compile cleanly via `lake build TwLaw.Constitution.Deadlock` with exit code `0`, depending solely on Lean 4's standard core (`propext`, `Quot.sound`, `Classical.choice`; 9 theorems depend on **no axioms at all**). Zero `sorry`, zero `native_decide`, zero custom axioms.

---

## Track B.1 — Circular `準用` (Mutatis Mutandis) Cycles & Deepest Chains

Scanning all **8,283 active laws & orders** and merging `@ref-auditor`'s verified `準用` edges (`results/refs_verified.jsonl`) yielded **10,407 directed article-level `準用` edges** and **931 directed law-level `準用` edges** (with negative `不準用`/`不得準用` guards, parent-statute resolution for `本法` inside administrative orders, and `同法` resolution to the preceding named statute).

### 1. Verified Article-Level `準用` Cycles (Tarjan SCCs)

Exactly **2** genuine mutual `準用` cycles exist across the entire active Taiwan legal corpus — **1 inside a major statute (`法律`)** and **1 inside an administrative regulation (`命令`)**, both 100% verified verbatim against `data/corpus.json`:

#### Cycle 1 (Statute — `法律`): `法院組織法` (A0010053) § 86 ↔ § 94
- **§ 86 → § 94** (`法院組織法` 第 86 條第 3 項, mod `20260513`):
  > 「第八十四條第四項、第八十八條、第八十九條、第九十一條、**第九十四條**及第九十五條之規定，於前項行公開程序之法庭**準用之**。」
- **§ 94 → § 86** (`法院組織法` 第 94 條, mod `20260513`):
  > 「**第八十四條至第九十三條**有關審判長之規定，於受命法官、受託法官執行職務時**準用之**。」
- **Why it cycles**: § 94 pulls in the entire range § 84–§ 93 (which includes § 86), while § 86(3) explicitly mutatis-mutandis applies § 94 to remote-broadcast public courtrooms (`法庭空間無法容納合理人數時，法院得以科技設備...`).
- Link: <https://law.moj.gov.tw/LawClass/LawAll.aspx?pcode=A0010053>

#### Cycle 2 (Regulation — `命令`): `金融機構執行共同申報及盡職審查作業辦法` (G0340147) § 37 ↔ § 38
- **§ 37 → § 38** (第 37 條第 2 項, mod `20210525`):
  > 「依前條第一項第二款審查帳戶持有人電子紀錄僅有該款第六目所定指標者，**準用第三十八條第三項**規定審查紙本紀錄……」
- **§ 38 → § 37** (第 38 條第 4 項, mod `20210525`):
  > 「對高資產帳戶之電子紀錄搜尋及紙本紀錄搜尋結果，**準用第三十七條**規定。」
- **Why it cycles**: Taiwan's OECD Common Reporting Standard (CRS) due-diligence rule creates a direct article-level mutual recursion between low-value account electronic-record review (§ 37 → § 38(3) paper search) and high-value account search-result evaluation (§ 38(4) → § 37).
- Link: <https://law.moj.gov.tw/LawClass/LawAll.aspx?pcode=G0340147>

### 2. Deepest Verified `準用` Chains (5 Hops Across Statutes & Codes)

| Hops | Distinct Laws | Verified `準用` Chain |
|---:|---:|---|
| **5** | **3 statutes** | `證券投資人及期貨交易人保護法 §10-2` → `證券交易法 §165-1` → `證券交易法 §14-4` → `公司法 §227` → `公司法 §196` → `公司法 §29` |
| **5** | **1 code** | `刑事訴訟法 §208` → `§204` → `§215` → `§178` → `§77` → `§71` |
| **5** | **3 laws** | `性侵害犯罪加害人身心治療輔導及教育辦法 §20` → `性侵害犯罪防治法 §7` → `§24` → `刑事訴訟法 §171` → `§166-4` → `§166-3` |
| **4** | **2 statutes** | `家事事件法 §176` → `家事事件法 §107` → `家事事件法 §101` → `民事訴訟法 §380` → `民事訴訟法 §500` |
| **3** | **3 statutes** | `公務員懲戒法 §84` → `行政訴訟法 §272` → `行政訴訟法 §263-4` → `行政法院組織法 §15-4` |
| **3** | **3 laws** | `金融機構接管辦法 §9` → `信用合作社法 §37` → `銀行法 §44-2` → `銀行法 §62-2` |

> Tracing a single shareholder-protection rule in `證券投資人及期貨交易人保護法 §10-2` requires jumping through **five consecutive `準用` indirections across three separate statutes** (`投保法 → 證交法 → 公司法`) before terminating at the bailout-compensation restriction in `公司法 §29(2)`! Likewise, tracing institutional expert appraisal in `刑事訴訟法 §208` hops **five times** (`§208 → §204 → §215 → §178 → §77 → §71`) to reach summons signature rules!

---

## Track B.2 — Penalty, Fine, Imprisonment & Currency Anomalies

Across all 8,283 active laws & orders, `tools/audit_logic.py` parsed **2,479 monetary fine ranges** (`罰鍰`/`罰金`/`怠金`) and **625 imprisonment/detention ranges** (`有期徒刑`/`拘役`).

- **Inverted Ranges (`min >= max`)**: **0** inverted fine ranges and **0** inverted imprisonment ranges in active text — Taiwan's statutory drafters maintain clean numeric ordering on `以上...以下` penalty pairs.
- **Criminal Code Art. 33 Bounds**: **0** active `有期徒刑` ranges below 2 months and **0** `拘役` ranges exceeding 120 days.

### 1. Nine Active Statutes Mixing Legacy Silver-Dollar `元` and `新臺幣` Fines (Same Statute!)

Under the **現行法規所定貨幣單位折算新臺幣條例 § 2** (`現行法規所定金額之貨幣單位為圓、銀元或元者，以新臺幣元之三倍折算之`), any fine written in bare `元` without `新臺幣` (and without a statutory NTD umbrella clause like `所得稅法 §6`, `遺產及贈與稅法 §12`, or `刑法施行法 §1-1`) legally denotes **silver dollars (`銀元`) worth 3× NTD**.

Remarkably, **9 active `法律` statutes** — several amended as recently as **2024–2026** — mix **unconverted bare `元` fines and `新臺幣` fines side by side inside the same statute**:

| Statute (`法律`) | PCode | Modified | Legacy `元` Fines | `新臺幣` Fines | Verbatim Side-by-Side Contrast |
|---|---|---|---:|---:|---|
| **立法院職權行使法** | `A0020058` | `20240624` | 2 | 3 | **§ 25**: 「處被質詢人**二萬元以上二十萬元以下罰鍰**」(omits `新臺幣`!) vs. **§ 30-1** (enacted same day!): 「得處**新臺幣**二萬元以上二十萬元以下之罰鍰」 |
| **勞工保險條例** | `N0050001` | `20260121` | 1 | 1 | **§ 71**: 「處**一百元以上、五百元以下罰鍰**」(100–500 silver dollars = NT$300–1,500) vs. **§ 72** (next article!): 「處**新臺幣**六千元以上一萬八千元以下罰鍰」 |
| **自來水法** | `J0110055` | `20260105` | 14 | 13 | **§ 96**: 「處一年以下有期徒刑、拘役或**五百元以下罰金**」 vs. **§ 97** (next article!): 「併科**新臺幣**一百萬元以下罰金」 |
| **水利法** | `J0110001` | `20231129` | 8 | 30 | **§ 92**: 「處**六千元以上三萬元以下罰鍰**」 vs. **§ 91**: 「併科**新臺幣**一百萬元以下罰金」 |
| **建築法** | `D0070109` | `20220511` | 6 | 12 | **§ 85**: 「處以**六千元以上三萬元以下罰鍰**」 vs. **§ 87**: 「處起造人、承造人或監造人**新臺幣**九千元以下罰鍰」 |
| **平均地權條例** | `D0060009` | `20230208` | 2 | 11 | **§ 83**: 「並得併科**七千元以下罰金**」 vs. **§ 81-2**: 「處**新臺幣**三萬元以上十五萬元以下罰鍰」 |
| **下水道法** | `D0070058` | `20180523` | 1 | 1 | **§ 31**: 「得併科**五千元以上五萬元以下罰金**」 vs. **§ 32**: 「處**新臺幣**一萬元以上十萬元以下罰鍰」 |
| **鐵路法** | `K0030001` | `20260114` | 1 | 22 | **§ 69**: 「處**一千元以上五千元以下罰鍰**」 vs. **§ 65**: 「併科**新臺幣**三百萬元以下罰金」 |
| **動物保護法** | `M0060027` | `20210519` | 1 | 11 | **§ 27-1**: 「科或併科**三萬元以下罰金**」 vs. **§ 25**: 「併科**新臺幣**二十萬元以上二百萬元以下罰金」 |

### 2. Fourteen Active Statutes Using Legacy Silver-Dollar `元` Fines Exclusively

Excluding statutes with an explicit NTD umbrella clause (`所得稅法 §6`, `遺產及贈與稅法 §12`, `中華民國刑法施行法 §1-1`), **14 active `法律` statutes** still state all fines in bare legacy `元` (silver dollars), including:

- **民法 (`B0000001`, mod `20260817`) § 33 & § 43**: 「得處以**五千元以下之罰鍰**」(5,000 silver dollars = NT$15,000)
- **自衛槍枝管理條例 (`D0080037`) § 17 & § 18**: 18 legacy-`元` fines, including 「冒著軍服或警服而持用槍枝者，處**一百元以下罰鍰**」(NT$300!)
- **強迫入學條例 (`H0070002`, mod `20190417`) § 9**: 「處**一百元以下罰鍰**」(NT$300!)
- **破產法 (`B0010006`, mod `20180613`) § 153**: 「處一年以下有期徒刑、拘役或**五百元以下之罰金**」
- **勞動契約法 (`N0030010`, enacted `19361225`) § 41**: 「得處以**五十元以下之罰鍰**」(and § 43 carries the official note `「附註」：本法尚未命令施行。` — 90 years unimplemented yet still `inForce` on MOJ!)
- Plus: `要塞堡壘地帶法 §9` (`500元`), `國家公園法 §24` (`1,000元`), `職工福利金條例 §11` (`1,000元`), `印花稅法 §23` (`1,000元`), `農地重劃條例 §39` (`2,000元`), `耕地三七五減租條例 §23` (`400–4,000元`), `原子能法 §30` (`10,000元`), `優生保健法 §12` (`10,000–30,000元`), `礦場安全法 §40` (`50,000元`).

---

## Track B.3 — Numeric Threshold Gaps, Overlaps & Self-Contradictory Boundaries

Under Taiwan statutory drafting conventions (codified in `中華民國刑法 §10(1)`: `稱以上、以下、以內者，俱連本數或本刑計算`), `以上`/`以下`/`以內` are **inclusive** (`≥`, `≤`), whereas `未滿`/`未達`/`不滿` and `超過`/`逾` are **strictly exclusive** (`<`, `>`). Pairing `< N` with `> N` creates an **exact boundary hole at `== N`**; pairing `≤ N` with `≥ N` across mutually exclusive brackets creates a **dual-match overlap at `== N`**.

### 1. Verified Exact Boundary Holes (`< N` and `> N`, Omitting `== N`)

| Category | Law / Regulation (`PCode`) | Art. | Omitted Point | Verbatim Text Proving the Hole |
|---|---|---:|---|---|
| **法律** | **所得稅法** (`G0340003`) | **§ 14** (第九類) | **`30萬元 × 年資`** | `（二）超過十五萬元乘以退職服務年資之金額，未達三十萬元乘以退職服務年資之金額部分，以其半數為所得額。` (`< 300k·Y`) / `（三）超過三十萬元乘以退職服務年資之金額部分，全數為所得額。` (`> 300k·Y`) — exact `300k·Y` falls between `未達` and `超過`! |
| **法律** | **專利審查官資格條例** (`J0070009`) | **§ 6** | **`3年` & `5年`** | Item 1: `年資未滿三年之部分...；年資超過三年之部分...` (`< 3` vs `> 3`)；Item 2: `年資未滿五年之部分...；年資超過五年之部分...` (`< 5` vs `> 5`) |
| **命令** | **青年跨域就業促進補助實施辦法** (`N0090046`) | **§ 11, § 17** | **`20日`** | `其末月期間逾二十日而未滿三十日者，以一個月計算，未滿二十日者不予發給補助。` — if the final month is **exact 20 days**, neither full subsidy nor NT$0 applies! |
| **命令** | **指定徵用設立檢疫隔離場所...補償辦法** (`L0050011`) & **傳染病防治財物徵用...補償辦法** (`L0050022`) | **§ 7 / § 6** | **`15日`** | `徵用期間未滿十五日者，其補償費以十五日計算；逾十五日未達三十日者，其補償費以三十日計算。` — exact **day 15** omitted in both epidemic requisition orders! |
| **命令** | **森林遊樂區環境美化清潔維護費...收費標準** (`M0040042`) | **§ 2** | **`100公頃` & `30萬人次`** | Item 1: `面積逾一百公頃或每年遊客人數逾三十萬人次者：150~300元`；Item 2: `面積逾三十公頃未達一百公頃或每年遊客人數逾十萬人次未達三十萬人次者：100~200元` |
| **命令** | **都市計畫公共設施保留地臨時建築使用辦法** (`D0070003`) | **§ 6** | **`20公尺`** | `二、長度在十公尺以上未滿二十公尺者為三公尺。三、長度逾二十公尺者為五公尺。` |
| **命令** | **建築技術規則建築設計施工編** (`D0070115`) | **§ 121** | **`200 m²` & `600 m²`** | `未達二○○平方公尺者...，超過二○○平方公尺未達六○○平方公尺...，超過六○○平方公尺部份...` |
| **命令** | **菸酒稅稽徵規則** (`G0330022`) | **§ 11** | **`1公斤`** | `每千支重量如逾一公斤應以公斤計算，如未達一公斤應以千支計算。` |
| **命令** | **交通事業人員撫卹規則** (`K0020010`) | **§ 4** | **`10年`** | `領受每月退休金未滿十年因傷病以致死亡者...` vs. `領受每月退休金逾十年死亡者...` |

### 2. Verified Condition-Bracket Overlap (`<= N` and `>= N` with Conflicting Legal Outcomes)

- **`多層次傳銷保護機構設立及管理辦法` (`J0150020`) § 21(2)(一) (年費級距表)**:
  - Tier 9: `9. 營業額五百萬元以上未達五千萬元者：二萬元。` (`≥ 5,000,000` → **NT$20,000**)
  - Tier 10: `10. 新報備及營業額五百萬元以下者：一萬元。` (`≤ 5,000,000` → **NT$10,000**)
  - **Conflict**: A multi-level marketing enterprise with annual revenue of **exact NT$5,000,000** matches **both** Tier 9 (`二萬元`) and Tier 10 (`一萬元`) — contrasting sharply with Paragraph 1 (`保護基金`) of the **very same article**, which used `未達一千萬元` cleanly!
- **`事業提供贈品贈獎額度辦法` (`J0150022`) § 4**:
  - Item 1: `商品或服務價值在新臺幣一百元以上者，為商品或服務價值之二分之一。` (`≥ 100`)
  - Item 2: `商品或服務價值在新臺幣一百元以下者，為新臺幣五十元。` (`≤ 100`)
  - Overlaps at `== 100元`, though fortuitously continuous (`100 / 2 = 50`).

### 3. Self-Contradictory Boundary Phrasing (`超過/逾 X 以上` / `未滿 X 以下`)

Across all active laws & orders, **113 occurrences** (**27 in `法律` statutes**) combine a strict inequality (`超過`/`逾` = `>`) with an inclusive modifier (`以上` = `≥`) on the same number:
- **`憲法訴訟法` (`A0030159`) § 30(5)**: 「迴避之大法官人數**超過七人以上**時」 — directly creating the recusal-window arithmetic paradox proved in Track A!
- **`平均地權條例` (`D0060009`) § 19 & § 40** and **`土地稅法` (`G0340092`) § 16 & § 33**: 「超過二十年以上」「超過三十年以上」「超過四十年以上」「超過累進起點地價二十倍以上」
- **`道路交通管理處罰條例` (`K0040012`) § 86**: 「超過規定之最高時速四十公里以上」
- **`民事訴訟法` (`B0010001`) § 427**: 「逾第一項所定額數十倍以上」
- **`保全業法` (`D0080054`) § 10-1** & **`殯葬管理條例` § 54**: 「逾六個月以上」
- **Copy-paste cluster across 11+ guild statutes** (`人民團體法 §28`, `商業團體法 §30`, `工業團體法 §30`, `教育會法 §32`, `藥師法 §35`, `呼吸治療師法 §34`, `語言治療師法 §51`, `聽力師法 §51`, `驗光人員法 §34`, `公共衛生師法 §25`, `心理師法 §55`): all repeat 「會員人數**超過三百人以上**時」.

---

## Track B.4 — Deep Audit of 8 Core Statutes

| Core Statute | PCode | Active / Deleted Arts | Internal `準用` Edges | Deepest Internal `準用` Chain | Verified Logic / Numeric Findings |
|---|---|---:|---:|---|---|
| **中華民國憲法** (+**增修條文**) | `A0000001` / `A0000002` | 175+12 / 0 | 0 | — | 3 structural deadlocks formally proved in Lean 4 (`TwLaw/Constitution/Deadlock.lean`): passive-only dissolution trap, Art. 37 vs. Art. 72 countersignature contradiction, and coupled crisis under Court quorum paralysis. |
| **民法** | `B0000001` | 1,374 / 65 | **151** | `§859-5 → §859-1 → §839` | 0 internal `準用` cycles (clean DAG); top `準用` hub is `§1055-1` (5 inbound). Still retains **2 legacy silver-dollar `元` fines** (`§33`, `§43`: `五千元以下之罰鍰` = NT$15,000, no NTD umbrella clause). `§1138` is cited 45× nationwide (see Bill Linter Demo #1). |
| **中華民國刑法** | `C0000001` | 402 / 20 | 9 | `§8 → §7` | 0 internal cycles; top `準用` hub is `§323` (energy/electromagnetic records treated as chattels, 3 inbound). All 210 bare-`元` fines are globally converted to NTD by `中華民國刑法施行法 §1-1` (30× / 3× multiplier for unamended pre-2005 articles). |
| **勞動基準法** | `N0030001` | 98 / 0 | 2 | `§14 → §17` | 0 currency mismatches (all fines `新臺幣`), 0 inverted ranges, 0 threshold holes. High external coupling: `§11` has 15 reverse citations and `§56` has 7 paragraph-level reverse citations across tax & pension rules (see Bill Linter Demo #2). |
| **道路交通管理處罰條例** | `K0040012` | 127 / 7 | 0 | — | All fines cleanly stated in `新臺幣`, 0 inverted ranges. Contains self-contradictory boundary phrase in **§ 86** (`超過規定之最高時速四十公里以上` — `>` vs `≥` at exact +40 km/h!). |
| **所得稅法** | `G0340003` | 165 / 33 | 20 | `§17 → §14 → §5` | Umbrella NTD rule in **§ 6** (`本法規定各種金額，均以新臺幣為單位`) saves its 24 bare-`元` articles from silver-dollar conversion. **Genuine mathematical boundary hole in § 14 第九類 (退職所得)**: `未達三十萬元 × 年資` (`<`) paired with `超過三十萬元 × 年資` (`>`) omits exact `300,000 × 年資`! |
| **公司法** | `J0080001` | 436 / 98 | **81** (+2 out) | `§356-12 → §356-3 → §198` | Clean DAG (0 cycles); `§187`, `§188`, `§73`, `§74` each targeted by 6 `準用` edges; endpoint of Taiwan's deepest 5-hop commercial `準用` chain (`投保法 §10-2 → 證交法 §165-1 → §14-4 → 公司法 §227 → §196 → §29`). |
| **行政程序法** | `A0030055` | 174 / 2 | 0 (+1 out) | — | Clean core statute; **§ 33** (14 inbound) and **§ 32** (13 inbound) — recusal rules — are among the most widely `準用`-targeted articles across Taiwan's entire administrative legal system. |

---

## Track B.5 — Legislative Yuan Bill Linter (`tools/lint_bill.py`) & Demo Suite

`tools/lint_bill.py` statically lints proposed amendments (`delete`, `renumber`, `modify`, `add`) against all **8,283 active Taiwan laws & orders** in `data/corpus.json` in ~3 seconds, computing:
1. **Reverse Blast Radius** (broken external `法律`, broken external `命令`, broken internal & relative `前條`/`次條` refs, and broken `第N項` citations when an amendment shrinks paragraph count),
2. **Forward Citation Verification** against the virtual post-bill corpus state (repealed laws, deleted articles, non-existent articles, out-of-range paragraphs, illegal self-references), and
3. **Drafting Quality Checks** (defunct agencies with reorganization history, archaic `銀元`/`國幣` currency, inverted fine/term ranges, threshold gaps, unbalanced brackets, `款`/`目` numbering gaps, and repeated-character typos).

### Demo 1: Deleting `民法 § 1138` & Renumbering `民法 § 1122` (`tests/demo_bills/01_delete_civil_1138.json`)

```text
$ python3 tools/lint_bill.py --bill tests/demo_bills/01_delete_civil_1138.json --max-blast 8
==============================================================================
  LEGISLATIVE YUAN BILL LINTER (lean-tw-law)
  Bill   : 民法部分條文修正草案（模擬刪除法定繼承人核心條文第1138條並變更第1122條條次）
  Target : 民法 (B0000001) | Changes: 2
  Status : FAIL  (Errors: 2, Warnings: 0)
==============================================================================

[Diagnostics]
  1. [ERROR] (REVERSE_BLAST_RADIUS) 第 1138 條
     刪除/變動《民法》第 1138 條將立即造成全國 45 處現行條文引用斷裂（外部法律 8 處、行政命令 33 處、本法內部 4 處）！
     Quote: 「當事人死亡時，由其配偶或民法第一千一百三十八條各款所定繼承人申請者，亦同。」
  2. [ERROR] (REVERSE_BLAST_RADIUS) 第 1122 條
     刪除/變動《民法》第 1122 條將立即造成全國 11 處現行條文引用斷裂（外部法律 0 處、行政命令 11 處、本法內部 0 處）！
     Quote: 「人員。 四、家屬：指依民法第一千一百二十二條及第一千一百二十三條規定，與受刑人有永久」

[Reverse Blast Radius Detail]
  Target: 《民法》第 1138 條 → 45 broken citations across 6 external statutes + 32 orders (+ internal refs)
    - [法律] 《政治檔案條例》(A0030312) 第 13 條: 「當事人死亡時，由其配偶或民法第一千一百三十八條各款所定繼承人申請者，亦同。」
    - [法律] 《政治檔案條例》(A0030312) 第 8 條: 「案當事人死亡時，其配偶或民法第一千一百三十八條各款所定繼承人得申請之。」
    - [法律] 《威權統治時期國家不法行為被害者權利回復條例》(A0030335) 第 3 條: 「：指已死亡之被害者，其依民法第一千一百三十八條規定順序之法定繼承人。」
    - [法律] 《戒嚴時期不當叛亂暨匪諜審判案件補償條例》(F0120018) 第 13 條: 「失蹤之受裁判者之配偶及依民法第一千一百三十八條第一款至第三款規定順序之法定繼承人。」
    - [法律] 《遺產及贈與稅法》(G0340072) 第 15 條: 「配偶。 二、被繼承人依民法第一千一百三十八條及第一千一百四十條規定之各順序繼承人。」
    - [法律] 《遺產及贈與稅法》(G0340072) 第 20 條: 「用地及其地上農作物，贈與民法第一千一百三十八條所定繼承人者，不計入其土地及地上農作物價」
    - [法律] 《二二八事件處理及賠償條例》(I0020013) 第 13 條: 「死亡或失蹤之受難者，其依民法第一千一百三十八條規定順序之法定繼承人。」
    - [法律] 《農業發展條例》(M0020001) 第 38 條: 「用地及其地上農作物，贈與民法第一千一百三十八條所定繼承人者，其土地及地上農作物之價值，」
    ... and 37 more impacted citations.
  Target: 《民法》第 1122 條 → 11 broken citations across 0 external statutes + 11 orders (+ internal refs)
    - [命令] 《監獄行刑法施行細則》(I0040002) 第 3 條: 「人員。 四、家屬：指依民法第一千一百二十二條及第一千一百二十三條規定，與受刑人有永久」
    - [命令] 《羈押法施行細則》(I0040006) 第 3 條: 「人員。 四、家屬：指依民法第一千一百二十二條及第一千一百二十三條規定，以與被告永久共」
    ... and 9 more impacted citations.
```

### Demo 2: Deleting `勞動基準法 § 11` & Shrinking `§ 56` Paragraphs (`tests/demo_bills/02_shrink_lsa_56_and_delete_11.json`)

```text
$ python3 tools/lint_bill.py --bill tests/demo_bills/02_shrink_lsa_56_and_delete_11.json --max-blast 8
==============================================================================
  LEGISLATIVE YUAN BILL LINTER (lean-tw-law)
  Bill   : 勞動基準法部分條文修正草案（模擬刪除第11條資遣事由並縮減第56條項數）
  Target : 勞動基準法 (N0030001) | Changes: 2
  Status : FAIL  (Errors: 2, Warnings: 0)
==============================================================================

[Diagnostics]
  1. [ERROR] (REVERSE_BLAST_RADIUS) 第 11 條
     刪除/變動《勞動基準法》第 11 條將立即造成全國 15 處現行條文引用斷裂（外部法律 6 處、行政命令 8 處、本法內部 1 處）！
  2. [ERROR] (REVERSE_BLAST_RADIUS) 第 56 條
     刪除/變動《勞動基準法》第 56 條將立即造成全國 7 處現行條文引用斷裂（外部法律 1 處、行政命令 5 處、本法內部 1 處）！

[Reverse Blast Radius Detail]
  Target: 《勞動基準法》第 11 條 → 15 broken citations across 4 external statutes + 8 orders (+ internal refs)
    - [法律] 《高級中等學校建教合作實施及建教生權益保障法》(H0060042) 第 6 條
    - [法律] 《大量解僱勞工保護法》(N0020012) 第 13 條 & 第 2 條
    - [法律] 《勞工退休金條例》(N0030020) 第 11 條 & 第 12 條
    - [法律] 《就業保險法》(N0050021) 第 11 條
    - [本法內部] 《勞動基準法》(N0030001) 第 16 條
    ... and 7 more impacted citations.
  Target: 《勞動基準法》第 56 條 → 7 broken citations across 1 external statutes + 5 orders (+ internal refs)
    - [法律] 《勞工退休金條例》(N0030020) 第 4 條: 「……勞動基準法第五十六條第三項規定勞工退休基金之管理及運用業務，」
    - [本法內部] 《勞動基準法》(N0030001) 第 78 條: 「……第五十六條第二項規定者，處新臺幣九萬元以上四十五萬」
    - [命令] 《執行業務所得查核辦法》(G0340030) 第 18 條: 「依勞動基準法第五十六條第二項規定……」
    - [命令] 《營利事業所得稅查核準則》(G0340051) 第 71 條: 「依勞動基準法第五十六條第二項規定……」
    - [命令] 《勞工退休基金收支保管及運用辦法》(N0030009) 第 1 條: 「本辦法依勞動基準法第五十六條第四項規定訂定之。」
    - [命令] 《事業單位勞工退休準備金監督委員會組織準則》(N0030024) 第 1 條: 「本準則依勞動基準法第五十六條第五項規定訂定之。」
    - [命令] 《勞工退休準備金資料提供金融機構處理辦法》(N0030026) 第 1 條: 「本辦法依勞動基準法（以下簡稱本法）第五十六條第九項規定訂定之。」
```

### Demo 3: Draft Amendment Packed With 13 Drafting & Logical Bugs (`tests/demo_bills/03_buggy_draft_bill.json`)

```text
$ python3 tools/lint_bill.py --bill tests/demo_bills/03_buggy_draft_bill.json
==============================================================================
  LEGISLATIVE YUAN BILL LINTER (lean-tw-law)
  Bill   : 勞動基準法增訂條文草案（含多項立法技術與邏輯瑕疵測試範例）
  Target : 勞動基準法 (N0030001) | Changes: 1
  Status : FAIL  (Errors: 11, Warnings: 2)
==============================================================================

[Diagnostics]
  1. [ERROR] (UNBALANCED_BRACKETS) 第 84-3 條 — 括號/引號「（）」不對稱：左括號 1 個、右括號 0 個。
  2. [ERROR] (ITEM_NUMBERING_GAP) 第 84-3 條 — 第 1 項之「款」編號異常：實際為 [1, 2, 4]，預期應為連續序列 [1, 2, 3]。
  3. [ERROR] (DEFUNCT_AGENCY) 第 84-3 條 — 引用已改制機關「行政院衛生署」：2013年改制為「衛生福利部」。
  4. [ERROR] (DEFUNCT_AGENCY) 第 84-3 條 — 引用已改制機關「行政院勞工委員會」：2014年改制為「勞動部」。
  5. [ERROR] (ARCHAIC_CURRENCY) 第 84-3 條 — 使用已廢止之舊幣別「銀元」，應改以「新臺幣」計價。
  6. [ERROR] (INVERTED_FINE_RANGE) 第 84-3 條 — 罰則金額上下限倒置：下限 500,000 元 >= 上限 100,000 元。
  7. [ERROR] (INVERTED_TERM_RANGE) 第 84-3 條 — 刑期上下限倒置：下限（約 1095 日）>= 上限（約 365 日）。
  8. [WARNING] (THRESHOLD_GAP) 第 84-3 條 — 同時出現「未滿三十人」(< 30人) 與「超過三十人」(> 30人)，恰好等於 30人 時無規範涵蓋。
  9. [WARNING] (REPEATED_CHAR_TYPO) 第 84-3 條 — 疑似贅字：重複字「應應」。
 10. [ERROR] (FORWARD_SELF_REF) 第 84-3 條 — 第 1 項條文出現「前項」，但第 1 項之前並無前項。
 11. [ERROR] (FORWARD_REF_TO_DELETED_ARTICLE) 第 84-3 條 — 草案引用已刪除之條文：民法第 219 條（刪除）。
 12. [ERROR] (FORWARD_DANGLING_ARTICLE) 第 84-3 條 — 草案引用不存在之條文：民法第 9999 條。
 13. [ERROR] (FORWARD_DANGLING_PARAGRAPH) 第 84-3 條 — 草案引用本法第 1 條第 5 項，但該條（修正後）僅有 2 項。
```

---

## Reproducibility

```bash
# 1. Verify Track A Lean 4 Constitutional Proofs (24 theorems, 0 sorry, 0 native_decide)
export PATH="$HOME/.elan/bin:$PATH"
lake build TwLaw.Constitution.Deadlock

# 2. Run Track B Corpus Logic & Semantic Anomaly Audit
python3 tools/audit_logic.py --corpus data/corpus.json --out results/logic_findings.json

# 3. Run Legislative Yuan Bill Linter on demo bills
python3 tools/lint_bill.py --bill tests/demo_bills/01_delete_civil_1138.json
python3 tools/lint_bill.py --bill tests/demo_bills/02_shrink_lsa_56_and_delete_11.json
python3 tools/lint_bill.py --bill tests/demo_bills/03_buggy_draft_bill.json
```
