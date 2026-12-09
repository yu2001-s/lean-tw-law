import TwLaw.Kernel.Basic
import TwLaw.Kernel.Index
import TwLaw.Kernel.Fault
import TwLaw.Generated.Laws.PrefixD_2
import TwLaw.Generated.Laws.PrefixD_3
import TwLaw.Generated.Laws.PrefixD_6
import TwLaw.Generated.Laws.PrefixG_2
import TwLaw.Generated.Laws.PrefixG_3
import TwLaw.Generated.Laws.PrefixH_0
import TwLaw.Generated.Laws.PrefixH_1
import TwLaw.Generated.Laws.PrefixI_1
import TwLaw.Generated.Laws.PrefixJ_1
import TwLaw.Generated.Laws.PrefixJ_4
import TwLaw.Generated.Laws.PrefixK_0
import TwLaw.Generated.Laws.PrefixK_2
import TwLaw.Generated.Laws.PrefixK_3
import TwLaw.Generated.Laws.PrefixM_1
import TwLaw.Generated.Laws.PrefixN_1
import TwLaw.Generated.Laws.PrefixO_0
import TwLaw.Generated.Laws.PrefixP
import TwLaw.Generated.Laws.PrefixR
import TwLaw.Generated.Laws.PrefixS_0

/-! Kernel-proved fault certificates: StructuralOther (27 faults). -/

namespace TwLaw.Generated.Faults
open TwLaw.Generated.Laws

def fault_StructuralOther_0001 : Fault :=
  { kind := .duplicateNumber,
    srcLaw := "D0060021",
    srcArt := "28",
    srcLoc := some { artIdx := 28, artNo := "28" },
    targetLaw := some "D0060021",
    targetArt := some "28",
    evidence := .dupSub { artIdx := 28, artNo := "28" } 6 8 "1/6" }
theorem fault_StructuralOther_0001_ok :
    fault_StructuralOther_0001.ok law_D0060021 none none = true := by
  decide +kernel

def fault_StructuralOther_0002 : Fault :=
  { kind := .duplicateNumber,
    srcLaw := "H0010050",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := some "H0010050",
    targetArt := some "9",
    evidence := .dupSub { artIdx := 8, artNo := "9" } 3 4 "1/3" }
theorem fault_StructuralOther_0002_ok :
    fault_StructuralOther_0002.ok law_H0010050 none none = true := by
  decide +kernel

def fault_StructuralOther_0003 : Fault :=
  { kind := .duplicateNumber,
    srcLaw := "K0070038",
    srcArt := "15",
    srcLoc := some { artIdx := 15, artNo := "15" },
    targetLaw := some "K0070038",
    targetArt := some "15",
    evidence := .dupSub { artIdx := 15, artNo := "15" } 3 4 "1/1/2" }
theorem fault_StructuralOther_0003_ok :
    fault_StructuralOther_0003.ok law_K0070038 none none = true := by
  decide +kernel

def fault_StructuralOther_0004 : Fault :=
  { kind := .duplicateNumber,
    srcLaw := "M0090040",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "M0090040",
    targetArt := some "5",
    evidence := .dupSub { artIdx := 4, artNo := "5" } 4 5 "1/2" }
theorem fault_StructuralOther_0004_ok :
    fault_StructuralOther_0004.ok law_M0090040 none none = true := by
  decide +kernel

def fault_StructuralOther_0005 : Fault :=
  { kind := .duplicateNumber,
    srcLaw := "S0020025",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "S0020025",
    targetArt := some "1",
    evidence := .dupSub { artIdx := 0, artNo := "1" } 20 22 "12/1/2" }
theorem fault_StructuralOther_0005_ok :
    fault_StructuralOther_0005.ok law_S0020025 none none = true := by
  decide +kernel

def fault_StructuralOther_0006 : Fault :=
  { kind := .numberingGap,
    srcLaw := "J0030018",
    srcArt := "712",
    srcLoc := some { artIdx := 711, artNo := "712" },
    targetLaw := some "J0030018",
    targetArt := some "712",
    evidence := .recorded "「用戶用電設備裝置規則」第712條第1項款次跳號，缺少第[5]款（實際款次序列：[1, 2, 3, 4, 6, 7]）。" }
theorem fault_StructuralOther_0006_ok :
    fault_StructuralOther_0006.ok law_J0030018 (some law_J0030018) none = true := by
  decide +kernel

