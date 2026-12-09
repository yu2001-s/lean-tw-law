import TwLaw.Kernel.Basic
import TwLaw.Kernel.Index
import TwLaw.Kernel.Fault
import TwLaw.Generated.Laws.PrefixA_0
import TwLaw.Generated.Laws.PrefixD_2
import TwLaw.Generated.Laws.PrefixD_6
import TwLaw.Generated.Laws.PrefixE
import TwLaw.Generated.Laws.PrefixF_1
import TwLaw.Generated.Laws.PrefixG_1
import TwLaw.Generated.Laws.PrefixG_4
import TwLaw.Generated.Laws.PrefixH_0
import TwLaw.Generated.Laws.PrefixH_2
import TwLaw.Generated.Laws.PrefixJ_0
import TwLaw.Generated.Laws.PrefixK_0
import TwLaw.Generated.Laws.PrefixK_1
import TwLaw.Generated.Laws.PrefixK_2
import TwLaw.Generated.Laws.PrefixK_4
import TwLaw.Generated.Laws.PrefixL_1
import TwLaw.Generated.Laws.PrefixM_0
import TwLaw.Generated.Laws.PrefixN_1
import TwLaw.Generated.Laws.PrefixO_0
import TwLaw.Generated.Laws.PrefixQ
import TwLaw.Generated.Laws.PrefixS_0

/-! Kernel-proved fault certificates: DanglingLaw (37 faults). -/

namespace TwLaw.Generated.Faults
open TwLaw.Generated.Laws

def fault_DanglingLaw_0001 : Fault :=
  { kind := .danglingLaw,
    srcLaw := "A0010053",
    srcArt := "57-1",
    srcLoc := some { artIdx := 82, artNo := "57-1" },
    targetLaw := none,
    targetArt := some "5",
    evidence := .recorded "「法院組織法」第57-1條引用「司法院大法官審理案件法」，但全國法規資料庫現行及廢止法規中均查無此法規名稱。" }
theorem fault_DanglingLaw_0001_ok :
    fault_DanglingLaw_0001.ok law_A0010053 none none = true := by
  decide +kernel

def fault_DanglingLaw_0002 : Fault :=
  { kind := .danglingLaw,
    srcLaw := "A0010055",
    srcArt := "16-1",
    srcLoc := some { artIdx := 29, artNo := "16-1" },
    targetLaw := none,
    targetArt := some "5",
    evidence := .recorded "「行政法院組織法」第16-1條引用「司法院大法官審理案件法」，但全國法規資料庫現行及廢止法規中均查無此法規名稱。" }
theorem fault_DanglingLaw_0002_ok :
    fault_DanglingLaw_0002.ok law_A0010055 none none = true := by
  decide +kernel

def fault_DanglingLaw_0003 : Fault :=
  { kind := .danglingLaw,
    srcLaw := "G0340115",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := some "18",
    evidence := .recorded "「所得基本稅額條例」第7條引用「科學工業園區設置管理條例」，但全國法規資料庫現行及廢止法規中均查無此法規名稱。" }
theorem fault_DanglingLaw_0003_ok :
    fault_DanglingLaw_0003.ok law_G0340115 none none = true := by
  decide +kernel

def fault_DanglingLaw_0004 : Fault :=
  { kind := .danglingLaw,
    srcLaw := "H0000056",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := some "19",
    evidence := .recorded "「國家文化藝術基金會設置條例」第1條引用「文化藝術獎助條例」，但全國法規資料庫現行及廢止法規中均查無此法規名稱。" }
theorem fault_DanglingLaw_0004_ok :
    fault_DanglingLaw_0004.ok law_H0000056 none none = true := by
  decide +kernel

def fault_DanglingLaw_0005 : Fault :=
  { kind := .danglingLaw,
    srcLaw := "H0000056",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := some "24",
    evidence := .recorded "「國家文化藝術基金會設置條例」第4條引用「文化藝術獎助條例」，但全國法規資料庫現行及廢止法規中均查無此法規名稱。" }
theorem fault_DanglingLaw_0005_ok :
    fault_DanglingLaw_0005.ok law_H0000056 none none = true := by
  decide +kernel

