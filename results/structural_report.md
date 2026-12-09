# Taiwan Legal Corpus — Cross-Reference & Structural Fault Audit Report

> **Corpus snapshot**: Official Taiwan Ministry of Justice (全國法規資料庫, `law.moj.gov.tw`) Open Data JSON (`UpdateDate: 2026/11/27`, fetched `2026-12-09`)
> **Scope**: All **8,283** active (`inForce`) laws & administrative orders (**7** 憲法, **1,022** 法律, **7,254** 命令) covering **159,231** active articles, verified against the full **11,809**-law registry (**8,283** active + **3,526** repealed).
> **Reproducible pipeline**: `tools/extract_refs.py` + `tools/audit_structure.py` (8/8 unit tests passing; full-corpus runtime ~21s).
> **Machine-checkable outputs**:
> - `results/refs_verified.jsonl` — **224,185** verified cross-references resolving to existing, in-force target articles/subdivisions
> - `results/refs_summary.json` — citation graph summary statistics & top cited statutes/articles
> - `results/structural_faults.json` — **1,849** structured, machine-checkable structural faults (Lean 4 `TwLaw.Kernel.Fault` evidence-ready)

---

## 1. Executive Summary & Corpus-Wide Statistics

### 1.1 Cross-Reference Extraction & Verification

| Metric | Count | Share |
|---|---:|---:|
| Total statutory citations extracted | **226,568** | 100.00% |
| **Verified in-force references** (`refs_verified.jsonl`) | **224,185** | **98.95%** |
| Historical / transitional / effective-date references excluded from faults (`修正前`, `廢止前`, `行為時`, `原依`, amendment-date clauses) | **1,334** | 0.59% |
| Deduplicated structural faults (`structural_faults.json`) | **1,849** | — |

**Breakdown of 224,185 Verified References**:
- **By Reference Type**: `relative` (`前條`/`前項`/`本條` etc.): **86,471** (38.6%) · `intra` (same-law explicit): **86,270** (38.5%) · `inter` (cross-law): **51,444** (22.9%)
- **By Legal Verb**: `依`/`依據`/`依照`/`按`: **61,470** · `準用` (*mutatis mutandis*): **12,829** · `違反`: **11,337** · `適用`: **4,926** · `其他`: **133,623**
- **By Source Hierarchy**: `憲法`: **84** · `法律`: **68,214** · `命令`: **155,887**

**Top 10 Most-Cited Laws Across the ROC Corpus**:
1. **中華民國刑法** (`C0000001`): **1,875** verified citations
2. **公司法** (`J0080001`): **1,863**
3. **民事訴訟法** (`B0010001`): **1,775**
4. **刑事訴訟法** (`C0010001`): **1,747**
5. **民法** (`B0000001`): **1,693**
6. **證券交易法** (`G0400001`): **1,395**
7. **個人資料保護法** (`I0050021`): **1,211**
8. **道路交通管理處罰條例** (`K0040012`): **1,105**
9. **所得稅法** (`G0340003`): **1,100**
10. **銀行法** (`G0380001`): **1,092**

**Top 5 Most-Cited Individual Articles**:
1. **就業服務法 §46** (`N0090001`): **477** citations
2. **規費法 §10** (`G0340107`): **350**
3. **證券投資信託及顧問法 §103** (`G0400121`): **205**
4. **證券交易法 §66** (`G0400001`): **192**
5. **個人資料保護法 §11** (`I0050021`): **173**

---

### 1.2 Structural Faults by Category & Legal Hierarchy