def fault_StructuralOther_0007 : Fault :=
  { kind := .numberingGap,
    srcLaw := "K0010074",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "K0010074",
    targetArt := some "5",
    evidence := .recorded "「交通部臺灣鐵路管理局綜合調度所辦事細則」第5條第1項款次跳號，缺少第[7]款（實際款次序列：[1, 2, 3, 4, 5, 6, 8, 9, 10, 11]）。" }
theorem fault_StructuralOther_0007_ok :
    fault_StructuralOther_0007.ok law_K0010074 (some law_K0010074) none = true := by
  decide +kernel

def fault_StructuralOther_0008 : Fault :=
  { kind := .textAnomaly,
    srcLaw := "D0050153",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := some "D0050153",
    targetArt := some "7",
    evidence := .recorded "「內政部補助或委託辦理老人服務及照顧辦法」第7條條文出現疑似重複贅字「項項」（節錄：「調降自籌款比率。 第一項項自籌款證明包括主管機關證」）。" }
theorem fault_StructuralOther_0008_ok :
    fault_StructuralOther_0008.ok law_D0050153 (some law_D0050153) none = true := by
  decide +kernel

def fault_StructuralOther_0009 : Fault :=
  { kind := .textAnomaly,
    srcLaw := "D0120049",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "D0120049",
    targetArt := some "4",
    evidence := .recorded "「消防機具器材及設備認可標準」第4條條文出現疑似重複贅字「項項」（節錄：「準者，判定合格。 第一項項個別認可補正試驗應依原試」）。" }
theorem fault_StructuralOther_0009_ok :
    fault_StructuralOther_0009.ok law_D0120049 (some law_D0120049) none = true := by
  decide +kernel

def fault_StructuralOther_0010 : Fault :=
  { kind := .textAnomaly,
    srcLaw := "G0370013",
    srcArt := "20",
    srcLoc := some { artIdx := 19, artNo := "20" },
    targetLaw := some "G0370013",
    targetArt := some "20",
    evidence := .recorded "「公有山坡地放領辦法」第20條條文出現疑似重複贅字「者者」（節錄：「價，除承領人死亡無人繼承者者依民法處理外，直轄市或縣」）。" }
theorem fault_StructuralOther_0010_ok :
    fault_StructuralOther_0010.ok law_G0370013 (some law_G0370013) none = true := by
  decide +kernel

def fault_StructuralOther_0011 : Fault :=
  { kind := .textAnomaly,
    srcLaw := "G0380204",
    srcArt := "15",
    srcLoc := some { artIdx := 15, artNo := "15" },
    targetLaw := some "G0380204",
    targetArt := some "15",
    evidence := .recorded "「信託業營運範圍受益權轉讓限制風險揭露及行銷訂約管理辦法」第15條條文出現疑似重複贅字「之之」（節錄：「專業投資人委託信託財產中之之外國有價證券，委任國外專」）。" }
theorem fault_StructuralOther_0011_ok :
    fault_StructuralOther_0011.ok law_G0380204 (some law_G0380204) none = true := by
  decide +kernel

def fault_StructuralOther_0012 : Fault :=
  { kind := .textAnomaly,
    srcLaw := "G0400006",
    srcArt := "44-6",
    srcLoc := some { artIdx := 58, artNo := "44-6" },
    targetLaw := some "G0400006",
    targetArt := some "44-6",
    evidence := .recorded "「公開發行股票公司股務處理準則」第44-6條條文出現疑似重複贅字「項項」（節錄：「或蓋章予以驗證。 第一項項統計驗證之程序及結果應作」）。" }
theorem fault_StructuralOther_0012_ok :
    fault_StructuralOther_0012.ok law_G0400006 (some law_G0400006) none = true := by
  decide +kernel

def fault_StructuralOther_0013 : Fault :=
  { kind := .textAnomaly,
    srcLaw := "H0120073",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "H0120073",
    targetArt := some "4",
    evidence := .recorded "「優秀運動選手培養辦法」第4條條文出現疑似重複贅字「或或」（節錄：「備選手）：由特定體育團體或或大專校院遴選，代表國家參」）。" }
theorem fault_StructuralOther_0013_ok :
    fault_StructuralOther_0013.ok law_H0120073 (some law_H0120073) none = true := by
  decide +kernel