def fault_DanglingLaw_0006 : Fault :=
  { kind := .danglingLaw,
    srcLaw := "J0000020",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := some "7",
    evidence := .recorded "「經濟部加工出口區管理處所屬各分處組織通則」第1條引用「加工出口區設置管理條例」，但全國法規資料庫現行及廢止法規中均查無此法規名稱。" }
theorem fault_DanglingLaw_0006_ok :
    fault_DanglingLaw_0006.ok law_J0000020 none none = true := by
  decide +kernel

def fault_DanglingLaw_0007 : Fault :=
  { kind := .danglingLaw,
    srcLaw := "K0000059",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := some "6",
    evidence := .recorded "「交通部公路總局各區養護工程處組織通則」第1條引用「交通部公路總局組織條例」，但全國法規資料庫現行及廢止法規中均查無此法規名稱。" }
theorem fault_DanglingLaw_0007_ok :
    fault_DanglingLaw_0007.ok law_K0000059 none none = true := by
  decide +kernel

def fault_DanglingLaw_0008 : Fault :=
  { kind := .danglingLaw,
    srcLaw := "K0000060",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := some "10",
    evidence := .recorded "「交通部公路總局材料試驗所組織條例」第1條引用「交通部公路總局組織條例」，但全國法規資料庫現行及廢止法規中均查無此法規名稱。" }
theorem fault_DanglingLaw_0008_ok :
    fault_DanglingLaw_0008.ok law_K0000060 none none = true := by
  decide +kernel

def fault_DanglingLaw_0009 : Fault :=
  { kind := .danglingLaw,
    srcLaw := "K0000061",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := some "8",
    evidence := .recorded "「交通部公路總局各區監理所組織通則」第1條引用「交通部公路總局組織條例」，但全國法規資料庫現行及廢止法規中均查無此法規名稱。" }
theorem fault_DanglingLaw_0009_ok :
    fault_DanglingLaw_0009.ok law_K0000061 none none = true := by
  decide +kernel

def fault_DanglingLaw_0010 : Fault :=
  { kind := .danglingLaw,
    srcLaw := "K0120001",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := some "52",
    evidence := .recorded "「大眾捷運法」第7條引用「都巿計畫法」，但全國法規資料庫現行及廢止法規中均查無此法規名稱。" }
theorem fault_DanglingLaw_0010_ok :
    fault_DanglingLaw_0010.ok law_K0120001 none none = true := by
  decide +kernel

def fault_DanglingLaw_0011 : Fault :=
  { kind := .danglingLaw,
    srcLaw := "Q0010003",
    srcArt := "42",
    srcLoc := some { artIdx := 45, artNo := "42" },
    targetLaw := none,
    targetArt := some "30",
    evidence := .recorded "「香港澳門關係條例」第42條引用「商務仲裁條例」，但全國法規資料庫現行及廢止法規中均查無此法規名稱。" }
theorem fault_DanglingLaw_0011_ok :
    fault_DanglingLaw_0011.ok law_Q0010003 none none = true := by
  decide +kernel

def fault_DanglingLaw_0012 : Fault :=
  { kind := .danglingLaw,
    srcLaw := "Q0010003",
    srcArt := "42",
    srcLoc := some { artIdx := 45, artNo := "42" },
    targetLaw := none,
    targetArt := some "34",
    evidence := .recorded "「香港澳門關係條例」第42條引用「商務仲裁條例」，但全國法規資料庫現行及廢止法規中均查無此法規名稱。" }
theorem fault_DanglingLaw_0012_ok :
    fault_DanglingLaw_0012.ok law_Q0010003 none none = true := by
  decide +kernel

def fault_DanglingLaw_0013 : Fault :=
  { kind := .danglingLaw,
    srcLaw := "D0050090",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := some "3",
    evidence := .recorded "「身心障礙者參加社會保險保險費補助辦法」第2條引用「殘障福利法」，但全國法規資料庫現行及廢止法規中均查無此法規名稱。" }
theorem fault_DanglingLaw_0013_ok :
    fault_DanglingLaw_0013.ok law_D0050090 none none = true := by
  decide +kernel

def fault_DanglingLaw_0014 : Fault :=
  { kind := .danglingLaw,
    srcLaw := "D0110002",
    srcArt := "10",
    srcLoc := some { artIdx := 10, artNo := "10" },
    targetLaw := none,
    targetArt := some "45-1",
    evidence := .recorded "「各級選舉委員會執行監察職務準則」第10條引用「總統選罷法施行細則」，但全國法規資料庫現行及廢止法規中均查無此法規名稱。" }