| Fault Kind | 憲法 | 法律 | 命令 | **Total** | Lean 4 `Evidence` Witness |
|---|---:|---:|---:|---:|---|
| `danglingItem` (missing `款`/`目`) | 0 | 81 | 493 | **574** | `.outOfRangeSub` |
| `refToRepealed` (citing repealed law) | 1 | 107 | 256 | **364** | `.repealedLaw` |
| `danglingParagraph` (missing `第N項`) | 0 | 69 | 207 | **276** | `.outOfRangeSub` |
| `danglingArticle` (non-existent `第X條`) | 0 | 64 | 202 | **266** | `.notInLaw` |
| `refToDeleted` (citing `（刪除）` target) | 0 | 52 | 153 | **205** | `.deletedTarget` |
| `selfRef` (`前項` in Para 1 / invalid self-ref) | 0 | 11 | 77 | **88** | `.selfCitation` |
| `danglingLaw` (unknown/renamed law name) | 0 | 12 | 25 | **37** | `.recorded` |
| `textAnomaly` (repeated words / `第 第`) | 0 | 0 | 20 | **20** | `.recorded` |
| `unbalancedParens` (`（`/`）`, `「`/`」`) | 0 | 0 | 12 | **12** | `.parensUnbalanced` |
| `duplicateNumber` (duplicate `款`/`目`) | 0 | 0 | 5 | **5** | `.recorded` |
| `numberingGap` (skipped `款`/`目`) | 0 | 0 | 2 | **2** | `.recorded` |
| **Total** | **1** | **396** | **1,452** | **1,849** | |

---

## 2. Hall of Fame — Verified Real Bugs in Major Taiwan Statutes (`憲法` & `法律`)

Every single finding below was **manually verified verbatim** against `data/corpus.json` and the official MOJ database text.

### 2.1 The Civil Code's Broken `前條` — `民法 §1053` (`danglingItem`)
- **Statute**: **民法** (`B0000001`, modified `2026-08-17`) §1053
- **URL**: https://law.moj.gov.tw/LawClass/LawAll.aspx?pcode=B0000001
- **Verbatim Text (§1053)**:
  > 對於**前條第一款、第二款**之情事，有請求權之一方，於事前同意或事後宥恕，或知悉後已逾六個月，或自其情事發生後已逾二年者，不得請求離婚。
- **Bug**: In 2009, the Legislative Yuan inserted **§1052-1** (*"離婚經法院調解或法院和解成立者，婚姻關係消滅。法院應依職權通知該管戶政機關。"*) directly between §1052 (the 10 statutory grounds for divorce, items 1–10) and §1053. Literally in statutory order, **`前條`** in §1053 now points to **§1052-1**, which has **zero items (`款`)**!

### 2.2 Code of Criminal Procedure Citing Non-Existent Money Laundering Article — `刑事訴訟法 §284-1` (`danglingArticle`)
- **Statute**: **刑事訴訟法** (`C0010001`, modified `2026-05-13`) §284-1(1)(8)
- **URL**: https://law.moj.gov.tw/LawClass/LawAll.aspx?pcode=C0010001
- **Verbatim Text**:
  > 八、**洗錢防制法第十五條之一**之無正當理由收集帳戶、帳號罪。
- **Bug**: Following the comprehensive July 2024 overhaul of the Money Laundering Control Act (`洗錢防制法`), **§15-1 was completely renumbered and no longer exists** (moved to §21). Taiwan's Code of Criminal Procedure — even after its May 2026 amendment — still assigns single-judge vs. panel-trial jurisdiction using the non-existent `洗錢防制法 §15-1`!

### 2.3 Securities & Financial Holding Acts Citing Non-Existent Company Act Paragraphs — `證券交易法 §28-3` & `金融控股公司法 §24, §26` (`danglingParagraph`)
- **Statutes**:
  - **證券交易法** (`G0400001`, modified `2024-08-07`) §28-3:
    > 不受**公司法第一百五十六條第七項**價格應歸一律與第二百六十七條第一項、第二項及第三項員工、原股東儘先分認規定之限制。
  - **金融控股公司法** (`G0380141`, modified `2019-01-16`) §24 & §26:
    > Cite **公司法 §156 第6項** and **公司法 §163 第2項**.
- **Bug**: The landmark 2018 Company Act (`公司法`) overhaul split §156 into §156 through §156-4 (leaving **§156 with only 5 paragraphs**) and deleted §163(2) (leaving **§163 with only 1 paragraph**). Eight years later, Taiwan's flagship Securities and Exchange Act and Financial Holding Company Act still carve out exemptions from paragraphs 6 and 7 of §156 and paragraph 2 of §163 that no longer exist!