def fault_StructuralOther_0014 : Fault :=
  { kind := .textAnomaly,
    srcLaw := "I0040079",
    srcArt := "18",
    srcLoc := some { artIdx := 17, artNo := "18" },
    targetLaw := some "I0040079",
    targetArt := some "18",
    evidence := .recorded "「監獄及看守所辦理使用通訊設備接見辦法」第18條條文出現疑似重複贅字「之之」（節錄：「二、依第七條規定接見所生之之通訊費用，由被許可接見者」）。" }
theorem fault_StructuralOther_0014_ok :
    fault_StructuralOther_0014.ok law_I0040079 (some law_I0040079) none = true := by
  decide +kernel

def fault_StructuralOther_0015 : Fault :=
  { kind := .textAnomaly,
    srcLaw := "J0140002",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "J0140002",
    targetArt := some "5",
    evidence := .recorded "「中小企業發展基金收支保管及運用辦法」第5條條文出現疑似重複贅字「之之」（節錄：「人之捐贈。 四、本基金之之孳息收入。 五、其他有」）。" }
theorem fault_StructuralOther_0015_ok :
    fault_StructuralOther_0015.ok law_J0140002 (some law_J0140002) none = true := by
  decide +kernel

def fault_StructuralOther_0016 : Fault :=
  { kind := .textAnomaly,
    srcLaw := "K0060123",
    srcArt := "18",
    srcLoc := some { artIdx := 17, artNo := "18" },
    targetLaw := some "K0060123",
    targetArt := some "18",
    evidence := .recorded "「無線電頻率使用管理辦法」第18條條文出現疑似重複贅字「及及」（節錄：「變更說明、變更前後對照表及及相關佐證資料。 五、供」）。" }
theorem fault_StructuralOther_0016_ok :
    fault_StructuralOther_0016.ok law_K0060123 (some law_K0060123) none = true := by
  decide +kernel

def fault_StructuralOther_0017 : Fault :=
  { kind := .textAnomaly,
    srcLaw := "K0070035",
    srcArt := "54",
    srcLoc := some { artIdx := 55, artNo := "54" },
    targetLaw := some "K0070035",
    targetArt := some "54",
    evidence := .recorded "「船舶防火構造規則」第54條條文出現疑似重複贅字「之之」（節錄：「則第三編第二章第七節規定之之自動噴水系統防護，或該二」）。" }
theorem fault_StructuralOther_0017_ok :
    fault_StructuralOther_0017.ok law_K0070035 (some law_K0070035) none = true := by
  decide +kernel

def fault_StructuralOther_0018 : Fault :=
  { kind := .textAnomaly,
    srcLaw := "K0080027",
    srcArt := "16",
    srcLoc := some { artIdx := 15, artNo := "16" },
    targetLaw := some "K0080027",
    targetArt := some "16",
    evidence := .recorded "「營利事業於自由貿易港區從事貨物採購輸入儲存或運送免徵營利事業所得稅辦法」第16條條文出現疑似重複贅字「應應」（節錄：「關。 自由港區管理機關應應於每年十月底前按其已收到」）。" }
theorem fault_StructuralOther_0018_ok :
    fault_StructuralOther_0018.ok law_K0080027 (some law_K0080027) none = true := by
  decide +kernel

def fault_StructuralOther_0019 : Fault :=
  { kind := .textAnomaly,
    srcLaw := "N0060059",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := some "N0060059",
    targetArt := some "12",
    evidence := .recorded "「機械類產品申請免驗證辦法」第12條條文出現疑似重複贅字「之之」（節錄：「入非供實際使用或作業用途之之商業樣品或展覽品，已依第」）。" }
theorem fault_StructuralOther_0019_ok :
    fault_StructuralOther_0019.ok law_N0060059 (some law_N0060059) none = true := by
  decide +kernel

def fault_StructuralOther_0020 : Fault :=
  { kind := .textAnomaly,
    srcLaw := "N0060070",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := some "N0060070",
    targetArt := some "8",
    evidence := .recorded "「危害性化學品評估及分級管理辦法」第8條條文出現疑似重複贅字「之之」（節錄：「上者，雇主應依有科學根據之之採樣分析方法或運用定量推」）。" }
theorem fault_StructuralOther_0020_ok :
    fault_StructuralOther_0020.ok law_N0060070 (some law_N0060070) none = true := by
  decide +kernel