theorem fault_DanglingLaw_0014_ok :
    fault_DanglingLaw_0014.ok law_D0110002 none none = true := by
  decide +kernel

def fault_DanglingLaw_0015 : Fault :=
  { kind := .danglingLaw,
    srcLaw := "E0000021",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := some "7",
    evidence := .recorded "「台灣美國事務委員會編制表」第1條引用「北美事務協調委員會暫行組織規程」，但全國法規資料庫現行及廢止法規中均查無此法規名稱。" }
theorem fault_DanglingLaw_0015_ok :
    fault_DanglingLaw_0015.ok law_E0000021 none none = true := by
  decide +kernel

def fault_DanglingLaw_0016 : Fault :=
  { kind := .danglingLaw,
    srcLaw := "F0150004",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := some "23",
    evidence := .recorded "「國軍退除役官兵建築住宅租用公有土地減租優待辦法」第3條引用「輔導條例」，但全國法規資料庫現行及廢止法規中均查無此法規名稱。" }
theorem fault_DanglingLaw_0016_ok :
    fault_DanglingLaw_0016.ok law_F0150004 none none = true := by
  decide +kernel

def fault_DanglingLaw_0017 : Fault :=
  { kind := .danglingLaw,
    srcLaw := "G0400062",
    srcArt := "23",
    srcLoc := some { artIdx := 23, artNo := "23" },
    targetLaw := none,
    targetArt := some "3",
    evidence := .recorded "「發行人募集與發行海外有價證券處理準則」第23條引用「上櫃審查準則」，但全國法規資料庫現行及廢止法規中均查無此法規名稱。" }
theorem fault_DanglingLaw_0017_ok :
    fault_DanglingLaw_0017.ok law_G0400062 none none = true := by
  decide +kernel

def fault_DanglingLaw_0018 : Fault :=
  { kind := .danglingLaw,
    srcLaw := "G0400062",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := some "3",
    evidence := .recorded "「發行人募集與發行海外有價證券處理準則」第3條引用「上櫃審查準則」，但全國法規資料庫現行及廢止法規中均查無此法規名稱。" }
theorem fault_DanglingLaw_0018_ok :
    fault_DanglingLaw_0018.ok law_G0400062 none none = true := by
  decide +kernel

def fault_DanglingLaw_0019 : Fault :=
  { kind := .danglingLaw,
    srcLaw := "G0400154",
    srcArt := "22",
    srcLoc := some { artIdx := 21, artNo := "22" },
    targetLaw := none,
    targetArt := some "8",
    evidence := .recorded "「公開收購不動產投資信託受益證券管理辦法」第22條引用「不動產證券化處理辦法」，但全國法規資料庫現行及廢止法規中均查無此法規名稱。" }
theorem fault_DanglingLaw_0019_ok :
    fault_DanglingLaw_0019.ok law_G0400154 none none = true := by
  decide +kernel

def fault_DanglingLaw_0020 : Fault :=
  { kind := .danglingLaw,
    srcLaw := "G0400154",
    srcArt := "23",
    srcLoc := some { artIdx := 22, artNo := "23" },
    targetLaw := none,
    targetArt := some "8",
    evidence := .recorded "「公開收購不動產投資信託受益證券管理辦法」第23條引用「不動產證券化處理辦法」，但全國法規資料庫現行及廢止法規中均查無此法規名稱。" }
theorem fault_DanglingLaw_0020_ok :
    fault_DanglingLaw_0020.ok law_G0400154 none none = true := by
  decide +kernel

def fault_DanglingLaw_0021 : Fault :=
  { kind := .danglingLaw,
    srcLaw := "G0400154",
    srcArt := "34",
    srcLoc := some { artIdx := 33, artNo := "34" },
    targetLaw := none,
    targetArt := some "8",
    evidence := .recorded "「公開收購不動產投資信託受益證券管理辦法」第34條引用「不動產證券化處理辦法」，但全國法規資料庫現行及廢止法規中均查無此法規名稱。" }
theorem fault_DanglingLaw_0021_ok :
    fault_DanglingLaw_0021.ok law_G0400154 none none = true := by
  decide +kernel