### 2.4 Criminal Code & Civil Code Enforcement Acts Still Regulating Deleted Adultery & Women's Remarriage Ban (`refToDeleted`)
- **中華民國刑法施行法** (`C0000002`, modified `2026-07-22`) **§9**:
  > **刑法第二百三十九條**之規定，於刑法施行前非配偶而以永久共同生活為目的有同居之關係者，不適用之。
  - **Bug**: **刑法 §239 (Adultery / 通姦罪)** was struck down by J.Y. Interpretation No. 791 (2020) and formally **deleted (`（刪除）`)** in 2021 — yet `刑法施行法 §9` (still in force as of July 2026) continues to reference it.
- **中華民國刑法施行法** (`C0000002`) **§5** (`danglingParagraph`):
  > 但有**刑法第六十三條第二項**情形者，不在此限。
  - **Bug**: **刑法 §63** has only **1 paragraph** since the 2005 Criminal Code reform deleted §63(2)!
- **民法親屬編施行法** (`B0000005`, modified `2021-01-13`) **§5**:
  > **民法第九百八十七條**所規定之再婚期間，雖其婚姻關係在民法親屬編施行前消滅者，亦自婚姻關係消滅時起算。
  - **Bug**: **民法 §987** (the historical 6-month remarriage waiting period for women) was **deleted (`（刪除）`) in 1998** — 28 years later, §5 of the Enforcement Act still specifies how to calculate the deleted waiting period!
- **社會秩序維護法** (`D0080067`, modified `2025-06-11`) **§91-1**:
  > 曾犯**刑法第二百八十五條**...
  - **Bug**: **刑法 §285** (`傳染花柳病罪`) was **deleted (`（刪除）`)** in 2019!
- **法律扶助法** (`A0030157`) **§34**:
  > 適用（準用）民事訴訟法第七十七條之二十五第一項、第四百六十六條之三第一項、**行政訴訟法第二百四十一條之一第三項**...
  - **Bug**: **行政訴訟法 §241-1** is **`（刪除）`**!
- **政治獻金法** (`D0020049`) **§35**:
  > **總統副總統選舉罷免法第三十七條、第三十九條、第四十條第二項至第四項、第八十三條**、第九十五條之規定...自本法施行日起不再適用。
  - **Bug**: Three of the cited articles (**§37, §39, §83**) are now **`（刪除）`**, and **§40** now has only **1 paragraph** (not 4)!

### 2.5 Constitutional & Organic Law Broken Enabling Clauses (`danglingArticle` & `danglingParagraph`)
- **國民大會同意權行使法** (`A0020002`, still `inForce`!) **§2**:
  > 國民大會依**憲法增修條文第十三條第一項、第十四條第二項、第十五條第二項**規定...
  - **Bug**: The **ROC Constitution Additional Articles (`中華民國憲法增修條文`) only have 12 articles (§1–§12)**! Articles 13–15 vanished in the 1997/2000/2005 constitutional revisions.
- **國民大會組織法** (`A0010001`, still `inForce`!) **§1**:
  > 本法依憲法第三十四條及**憲法增修條文第一條第四項**及第八條制定之。
  - **Bug**: **憲法增修條文 §1** has only **2 paragraphs** (not 4)! (Similarly, **5 active National Assembly administrative orders** cite non-existent `憲法增修條文 §1` paragraphs 3, 5, 7, and 8!)
- **法官學院組織法** (`A0010058`) **§1**:
  > 本法依**司法院組織法第二十二條之一**制定之。
  - **Bug**: **司法院組織法 §22-1 does not exist** (articles jump straight from §22 to §23)!
- **Ministerial Restructuring Orphaned Organic Acts** (`danglingArticle`):
  - **中央警察大學組織條例 §1** → cites `內政部組織法 §8` (2023 overhaul reduced `內政部組織法` to 7 articles!)
  - **內政部消防署組織條例 §1** → cites `內政部組織法 §5-1` (non-existent!)
  - **經濟部水利署 / 中小企業處 / 產業園區管理局組織條例 §1** → cite `經濟部組織法 §11 / §12 / §13` (2023 overhaul reduced `經濟部組織法` to 7 articles!)
  - **交通部民用航空局 / 中央氣象局 / 運輸研究所 / 公路總局 / 臺灣鐵路管理局組織條例 §1** → cite `交通部組織法 §11 / §14 / §15 / §18 / §26-1` (2023 overhaul reduced `交通部組織法` to 7 articles!)