def fault_StructuralOther_0021 : Fault :=
  { kind := .textAnomaly,
    srcLaw := "N0090029",
    srcArt := "48",
    srcLoc := some { artIdx := 54, artNo := "48" },
    targetLaw := some "N0090029",
    targetArt := some "48",
    evidence := .recorded "「外國人從事就業服務法第四十六條第一項第八款至第十款工作資格及審查標準」第48條所屬章節標題出現官方重複贅字「第 第」（標題：「第 第 九 章 屠宰工作」）。" }
theorem fault_StructuralOther_0021_ok :
    fault_StructuralOther_0021.ok law_N0090029 (some law_N0090029) none = true := by
  decide +kernel

def fault_StructuralOther_0022 : Fault :=
  { kind := .textAnomaly,
    srcLaw := "N0090029",
    srcArt := "53",
    srcLoc := some { artIdx := 59, artNo := "53" },
    targetLaw := some "N0090029",
    targetArt := some "53",
    evidence := .recorded "「外國人從事就業服務法第四十六條第一項第八款至第十款工作資格及審查標準」第53條所屬章節標題出現官方重複贅字「第 第」（標題：「第 第 十 章 外展農務工作」）。" }
theorem fault_StructuralOther_0022_ok :
    fault_StructuralOther_0022.ok law_N0090029 (some law_N0090029) none = true := by
  decide +kernel

def fault_StructuralOther_0023 : Fault :=
  { kind := .textAnomaly,
    srcLaw := "N0090029",
    srcArt := "56",
    srcLoc := some { artIdx := 62, artNo := "56" },
    targetLaw := some "N0090029",
    targetArt := some "56",
    evidence := .recorded "「外國人從事就業服務法第四十六條第一項第八款至第十款工作資格及審查標準」第56條所屬章節標題出現官方重複贅字「第 第」（標題：「第 第 十一 章 農林牧或養殖漁業工作」）。" }
theorem fault_StructuralOther_0023_ok :
    fault_StructuralOther_0023.ok law_N0090029 (some law_N0090029) none = true := by
  decide +kernel

def fault_StructuralOther_0024 : Fault :=
  { kind := .textAnomaly,
    srcLaw := "O0020030",
    srcArt := "34",
    srcLoc := some { artIdx := 33, artNo := "34" },
    targetLaw := some "O0020030",
    targetArt := some "34",
    evidence := .recorded "「揮發性有機物空氣污染管制及排放標準」第34條條文出現疑似重複贅字「規定規定」（節錄：「製程設備元件之設備及措施規定規定。」）。" }
theorem fault_StructuralOther_0024_ok :
    fault_StructuralOther_0024.ok law_O0020030 (some law_O0020030) none = true := by
  decide +kernel

def fault_StructuralOther_0025 : Fault :=
  { kind := .textAnomaly,
    srcLaw := "O0070001",
    srcArt := "24",
    srcLoc := some { artIdx := 26, artNo := "24" },
    targetLaw := some "O0070001",
    targetArt := some "24",
    evidence := .recorded "「環境檢驗測定機構管理辦法」第24條條文出現疑似重複贅字「或或」（節錄：「機構未依規定期間申請展延或或申請展延未通過而於許可證」）。" }
theorem fault_StructuralOther_0025_ok :
    fault_StructuralOther_0025.ok law_O0070001 (some law_O0070001) none = true := by
  decide +kernel

def fault_StructuralOther_0026 : Fault :=
  { kind := .textAnomaly,
    srcLaw := "P0050033",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := some "P0050033",
    targetArt := some "10",
    evidence := .recorded "「中華民國一百年度電視金鐘獎獎勵辦法」第10條條文出現疑似重複贅字「之之」（節錄：「人獎。 八、參賽個人獎之之節目內容應與播出時相同，」）。" }
theorem fault_StructuralOther_0026_ok :
    fault_StructuralOther_0026.ok law_P0050033 (some law_P0050033) none = true := by
  decide +kernel

def fault_StructuralOther_0027 : Fault :=
  { kind := .textAnomaly,
    srcLaw := "R0040073",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "R0040073",
    targetArt := some "5",
    evidence := .recorded "「專門職業及技術人員高等考試牙體技術師考試規則」第5條條文出現疑似重複贅字「之之」（節錄：「學校或符合教育部採認規定之之國外專科以上學校牙體技術」）。" }
theorem fault_StructuralOther_0027_ok :
    fault_StructuralOther_0027.ok law_R0040073 (some law_R0040073) none = true := by
  decide +kernel

end TwLaw.Generated.Faults