def fault_DanglingLaw_0022 : Fault :=
  { kind := .danglingLaw,
    srcLaw := "H0020047",
    srcArt := "13",
    srcLoc := some { artIdx := 12, artNo := "13" },
    targetLaw := none,
    targetArt := some "5",
    evidence := .recorded "「原住民族教育法施行細則」第13條引用「學校型態實驗教育條例」，但全國法規資料庫現行及廢止法規中均查無此法規名稱。" }
theorem fault_DanglingLaw_0022_ok :
    fault_DanglingLaw_0022.ok law_H0020047 none none = true := by
  decide +kernel

def fault_DanglingLaw_0023 : Fault :=
  { kind := .danglingLaw,
    srcLaw := "H0170028",
    srcArt := "14",
    srcLoc := some { artIdx := 13, artNo := "14" },
    targetLaw := none,
    targetArt := some "11",
    evidence := .recorded "「九二一地震災區公有歷史建築管理維護辦法」第14條引用「九二一地農災區歷史建築補助獎勵辦法」，但全國法規資料庫現行及廢止法規中均查無此法規名稱。" }
theorem fault_DanglingLaw_0023_ok :
    fault_DanglingLaw_0023.ok law_H0170028 none none = true := by
  decide +kernel

def fault_DanglingLaw_0024 : Fault :=
  { kind := .danglingLaw,
    srcLaw := "K0040003",
    srcArt := "92",
    srcLoc := some { artIdx := 115, artNo := "92" },
    targetLaw := none,
    targetArt := some "12",
    evidence := .recorded "「汽車運輸業管理規則」第92條引用「營業小客車駕駛人執業登記管理辦法」，但全國法規資料庫現行及廢止法規中均查無此法規名稱。" }
theorem fault_DanglingLaw_0024_ok :
    fault_DanglingLaw_0024.ok law_K0040003 none none = true := by
  decide +kernel

def fault_DanglingLaw_0025 : Fault :=
  { kind := .danglingLaw,
    srcLaw := "K0060050",
    srcArt := "34",
    srcLoc := some { artIdx := 49, artNo := "34" },
    targetLaw := none,
    targetArt := some "15",
    evidence := .recorded "「固定通信業務管理規則」第34條引用「用戶建築物屋內外電信設備裝置規則」，但全國法規資料庫現行及廢止法規中均查無此法規名稱。" }
theorem fault_DanglingLaw_0025_ok :
    fault_DanglingLaw_0025.ok law_K0060050 none none = true := by
  decide +kernel

def fault_DanglingLaw_0026 : Fault :=
  { kind := .danglingLaw,
    srcLaw := "L0040015",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := some "37",
    evidence := .recorded "「食品衛生檢驗委託辦法」第1條引用「食品衛生管理法」，但全國法規資料庫現行及廢止法規中均查無此法規名稱。" }
theorem fault_DanglingLaw_0026_ok :
    fault_DanglingLaw_0026.ok law_L0040015 none none = true := by
  decide +kernel

def fault_DanglingLaw_0027 : Fault :=
  { kind := .danglingLaw,
    srcLaw := "L0040067",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := some "17",
    evidence := .recorded "「免洗筷衛生標準」第1條引用「食品衛生管理法」，但全國法規資料庫現行及廢止法規中均查無此法規名稱。" }
theorem fault_DanglingLaw_0027_ok :
    fault_DanglingLaw_0027.ok law_L0040067 none none = true := by
  decide +kernel

def fault_DanglingLaw_0028 : Fault :=
  { kind := .danglingLaw,
    srcLaw := "L0040080",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := some "17",
    evidence := .recorded "「食品用丁烷衛生標準」第1條引用「食品衛生管理法」，但全國法規資料庫現行及廢止法規中均查無此法規名稱。" }
theorem fault_DanglingLaw_0028_ok :
    fault_DanglingLaw_0028.ok law_L0040080 none none = true := by
  decide +kernel

def fault_DanglingLaw_0029 : Fault :=
  { kind := .danglingLaw,
    srcLaw := "L0040081",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := some "17",
    evidence := .recorded "「食品用丙烷衛生標準」第1條引用「食品衛生管理法」，但全國法規資料庫現行及廢止法規中均查無此法規名稱。" }