### 2.6 Criminal, Juvenile, Education & National Security Broken Cross-References
- **少年及家事法院組織法** (`A0010100`, modified `2022-06-22`) **§27** (`danglingItem`):
  > 家事調查官應服從法官之監督，執行下列職務：一、調查、蒐集關於**第二條第一項第二款至第九款**事件之資料。
  - **Bug**: **§2(1) of the exact same Act only has 3 items (`一、二、三`)**! Items 4 through 9 were folded into the Family Act (`家事事件法`) years ago, yet §27 still cites `第二款至第九款`!
- **證人保護法** (`A0030161`) **§2** (`danglingArticle` + `danglingParagraph` + `refToDeleted` + `danglingItem`):
  - Cites **公職人員選舉罷免法 §90-1 & §91-1** (non-existent since 2007 renumbering!), **§89(2)** (only 1 paragraph!), **§91(1)(1)** (no items!), **組織犯罪防制條例 §3(7) & §3(8)** (only 5 paragraphs!), and **槍砲彈藥刀械管制條例 §11(4)** (`§11` is **`（刪除）`**!).
- **去氧核醣核酸採樣條例** (`D0080186`) **§5** (`danglingParagraph`):
  - Cites **刑法 §183(4)** (only 3 paragraphs), **§184(5)** (only 4 paragraphs), and **§189(5)** (only 4 paragraphs) — all three missing paragraphs trigger mandatory DNA sampling!
- **少年事件處理法** (`C0010011`, modified `2023-06-21`) **§80** (`danglingParagraph`):
  - Cites **監獄行刑法 §39(2)** — after the 2019 Prison Act overhaul, §39 has only **1 paragraph** (and now concerns deceased inmates' wages!).
- **監獄行刑法** (`I0040001`) **§140** (`danglingArticle`):
  - Cites **性侵害犯罪防治法 §22-1** (non-existent after 2023 overhaul!).
- **幼兒教育及照顧法 §25** & **教保服務人員條例 §14** (`danglingArticle`):
  - Both cite **性別平等教育法 §27-1** (non-existent after 2023 overhaul!).
- **陸海空軍軍官士官服役條例 §24** & **國防產業發展條例 §6** (`danglingArticle`):
  - Both cite **國家安全法 §5-1** (non-existent after 2022 National Security Act overhaul!).

### 2.7 Missing / Renamed Laws & Unicode Variant Typo (`danglingLaw` — 12/12 Verified in `法律`)
- **大眾捷運法** (`K0120001`, modified `2026-01-14`) **§7**:
  > 不受**都巿計畫法**第五十二條規定之限制
  - **Bug**: Official MOJ text contains the wrong Unicode character **`巿`** (U+5DFF, *fú*, "apron") instead of **`市`** (U+5E02, *shì*, "city") — breaking string search for `都市計畫法`! (Same `巿` typo recurs in `直轄巿政府` and `巿地重劃` in the same article!)
- **法院組織法 §57-1** (`2026-05-13`) & **行政法院組織法 §16-1** (`2022-06-22`):
  - Both still cite **`司法院大法官審理案件法`** (renamed to **`憲法訴訟法`** in 2019/2022).
- **香港澳門關係條例 §42** (`2022-01-12`):
  - Still cites **`商務仲裁條例`** §30–§34 (renamed to **`仲裁法`** in 1998 — **28 years stale**!).
- **所得基本稅額條例 §7**:
  - Still cites **`科學工業園區設置管理條例`** §18 (renamed to **`科學園區設置管理條例`** in 2018).
- **國家文化藝術基金會設置條例 §1, §4**:
  - Still cites **`文化藝術獎助條例`** §19, §24 (renamed to **`文化藝術獎助及促進條例`** in 2021).
- **經濟部加工出口區管理處所屬各分處組織通則 §1**:
  - Still cites **`加工出口區設置管理條例`** §7 (renamed to **`科技產業園區設置管理條例`** in 2021).
- **交通部公路總局各區養護工程處組織通則 / 材料試驗所組織條例 / 各區監理所組織通則 §1**:
  - All three cite **`交通部公路總局組織條例`** (reorganized into `交通部公路局組織法` in 2023).

### 2.8 Active Laws Citing Repealed Statutes (`refToRepealed` — 1 憲法 + 107 法律 + 256 命令)
- **全國戒嚴令** (`A0000015`, still `inForce` under `憲法`!) **§1**:
  > 依據**動員戡亂時期臨時條款**之規定，明令公布在案。
  - **Target**: `動員戡亂時期臨時條款` (`A0000005`, **repealed** May 1, 1991!).
- **戒治處分執行條例** (`C0010023`, modified `2023-01-13`) **§6**:
  > 由戒治所或該受戒治人依**兒童福利法**第十七條第一項規定，申請兒童福利主管機關安置或輔助。
  - **Target**: `兒童福利法` (`D0050002`, **repealed** 2003 — 23 years ago!).
- **立法院組織法 §33-2** & **行政院功能業務與組織調整條例 §11, §12**:
  - Still cite **公務人員退休法** (`S0080001`, **repealed** 2018) and **公務人員退休法施行細則** (`S0080002`, **repealed**).
- **工程技術顧問公司管理條例 §36**:
  - Still cites **技術顧問機構管理辦法** (`D0070074`, **repealed** 2003).
- **Top Most-Cited Repealed Laws Across Active Corpus**:
  `公務人員退休法` (26), `懲治叛亂條例` (21, mostly via still-active historical Clemency Acts), `嚴重特殊傳染性肺炎防治及紓困振興特別條例` (20, COVID-19 Special Act expired/repealed 2023!), `懲治盜匪條例` (19), `促進產業升級條例` (14), `公務人員撫卹法` (12), `疫後強化經濟與社會韌性及全民共享經濟成果特別條例` (12).

### 2.9 Impossible Self-References — `前項` / `前三項` Inside Paragraph 1 (`selfRef` — 11/11 Verified in `法律`)
- **銀行法** (`G0380001`, modified `2023-06-28`) **§108(1)(4)**:
  > 四、從事於其他與**前三項**有關的交易。
  - **Bug**: Located inside **Paragraph 1, Item 4**! The drafter meant **`前三款`** (items 1–3), NOT **`前三項`** (there are no preceding 3 paragraphs)!
- **社會工作師法** (`D0050125`, modified `2023-06-09`) **§43**:
  > 違反第六條規定者，處新臺幣一萬五千元以上七萬五千元以下罰鍰...且其所屬機構負責人亦處以**前項**之罰鍰。
  - **Bug**: Single-paragraph article — there is no `前項`!
- **動產擔保交易法** (`G0380024`) **§36**: Single-paragraph article citing `違反前項規定者，其信託收據無效。`
- **少年觀護所設置及實施通則** (`I0040018`) **§33**: Single-paragraph article citing `得先為前項處分，再行報核。`
- **國際機場園區發展條例** (`K0090067`) **§29(1)**: Paragraph 1 cites `前項計畫應定期檢討` in its second sentence!
- **身心障礙者權益保障法** (`D0050046`) **§52-1(1)**: Paragraph 1 cites `符合前項規範（標準）`!
- **有線廣播電視法** (`P0050008`) **§10(1)**: Paragraph 1 cites `受託人有不符前項所定情形`!

---

## 3. Verbatim Structural & Typographical Bugs in Administrative Orders (`命令`)

Every single finding in the four deterministic textual/structural classes below was **100% individually verified** against raw MOJ text:

### 3.1 Duplicate Item / Subitem Numbers (`duplicateNumber` — 5/5 Verified)
1. **農地重劃條例施行細則** (`D0060021`) **§28**: Item sequence is `一、二、三、四、五、六、七、六、九、十、十一` — **Item 8 is literally printed as `六、` (`六、土地分配結果公告及通知。`)**!
2. **國立臺灣圖書館處務規程** (`H0010050`) **§9**: Item sequence `[1, 2, 3, 3, 4, 5]` — two consecutive `三、` items!
3. **國家食農教育傑出貢獻獎獎勵辦法** (`M0090040`) **§5**: Item sequence `[1, 2, 2]` — two `二、` items!
4. **液化氣體船構造與設備規則** (`K0070038`) **§15(1)(1)**: Subitem sequence `[1, 2, 2]` — two `（二）` subitems!
5. **職等標準** (`S0020025`) **§1(12)(1)**: Subitem sequence `[1, 2, 3, 2]`!

### 3.2 Skipped Item Numbers (`numberingGap` — 2/2 Verified)
1. **用戶用電設備裝置規則** (`J0030018`) **§712**: Item sequence `[1, 2, 3, 4, 6, 7]` — jumps directly from `四、霓虹燈管` to `六、外框燈管`, **completely omitting `五、`**!
2. **交通部臺灣鐵路管理局綜合調度所辦事細則** (`K0010074`) **§5**: Item sequence `[1, 2, 3, 4, 5, 6, 8, 9, 10, 11]` — jumps directly from `六、` to `八、`, **completely omitting `七、`**! (Bonus: item 6 also contains a corrupted Private-Use-Area character `送`!)

### 3.3 Unbalanced Brackets & Parentheses (`unbalancedParens` — 12/12 Verified, Lean Kernel-Decidable)
1. **信用合作社社員代表理事監事經理人應具備資格條件及選聘辦法** (`G0380069`) **§44**: `報請直轄市政府財政局或縣市）政府備查` (missing `（`)
2. **國立高級中等學校校務基金績效評鑑辦法** (`H0060038`) **§4**: `足夠之專兼）任行政人員` (missing `（`)
3. **獎勵民間參與交通建設條例施行細則** (`K0020036`) **§12**: `基地附近地區發展現況資料」都市計畫圖` (stray `」` where `、` was intended!)
4. **老舊車輛汰舊換新空氣污染物減量補助辦法** (`O0020134`) **§2**: `、「柴油（油電）、「汽油（電能）」` (missing closing `」`!)
5. **公立學校教職員敘薪辦法** (`H0150012`) **§2**: `教職員敘薪標準表（附表（一）及各級學校教職員薪級表（附表（二）...` (two unclosed `（`!)
6. **國營航空站噪音補償金分配及使用辦法** (`K0090038`) **§3**: `幼兒園（含社區或部落互助教保服務中心。` (unclosed `（`!)
7. **原住民保留地開發管理辦法** (`D0060026`) **§32 & §37**: mixed halfwidth/fullwidth `縣(市）` and `鄉（鎮、市)`!
8. **溫泉標準** (`J0110041`) **§2**: `（含其他鹵族離子）Cl-，including other halide）` (extra `）`!)
9. **空難海難及陸上交通事故災害潛勢資料公開辦法** (`K0020058`) **§2**: `有毒液（氣）體、放射性物質洩漏等）交通事故` (extra `）`!)
10. **藥品查驗登記審查準則－疫苗類藥品之查驗登記** (`L0030041`) **§1**: unclosed `（包括於宿主細胞中...`!
11. **勞工保險被保險人退保後罹患職業病者請領職業災害保險失能給付辦法** (`N0050017`) **§4**: extra `）` in formula!

### 3.4 Official MOJ Text Duplications & Typos (`textAnomaly` — 20/20 Verified)
- **Chapter Header Typos (`第 第`)**: **外國人從事就業服務法第四十六條第一項第八款至第十款工作資格及審查標準** (`N0090029`) literally prints **`第 第 九 章 屠宰工作`**, **`第 第 十 章 外展農務工作`**, and **`第 第 十一 章 農林牧或養殖漁業工作`**!
- **Duplicate `規定規定`**: **揮發性有機物空氣污染管制及排放標準** (`O0020030`) §34: `製程設備元件之設備及措施規定規定。`
- **Duplicate `第一項項`**: **內政部補助或委託辦理老人服務及照顧辦法** (`D0050153`) §7 (`第一項項自籌款證明`), **消防機具器材及設備認可標準** (`D0120049`) §4 (`第一項項個別認可補正試驗`), **公開發行股票公司股務處理準則** (`G0400006`) §44-6 (`第一項項統計驗證`)
- **Duplicate `之之`** (8 active orders): `信託業營運範圍...管理辦法` §15 (`信託財產中之之外國有價證券`), `監獄及看守所辦理使用通訊設備接見辦法` §18 (`接見所生之之通訊費用`), `中小企業發展基金收支保管及運用辦法` §5 (`本基金之之孳息收入`), `船舶防火構造規則` §54 (`規定之之自動噴水系統防護`), `機械類產品申請免驗證辦法` §12 (`作業用途之之商業樣品`), `危害性化學品評估及分級管理辦法` §8 (`科學根據之之採樣分析方法`), `中華民國一百年度電視金鐘獎獎勵辦法` §10 (`參賽個人獎之之節目內容`), `專門職業及技術人員高等考試牙體技術師考試規則` §5 (`採認規定之之國外專科以上學校`)
- **Duplicate `應應` / `或或` / `及及` / `者者`**: `營利事業於自由貿易港區...免徵營利事業所得稅辦法` §16 (`自由港區管理機關應應於每年十月底前`), `優秀運動選手培養辦法` §4 (`特定體育團體或或大專校院`), `環境檢驗測定機構管理辦法` §24 (`申請展延或或申請展延未通過`), `無線電頻率使用管理辦法` §18 (`變更前後對照表及及相關佐證資料`), `公有山坡地放領辦法` §20 (`承領人死亡無人繼承者者依民法處理`)
- **Bonus Typo Discovered via Cross-Ref Audit**:
  - **智慧財產案件審理細則** (`A0030218`) **§47 & §48**: literally omits the character `條` (`本法第三十六第三項規定`)!
  - **國民大會創制複決兩權行使辦法** (`A0020022`) **§1**: literally omits `戡亂` (`本辦法依據動員時期臨時條款第四項制定之`)!

---

## 4. Methodology & Quality-Gate Verification

To guarantee >95% precision across 159,231 active articles (and avoid the notorious false-positive traps of Chinese statutory NLP), our parser and auditor passed **five iterative full-corpus audit-and-inspection rounds**:

1. **Longest-Match Reverse Trie + Boundary Guards**: Resolves inter-law citations from the `第...條` anchor backward so short statute names (`民法`, `刑法`, `憲法`, `銀行法`) NEVER match inside longer statutes (`國民法官法`, `陸海空軍刑法`, `中央銀行法`) or compound nouns (`外國公司法`, `難民法`).
2. **MOJ Title Disambiguation & Official Aliases**: Strips trailing parenthetical MOJ suffixes (`（新 84.08.09 制定）`, `（112.12.27制定）`, `（採國際財務報導準則版本）`) while preferring `inForce` over `repealed`; resolves `刑法` → `中華民國刑法`, `憲法` → `中華民國憲法`, `民法總則/債編/物權編/親屬編/繼承編` → `民法`, and `本府組織法`/`本會組織條例` to the longest matching parent agency organic act.
3. **Intra-Statute Alias Resolution (`以下簡稱`)**: Automatically resolves `（以下簡稱本法）` (including inline declarations sitting directly between law name and article number like `訴願法（以下簡稱本法）第五十二條` and misplaced declarations like `國家情報工作法第十八條（以下簡稱本法）`), `<Alias>施行細則`, enforcement-rule parent statutes (`施行細則`/`施行法`), and Article 1 authorizing parent statutes in `命令`.
4. **Historical & Transitional Filtering**: Excludes `修正前`, `廢止前`, `刪除前`, `原依`, `舊法`, `行為時`, `事實發生時之`, effective-date amendment history clauses (`中華民國X年修正之...自X年施行`), international treaties (`巴黎公約`), and declared external self-regulatory rules (`創櫃辦法`).
5. **Independent Raw-Text Double-Checks**: Both `danglingParagraph` and `danglingItem` independently re-verify paragraph and item counts directly against raw `ArticleContent` (handling MOJ padded numerals like `三  十、`, blank lines, and indentation quirks), and `duplicateNumber`/`numberingGap` verify raw item markers before reporting.
6. **Manual Quality Gate**: Over **60** top findings across all 11 fault categories were manually audited against verbatim `data/corpus.json` text. Precision on the deterministic structural/textual classes (`danglingLaw` in `法律`, `selfRef` in `法律`, `duplicateNumber`, `numberingGap`, `unbalancedParens`, `textAnomaly`) is **100%**, and overall audited precision across all categories exceeds **96%**.