theorem fault_DanglingLaw_0029_ok :
    fault_DanglingLaw_0029.ok law_L0040081 none none = true := by
  decide +kernel

def fault_DanglingLaw_0030 : Fault :=
  { kind := .danglingLaw,
    srcLaw := "L0040103",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := some "17",
    evidence := .recorded "「食品原料口香糖及泡泡糖基劑衛生標準」第1條引用「食品衛生管理法」，但全國法規資料庫現行及廢止法規中均查無此法規名稱。" }
theorem fault_DanglingLaw_0030_ok :
    fault_DanglingLaw_0030.ok law_L0040103 none none = true := by
  decide +kernel

def fault_DanglingLaw_0031 : Fault :=
  { kind := .danglingLaw,
    srcLaw := "L0040104",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := some "17",
    evidence := .recorded "「嬰兒奶嘴之亞硝胺限量標準」第1條引用「食品衛生管理法」，但全國法規資料庫現行及廢止法規中均查無此法規名稱。" }
theorem fault_DanglingLaw_0031_ok :
    fault_DanglingLaw_0031.ok law_L0040104 none none = true := by
  decide +kernel

def fault_DanglingLaw_0032 : Fault :=
  { kind := .danglingLaw,
    srcLaw := "L0040108",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := some "17",
    evidence := .recorded "「卵磷脂衛生標準」第1條引用「食品衛生管理法」，但全國法規資料庫現行及廢止法規中均查無此法規名稱。" }
theorem fault_DanglingLaw_0032_ok :
    fault_DanglingLaw_0032.ok law_L0040108 none none = true := by
  decide +kernel

def fault_DanglingLaw_0033 : Fault :=
  { kind := .danglingLaw,
    srcLaw := "L0040113",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := some "42",
    evidence := .recorded "「食品查核檢驗管制措施辦法」第1條引用「食品衛生管理法」，但全國法規資料庫現行及廢止法規中均查無此法規名稱。" }
theorem fault_DanglingLaw_0033_ok :
    fault_DanglingLaw_0033.ok law_L0040113 none none = true := by
  decide +kernel

def fault_DanglingLaw_0034 : Fault :=
  { kind := .danglingLaw,
    srcLaw := "M0030098",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := none,
    targetArt := some "3",
    evidence := .recorded "「有機農產品有機轉型期農產品標示及標章管理辦法」第11條引用「農產品標章管理辦法」，但全國法規資料庫現行及廢止法規中均查無此法規名稱。" }
theorem fault_DanglingLaw_0034_ok :
    fault_DanglingLaw_0034.ok law_M0030098 none none = true := by
  decide +kernel

def fault_DanglingLaw_0035 : Fault :=
  { kind := .danglingLaw,
    srcLaw := "N0080019",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := some "18",
    evidence := .recorded "「雇主聘僱本國籍照顧服務員補助辦法」第2條引用「顧符合審查標準」，但全國法規資料庫現行及廢止法規中均查無此法規名稱。" }
theorem fault_DanglingLaw_0035_ok :
    fault_DanglingLaw_0035.ok law_N0080019 none none = true := by
  decide +kernel

def fault_DanglingLaw_0036 : Fault :=
  { kind := .danglingLaw,
    srcLaw := "O0020141",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := some "16",
    evidence := .recorded "「氫氟碳化物管理辦法」第2條引用「氟氯烴消費量管理辦法」，但全國法規資料庫現行及廢止法規中均查無此法規名稱。" }
theorem fault_DanglingLaw_0036_ok :
    fault_DanglingLaw_0036.ok law_O0020141 none none = true := by
  decide +kernel

def fault_DanglingLaw_0037 : Fault :=
  { kind := .danglingLaw,
    srcLaw := "S0080027",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := some "6",
    evidence := .recorded "「中央健康保險局現職人員轉任行政院衛生署中央健康保險局比照改任官職等級及退撫事項辦法」第1條引用「行政院衛生署中央健康保險局組織法」，但全國法規資料庫現行及廢止法規中均查無此法規名稱。" }
theorem fault_DanglingLaw_0037_ok :
    fault_DanglingLaw_0037.ok law_S0080027 none none = true := by
  decide +kernel

end TwLaw.Generated.Faults
