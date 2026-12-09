import TwLaw.Kernel.Basic
import TwLaw.Kernel.Index
import TwLaw.Kernel.Fault
import TwLaw.Generated.Laws.PrefixA_0
import TwLaw.Generated.Laws.PrefixA_1
import TwLaw.Generated.Laws.PrefixA_2
import TwLaw.Generated.Laws.PrefixA_3
import TwLaw.Generated.Laws.PrefixC_1
import TwLaw.Generated.Laws.PrefixD_0
import TwLaw.Generated.Laws.PrefixD_1
import TwLaw.Generated.Laws.PrefixD_3
import TwLaw.Generated.Laws.PrefixD_4
import TwLaw.Generated.Laws.PrefixD_5
import TwLaw.Generated.Laws.PrefixD_6
import TwLaw.Generated.Laws.PrefixN_0
import TwLaw.Generated.Laws.PrefixO_1
import TwLaw.Generated.Laws.PrefixP
import TwLaw.Generated.Laws.PrefixQ
import TwLaw.Generated.Laws.PrefixR
import TwLaw.Generated.Laws.PrefixS_0
import TwLaw.Generated.Laws.PrefixS_1
import TwLaw.Generated.Laws.PrefixT
import TwLaw.Generated.Laws.PrefixU

/-! Kernel-proved fault certificates: Outdated_2 (250 faults). -/

namespace TwLaw.Generated.Faults
open TwLaw.Generated.Laws

def fault_Outdated_2_0001 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0130001",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_2_0001_ok :
    fault_Outdated_2_0001.ok law_O0130001 none none = true := by
  decide +kernel

def fault_Outdated_2_0002 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "P0000007",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院新聞局」（現為：2012年5月20日裁撤（業務移交文化部、外交部、NCC及行政院新聞傳播處））。" }
theorem fault_Outdated_2_0002_ok :
    fault_Outdated_2_0002.ok law_P0000007 none none = true := by
  decide +kernel

def fault_Outdated_2_0003 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "P0050030",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院新聞局」（現為：2012年5月20日裁撤（業務移交文化部、外交部、NCC及行政院新聞傳播處））。" }
theorem fault_Outdated_2_0003_ok :
    fault_Outdated_2_0003.ok law_P0050030 none none = true := by
  decide +kernel

def fault_Outdated_2_0004 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "P0050030",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2014 年裁撤／改制之「行政院勞工委員會」（現為：勞動部（2014年2月17日升格改制））。" }
theorem fault_Outdated_2_0004_ok :
    fault_Outdated_2_0004.ok law_P0050030 none none = true := by
  decide +kernel

def fault_Outdated_2_0005 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "P0050030",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院新聞局」（現為：2012年5月20日裁撤（業務移交文化部、外交部、NCC及行政院新聞傳播處））。" }
theorem fault_Outdated_2_0005_ok :
    fault_Outdated_2_0005.ok law_P0050030 none none = true := by
  decide +kernel

def fault_Outdated_2_0006 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "Q0000001",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院大陸委員會」（現為：大陸委員會（2018年7月2日改制更名））。" }
theorem fault_Outdated_2_0006_ok :
    fault_Outdated_2_0006.ok law_Q0000001 none none = true := by
  decide +kernel

def fault_Outdated_2_0007 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "Q0000001",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省（市）政府」（現為：直轄市及縣（市）政府（1998年精省、2018–2019年兩省政府均已去任務化））。" }
theorem fault_Outdated_2_0007_ok :
    fault_Outdated_2_0007.ok law_Q0000001 none none = true := by
  decide +kernel

def fault_Outdated_2_0008 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "Q0010001",
    srcArt := "11",
    srcLoc := some { artIdx := 22, artNo := "11" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2014 年裁撤／改制之「行政院勞工委員會」（現為：勞動部（2014年2月17日升格改制））。" }
theorem fault_Outdated_2_0008_ok :
    fault_Outdated_2_0008.ok law_Q0010001 none none = true := by
  decide +kernel

def fault_Outdated_2_0009 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "Q0010001",
    srcArt := "13",
    srcLoc := some { artIdx := 24, artNo := "13" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2014 年裁撤／改制之「行政院勞工委員會」（現為：勞動部（2014年2月17日升格改制））。" }
theorem fault_Outdated_2_0009_ok :
    fault_Outdated_2_0009.ok law_Q0010001 none none = true := by
  decide +kernel

def fault_Outdated_2_0010 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "Q0010001",
    srcArt := "3-1",
    srcLoc := some { artIdx := 3, artNo := "3-1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院大陸委員會」（現為：大陸委員會（2018年7月2日改制更名））。" }
theorem fault_Outdated_2_0010_ok :
    fault_Outdated_2_0010.ok law_Q0010001 none none = true := by
  decide +kernel

def fault_Outdated_2_0011 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "Q0010001",
    srcArt := "33",
    srcLoc := some { artIdx := 52, artNo := "33" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院大陸委員會」（現為：大陸委員會（2018年7月2日改制更名））。" }
theorem fault_Outdated_2_0011_ok :
    fault_Outdated_2_0011.ok law_Q0010001 none none = true := by
  decide +kernel

def fault_Outdated_2_0012 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "Q0010001",
    srcArt := "33-2",
    srcLoc := some { artIdx := 54, artNo := "33-2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院大陸委員會」（現為：大陸委員會（2018年7月2日改制更名））。" }
theorem fault_Outdated_2_0012_ok :
    fault_Outdated_2_0012.ok law_Q0010001 none none = true := by
  decide +kernel

def fault_Outdated_2_0013 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "Q0010001",
    srcArt := "34",
    srcLoc := some { artIdx := 56, artNo := "34" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[歷史／過渡／更名銜接條款] 條文仍出現已於 2018 年裁撤／改制之「行政院大陸委員會」（現為：大陸委員會（2018年7月2日改制更名））。" }
theorem fault_Outdated_2_0013_ok :
    fault_Outdated_2_0013.ok law_Q0010001 none none = true := by
  decide +kernel

def fault_Outdated_2_0014 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "Q0010001",
    srcArt := "38",
    srcLoc := some { artIdx := 61, artNo := "38" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院金融監督管理委員會」（現為：金融監督管理委員會（2012年7月1日改制））。" }
theorem fault_Outdated_2_0014_ok :
    fault_Outdated_2_0014.ok law_Q0010001 none none = true := by
  decide +kernel

def fault_Outdated_2_0015 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "Q0010001",
    srcArt := "4",
    srcLoc := some { artIdx := 4, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院大陸委員會」（現為：大陸委員會（2018年7月2日改制更名））。" }
theorem fault_Outdated_2_0015_ok :
    fault_Outdated_2_0015.ok law_Q0010001 none none = true := by
  decide +kernel

def fault_Outdated_2_0016 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "Q0010001",
    srcArt := "4-2",
    srcLoc := some { artIdx := 6, artNo := "4-2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院大陸委員會」（現為：大陸委員會（2018年7月2日改制更名））。" }
theorem fault_Outdated_2_0016_ok :
    fault_Outdated_2_0016.ok law_Q0010001 none none = true := by
  decide +kernel

def fault_Outdated_2_0017 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "Q0010001",
    srcArt := "5-1",
    srcLoc := some { artIdx := 10, artNo := "5-1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院大陸委員會」（現為：大陸委員會（2018年7月2日改制更名））。" }
theorem fault_Outdated_2_0017_ok :
    fault_Outdated_2_0017.ok law_Q0010001 none none = true := by
  decide +kernel

def fault_Outdated_2_0018 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "Q0010001",
    srcArt := "5-2",
    srcLoc := some { artIdx := 11, artNo := "5-2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院大陸委員會」（現為：大陸委員會（2018年7月2日改制更名））。" }
theorem fault_Outdated_2_0018_ok :
    fault_Outdated_2_0018.ok law_Q0010001 none none = true := by
  decide +kernel

def fault_Outdated_2_0019 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "Q0010001",
    srcArt := "68",
    srcLoc := some { artIdx := 94, artNo := "68" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院國軍退除役官兵輔導委員會」（現為：國軍退除役官兵輔導委員會（2013年11月1日更名改制））。" }
theorem fault_Outdated_2_0019_ok :
    fault_Outdated_2_0019.ok law_Q0010001 none none = true := by
  decide +kernel

def fault_Outdated_2_0020 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "Q0010003",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院大陸委員會」（現為：大陸委員會（2018年7月2日改制更名））。" }
theorem fault_Outdated_2_0020_ok :
    fault_Outdated_2_0020.ok law_Q0010003 none none = true := by
  decide +kernel

def fault_Outdated_2_0021 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "R0030060",
    srcArt := "5-1",
    srcLoc := some { artIdx := 5, artNo := "5-1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院國軍退除役官兵輔導委員會」（現為：國軍退除役官兵輔導委員會（2013年11月1日更名改制））。" }
theorem fault_Outdated_2_0021_ok :
    fault_Outdated_2_0021.ok law_R0030060 none none = true := by
  decide +kernel

def fault_Outdated_2_0022 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "R0030060",
    srcArt := "5-1",
    srcLoc := some { artIdx := 5, artNo := "5-1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院海岸巡防署」（現為：海洋委員會海巡署（2018年4月28日改隸海洋委員會））。" }
theorem fault_Outdated_2_0022_ok :
    fault_Outdated_2_0022.ok law_R0030060 none none = true := by
  decide +kernel

def fault_Outdated_2_0023 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "S0010008",
    srcArt := "39",
    srcLoc := some { artIdx := 39, artNo := "39" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院人事行政局」（現為：行政院人事行政總處（2012年2月6日改制））。" }
theorem fault_Outdated_2_0023_ok :
    fault_Outdated_2_0023.ok law_S0010008 none none = true := by
  decide +kernel

def fault_Outdated_2_0024 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "S0020007",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2019 年裁撤／改制之「北美事務協調委員會」（現為：臺灣美國事務委員會（2019年6月6日更名））。" }
theorem fault_Outdated_2_0024_ok :
    fault_Outdated_2_0024.ok law_S0020007 none none = true := by
  decide +kernel

def fault_Outdated_2_0025 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "S0020007",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2019 年裁撤／改制之「北美事務協調委員會」（現為：臺灣美國事務委員會（2019年6月6日更名））。" }
theorem fault_Outdated_2_0025_ok :
    fault_Outdated_2_0025.ok law_S0020007 none none = true := by
  decide +kernel

def fault_Outdated_2_0026 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "S0020007",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2019 年裁撤／改制之「北美事務協調委員會」（現為：臺灣美國事務委員會（2019年6月6日更名））。" }
theorem fault_Outdated_2_0026_ok :
    fault_Outdated_2_0026.ok law_S0020007 none none = true := by
  decide +kernel

def fault_Outdated_2_0027 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "S0020013",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍賦權或提及1925–1948年行憲前之「國民政府」。" }
theorem fault_Outdated_2_0027_ok :
    fault_Outdated_2_0027.ok law_S0020013 none none = true := by
  decide +kernel

def fault_Outdated_2_0028 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "S0020013",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍賦權或提及1925–1948年行憲前之「國民政府」。" }
theorem fault_Outdated_2_0028_ok :
    fault_Outdated_2_0028.ok law_S0020013 none none = true := by
  decide +kernel

def fault_Outdated_2_0029 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "S0020013",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2017 年裁撤／改制之「蒙藏委員會」（現為：文化部（蒙藏文化中心）及大陸委員會（2017年9月15日裁撤））。" }
theorem fault_Outdated_2_0029_ok :
    fault_Outdated_2_0029.ok law_S0020013 none none = true := by
  decide +kernel

def fault_Outdated_2_0030 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "S0040001",
    srcArt := "14",
    srcLoc := some { artIdx := 13, artNo := "14" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省政府」（現為：1998年精省虛級化，臺灣省政府（2018）及福建省政府（2019）均已去任務化）。" }
theorem fault_Outdated_2_0030_ok :
    fault_Outdated_2_0030.ok law_S0040001 none none = true := by
  decide +kernel

def fault_Outdated_2_0031 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "S0040001",
    srcArt := "14",
    srcLoc := some { artIdx := 13, artNo := "14" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省諮議會」（現為：2018年去任務化）。" }
theorem fault_Outdated_2_0031_ok :
    fault_Outdated_2_0031.ok law_S0040001 none none = true := by
  decide +kernel

def fault_Outdated_2_0032 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "S0110001",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省（市）政府」（現為：直轄市及縣（市）政府（1998年精省、2018–2019年兩省政府均已去任務化））。" }
theorem fault_Outdated_2_0032_ok :
    fault_Outdated_2_0032.ok law_S0110001 none none = true := by
  decide +kernel

def fault_Outdated_2_0033 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "S0110001",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省（市）政府」（現為：直轄市及縣（市）政府（1998年精省、2018–2019年兩省政府均已去任務化））。" }
theorem fault_Outdated_2_0033_ok :
    fault_Outdated_2_0033.ok law_S0110001 none none = true := by
  decide +kernel

def fault_Outdated_2_0034 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "T0010003",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省政府」（現為：1998年精省虛級化，臺灣省政府（2018）及福建省政府（2019）均已去任務化）。" }
theorem fault_Outdated_2_0034_ok :
    fault_Outdated_2_0034.ok law_T0010003 none none = true := by
  decide +kernel

def fault_Outdated_2_0035 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "T0010003",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省諮議會」（現為：2018年去任務化）。" }
theorem fault_Outdated_2_0035_ok :
    fault_Outdated_2_0035.ok law_T0010003 none none = true := by
  decide +kernel

def fault_Outdated_2_0036 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "T0030001",
    srcArt := "16",
    srcLoc := some { artIdx := 15, artNo := "16" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍使用1940年代舊幣制用語「國幣」（紙幣／硬幣舊稱）。" }
theorem fault_Outdated_2_0036_ok :
    fault_Outdated_2_0036.ok law_T0030001 none none = true := by
  decide +kernel

def fault_Outdated_2_0037 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "U0010001",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省（市）政府」（現為：直轄市及縣（市）政府（1998年精省、2018–2019年兩省政府均已去任務化））。" }
theorem fault_Outdated_2_0037_ok :
    fault_Outdated_2_0037.ok law_U0010001 none none = true := by
  decide +kernel

def fault_Outdated_2_0038 : Fault :=
  { kind := .heldUnconstitutional,
    srcLaw := "N0020002",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "【112年憲判字第7號（2023-05-19）｜定期失效（已於2025-05-19屆期失效）】第2條第1項及第2項以行政命令限制廠場企業工會須具獨立人事、預算及會計，違反法律保留原則，宣告至遲於2025年5月19日失其效力；現行細則仍未修正。（全國法規資料庫最後修法日：20141006，條文原文至今未修正）" }
theorem fault_Outdated_2_0038_ok :
    fault_Outdated_2_0038.ok law_N0020002 none none = true := by
  decide +kernel

def fault_Outdated_2_0039 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010002",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0039_ok :
    fault_Outdated_2_0039.ok law_A0010002 none none = true := by
  decide +kernel

def fault_Outdated_2_0040 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010002",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0040_ok :
    fault_Outdated_2_0040.ok law_A0010002 none none = true := by
  decide +kernel

def fault_Outdated_2_0041 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010003",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0041_ok :
    fault_Outdated_2_0041.ok law_A0010003 none none = true := by
  decide +kernel

def fault_Outdated_2_0042 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010003",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0042_ok :
    fault_Outdated_2_0042.ok law_A0010003 none none = true := by
  decide +kernel

def fault_Outdated_2_0043 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010004",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0043_ok :
    fault_Outdated_2_0043.ok law_A0010004 none none = true := by
  decide +kernel

def fault_Outdated_2_0044 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010004",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0044_ok :
    fault_Outdated_2_0044.ok law_A0010004 none none = true := by
  decide +kernel

def fault_Outdated_2_0045 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010005",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0045_ok :
    fault_Outdated_2_0045.ok law_A0010005 none none = true := by
  decide +kernel

def fault_Outdated_2_0046 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010005",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0046_ok :
    fault_Outdated_2_0046.ok law_A0010005 none none = true := by
  decide +kernel

def fault_Outdated_2_0047 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010005",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_2_0047_ok :
    fault_Outdated_2_0047.ok law_A0010005 none none = true := by
  decide +kernel

def fault_Outdated_2_0048 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010006",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0048_ok :
    fault_Outdated_2_0048.ok law_A0010006 none none = true := by
  decide +kernel

def fault_Outdated_2_0049 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010006",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0049_ok :
    fault_Outdated_2_0049.ok law_A0010006 none none = true := by
  decide +kernel

def fault_Outdated_2_0050 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010007",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0050_ok :
    fault_Outdated_2_0050.ok law_A0010007 none none = true := by
  decide +kernel

def fault_Outdated_2_0051 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010007",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0051_ok :
    fault_Outdated_2_0051.ok law_A0010007 none none = true := by
  decide +kernel

def fault_Outdated_2_0052 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010007",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0052_ok :
    fault_Outdated_2_0052.ok law_A0010007 none none = true := by
  decide +kernel

def fault_Outdated_2_0053 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010008",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0053_ok :
    fault_Outdated_2_0053.ok law_A0010008 none none = true := by
  decide +kernel

def fault_Outdated_2_0054 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010008",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0054_ok :
    fault_Outdated_2_0054.ok law_A0010008 none none = true := by
  decide +kernel

def fault_Outdated_2_0055 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010008",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0055_ok :
    fault_Outdated_2_0055.ok law_A0010008 none none = true := by
  decide +kernel

def fault_Outdated_2_0056 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010009",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0056_ok :
    fault_Outdated_2_0056.ok law_A0010009 none none = true := by
  decide +kernel

def fault_Outdated_2_0057 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010009",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0057_ok :
    fault_Outdated_2_0057.ok law_A0010009 none none = true := by
  decide +kernel

def fault_Outdated_2_0058 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010009",
    srcArt := "13",
    srcLoc := some { artIdx := 12, artNo := "13" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0058_ok :
    fault_Outdated_2_0058.ok law_A0010009 none none = true := by
  decide +kernel

def fault_Outdated_2_0059 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010009",
    srcArt := "15",
    srcLoc := some { artIdx := 14, artNo := "15" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0059_ok :
    fault_Outdated_2_0059.ok law_A0010009 none none = true := by
  decide +kernel

def fault_Outdated_2_0060 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010009",
    srcArt := "16",
    srcLoc := some { artIdx := 15, artNo := "16" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0060_ok :
    fault_Outdated_2_0060.ok law_A0010009 none none = true := by
  decide +kernel

def fault_Outdated_2_0061 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010009",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0061_ok :
    fault_Outdated_2_0061.ok law_A0010009 none none = true := by
  decide +kernel

def fault_Outdated_2_0062 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010010",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0062_ok :
    fault_Outdated_2_0062.ok law_A0010010 none none = true := by
  decide +kernel

def fault_Outdated_2_0063 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010010",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_2_0063_ok :
    fault_Outdated_2_0063.ok law_A0010010 none none = true := by
  decide +kernel

def fault_Outdated_2_0064 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010010",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0064_ok :
    fault_Outdated_2_0064.ok law_A0010010 none none = true := by
  decide +kernel

def fault_Outdated_2_0065 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010010",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_2_0065_ok :
    fault_Outdated_2_0065.ok law_A0010010 none none = true := by
  decide +kernel

def fault_Outdated_2_0066 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010010",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0066_ok :
    fault_Outdated_2_0066.ok law_A0010010 none none = true := by
  decide +kernel

def fault_Outdated_2_0067 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010010",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0067_ok :
    fault_Outdated_2_0067.ok law_A0010010 none none = true := by
  decide +kernel

def fault_Outdated_2_0068 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010011",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0068_ok :
    fault_Outdated_2_0068.ok law_A0010011 none none = true := by
  decide +kernel

def fault_Outdated_2_0069 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010011",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0069_ok :
    fault_Outdated_2_0069.ok law_A0010011 none none = true := by
  decide +kernel

def fault_Outdated_2_0070 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010011",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0070_ok :
    fault_Outdated_2_0070.ok law_A0010011 none none = true := by
  decide +kernel

def fault_Outdated_2_0071 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "A0010046",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 條文涉及「戒嚴」制度或戒嚴令（臺灣本島1987年解嚴、金馬1992年解嚴）。" }
theorem fault_Outdated_2_0071_ok :
    fault_Outdated_2_0071.ok law_A0010046 none none = true := by
  decide +kernel

def fault_Outdated_2_0072 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010088",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2019 年裁撤／改制之「福建省政府」（現為：去任務化，業務與預算歸零，實質併入行政院金馬聯合服務中心（2019年1月1日））。" }
theorem fault_Outdated_2_0072_ok :
    fault_Outdated_2_0072.ok law_A0010088 none none = true := by
  decide +kernel

def fault_Outdated_2_0073 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020004",
    srcArt := "18",
    srcLoc := some { artIdx := 17, artNo := "18" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0073_ok :
    fault_Outdated_2_0073.ok law_A0020004 none none = true := by
  decide +kernel

def fault_Outdated_2_0074 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020005",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0074_ok :
    fault_Outdated_2_0074.ok law_A0020005 none none = true := by
  decide +kernel

def fault_Outdated_2_0075 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020005",
    srcArt := "19",
    srcLoc := some { artIdx := 18, artNo := "19" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0075_ok :
    fault_Outdated_2_0075.ok law_A0020005 none none = true := by
  decide +kernel

def fault_Outdated_2_0076 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020005",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0076_ok :
    fault_Outdated_2_0076.ok law_A0020005 none none = true := by
  decide +kernel

def fault_Outdated_2_0077 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020005",
    srcArt := "20",
    srcLoc := some { artIdx := 19, artNo := "20" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0077_ok :
    fault_Outdated_2_0077.ok law_A0020005 none none = true := by
  decide +kernel

def fault_Outdated_2_0078 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020006",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_2_0078_ok :
    fault_Outdated_2_0078.ok law_A0020006 none none = true := by
  decide +kernel

def fault_Outdated_2_0079 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020006",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_2_0079_ok :
    fault_Outdated_2_0079.ok law_A0020006 none none = true := by
  decide +kernel

def fault_Outdated_2_0080 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020006",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0080_ok :
    fault_Outdated_2_0080.ok law_A0020006 none none = true := by
  decide +kernel

def fault_Outdated_2_0081 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020009",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0081_ok :
    fault_Outdated_2_0081.ok law_A0020009 none none = true := by
  decide +kernel

def fault_Outdated_2_0082 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020009",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0082_ok :
    fault_Outdated_2_0082.ok law_A0020009 none none = true := by
  decide +kernel

def fault_Outdated_2_0083 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020010",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0083_ok :
    fault_Outdated_2_0083.ok law_A0020010 none none = true := by
  decide +kernel

def fault_Outdated_2_0084 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020010",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0084_ok :
    fault_Outdated_2_0084.ok law_A0020010 none none = true := by
  decide +kernel

def fault_Outdated_2_0085 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020011",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0085_ok :
    fault_Outdated_2_0085.ok law_A0020011 none none = true := by
  decide +kernel

def fault_Outdated_2_0086 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020011",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0086_ok :
    fault_Outdated_2_0086.ok law_A0020011 none none = true := by
  decide +kernel

def fault_Outdated_2_0087 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020011",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0087_ok :
    fault_Outdated_2_0087.ok law_A0020011 none none = true := by
  decide +kernel

def fault_Outdated_2_0088 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020012",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_2_0088_ok :
    fault_Outdated_2_0088.ok law_A0020012 none none = true := by
  decide +kernel

def fault_Outdated_2_0089 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020013",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0089_ok :
    fault_Outdated_2_0089.ok law_A0020013 none none = true := by
  decide +kernel

def fault_Outdated_2_0090 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020013",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_2_0090_ok :
    fault_Outdated_2_0090.ok law_A0020013 none none = true := by
  decide +kernel

def fault_Outdated_2_0091 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020013",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_2_0091_ok :
    fault_Outdated_2_0091.ok law_A0020013 none none = true := by
  decide +kernel

def fault_Outdated_2_0092 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020013",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0092_ok :
    fault_Outdated_2_0092.ok law_A0020013 none none = true := by
  decide +kernel

def fault_Outdated_2_0093 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020013",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0093_ok :
    fault_Outdated_2_0093.ok law_A0020013 none none = true := by
  decide +kernel

def fault_Outdated_2_0094 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020013",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0094_ok :
    fault_Outdated_2_0094.ok law_A0020013 none none = true := by
  decide +kernel

def fault_Outdated_2_0095 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020014",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0095_ok :
    fault_Outdated_2_0095.ok law_A0020014 none none = true := by
  decide +kernel

def fault_Outdated_2_0096 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020014",
    srcArt := "16",
    srcLoc := some { artIdx := 15, artNo := "16" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0096_ok :
    fault_Outdated_2_0096.ok law_A0020014 none none = true := by
  decide +kernel

def fault_Outdated_2_0097 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020014",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0097_ok :
    fault_Outdated_2_0097.ok law_A0020014 none none = true := by
  decide +kernel

def fault_Outdated_2_0098 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020014",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[歷史／過渡／更名銜接條款] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_2_0098_ok :
    fault_Outdated_2_0098.ok law_A0020014 none none = true := by
  decide +kernel

def fault_Outdated_2_0099 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020015",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0099_ok :
    fault_Outdated_2_0099.ok law_A0020015 none none = true := by
  decide +kernel

def fault_Outdated_2_0100 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020015",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0100_ok :
    fault_Outdated_2_0100.ok law_A0020015 none none = true := by
  decide +kernel

def fault_Outdated_2_0101 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020015",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0101_ok :
    fault_Outdated_2_0101.ok law_A0020015 none none = true := by
  decide +kernel

def fault_Outdated_2_0102 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020015",
    srcArt := "13",
    srcLoc := some { artIdx := 12, artNo := "13" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0102_ok :
    fault_Outdated_2_0102.ok law_A0020015 none none = true := by
  decide +kernel

def fault_Outdated_2_0103 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020015",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0103_ok :
    fault_Outdated_2_0103.ok law_A0020015 none none = true := by
  decide +kernel

def fault_Outdated_2_0104 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020015",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0104_ok :
    fault_Outdated_2_0104.ok law_A0020015 none none = true := by
  decide +kernel

def fault_Outdated_2_0105 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020015",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0105_ok :
    fault_Outdated_2_0105.ok law_A0020015 none none = true := by
  decide +kernel

def fault_Outdated_2_0106 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020015",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0106_ok :
    fault_Outdated_2_0106.ok law_A0020015 none none = true := by
  decide +kernel

def fault_Outdated_2_0107 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020015",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0107_ok :
    fault_Outdated_2_0107.ok law_A0020015 none none = true := by
  decide +kernel

def fault_Outdated_2_0108 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020015",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0108_ok :
    fault_Outdated_2_0108.ok law_A0020015 none none = true := by
  decide +kernel

def fault_Outdated_2_0109 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020015",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_2_0109_ok :
    fault_Outdated_2_0109.ok law_A0020015 none none = true := by
  decide +kernel

def fault_Outdated_2_0110 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020015",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_2_0110_ok :
    fault_Outdated_2_0110.ok law_A0020015 none none = true := by
  decide +kernel

def fault_Outdated_2_0111 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020016",
    srcArt := "10",
    srcLoc := some { artIdx := 10, artNo := "10" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0111_ok :
    fault_Outdated_2_0111.ok law_A0020016 none none = true := by
  decide +kernel

def fault_Outdated_2_0112 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020016",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_2_0112_ok :
    fault_Outdated_2_0112.ok law_A0020016 none none = true := by
  decide +kernel

def fault_Outdated_2_0113 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020016",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_2_0113_ok :
    fault_Outdated_2_0113.ok law_A0020016 none none = true := by
  decide +kernel

def fault_Outdated_2_0114 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020016",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_2_0114_ok :
    fault_Outdated_2_0114.ok law_A0020016 none none = true := by
  decide +kernel

def fault_Outdated_2_0115 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020016",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0115_ok :
    fault_Outdated_2_0115.ok law_A0020016 none none = true := by
  decide +kernel

def fault_Outdated_2_0116 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020016",
    srcArt := "8-1",
    srcLoc := some { artIdx := 8, artNo := "8-1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0116_ok :
    fault_Outdated_2_0116.ok law_A0020016 none none = true := by
  decide +kernel

def fault_Outdated_2_0117 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020017",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_2_0117_ok :
    fault_Outdated_2_0117.ok law_A0020017 none none = true := by
  decide +kernel

def fault_Outdated_2_0118 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020017",
    srcArt := "16",
    srcLoc := some { artIdx := 15, artNo := "16" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0118_ok :
    fault_Outdated_2_0118.ok law_A0020017 none none = true := by
  decide +kernel

def fault_Outdated_2_0119 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020017",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_2_0119_ok :
    fault_Outdated_2_0119.ok law_A0020017 none none = true := by
  decide +kernel

def fault_Outdated_2_0120 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020017",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[歷史／過渡／更名銜接條款] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_2_0120_ok :
    fault_Outdated_2_0120.ok law_A0020017 none none = true := by
  decide +kernel

def fault_Outdated_2_0121 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020018",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0121_ok :
    fault_Outdated_2_0121.ok law_A0020018 none none = true := by
  decide +kernel

def fault_Outdated_2_0122 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020018",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0122_ok :
    fault_Outdated_2_0122.ok law_A0020018 none none = true := by
  decide +kernel

def fault_Outdated_2_0123 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020018",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0123_ok :
    fault_Outdated_2_0123.ok law_A0020018 none none = true := by
  decide +kernel

def fault_Outdated_2_0124 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020018",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0124_ok :
    fault_Outdated_2_0124.ok law_A0020018 none none = true := by
  decide +kernel

def fault_Outdated_2_0125 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020018",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0125_ok :
    fault_Outdated_2_0125.ok law_A0020018 none none = true := by
  decide +kernel

def fault_Outdated_2_0126 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020018",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0126_ok :
    fault_Outdated_2_0126.ok law_A0020018 none none = true := by
  decide +kernel

def fault_Outdated_2_0127 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020018",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_2_0127_ok :
    fault_Outdated_2_0127.ok law_A0020018 none none = true := by
  decide +kernel

def fault_Outdated_2_0128 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020018",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0128_ok :
    fault_Outdated_2_0128.ok law_A0020018 none none = true := by
  decide +kernel

def fault_Outdated_2_0129 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020018",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0129_ok :
    fault_Outdated_2_0129.ok law_A0020018 none none = true := by
  decide +kernel

def fault_Outdated_2_0130 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020019",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0130_ok :
    fault_Outdated_2_0130.ok law_A0020019 none none = true := by
  decide +kernel

def fault_Outdated_2_0131 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020019",
    srcArt := "16",
    srcLoc := some { artIdx := 15, artNo := "16" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0131_ok :
    fault_Outdated_2_0131.ok law_A0020019 none none = true := by
  decide +kernel

def fault_Outdated_2_0132 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020019",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0132_ok :
    fault_Outdated_2_0132.ok law_A0020019 none none = true := by
  decide +kernel

def fault_Outdated_2_0133 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020019",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[歷史／過渡／更名銜接條款] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_2_0133_ok :
    fault_Outdated_2_0133.ok law_A0020019 none none = true := by
  decide +kernel

def fault_Outdated_2_0134 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020020",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0134_ok :
    fault_Outdated_2_0134.ok law_A0020020 none none = true := by
  decide +kernel

def fault_Outdated_2_0135 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020020",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0135_ok :
    fault_Outdated_2_0135.ok law_A0020020 none none = true := by
  decide +kernel

def fault_Outdated_2_0136 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020020",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0136_ok :
    fault_Outdated_2_0136.ok law_A0020020 none none = true := by
  decide +kernel

def fault_Outdated_2_0137 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020020",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0137_ok :
    fault_Outdated_2_0137.ok law_A0020020 none none = true := by
  decide +kernel

def fault_Outdated_2_0138 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020020",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0138_ok :
    fault_Outdated_2_0138.ok law_A0020020 none none = true := by
  decide +kernel

def fault_Outdated_2_0139 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020020",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0139_ok :
    fault_Outdated_2_0139.ok law_A0020020 none none = true := by
  decide +kernel

def fault_Outdated_2_0140 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020020",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0140_ok :
    fault_Outdated_2_0140.ok law_A0020020 none none = true := by
  decide +kernel

def fault_Outdated_2_0141 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020020",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0141_ok :
    fault_Outdated_2_0141.ok law_A0020020 none none = true := by
  decide +kernel

def fault_Outdated_2_0142 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020020",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0142_ok :
    fault_Outdated_2_0142.ok law_A0020020 none none = true := by
  decide +kernel

def fault_Outdated_2_0143 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020021",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0143_ok :
    fault_Outdated_2_0143.ok law_A0020021 none none = true := by
  decide +kernel

def fault_Outdated_2_0144 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020021",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0144_ok :
    fault_Outdated_2_0144.ok law_A0020021 none none = true := by
  decide +kernel

def fault_Outdated_2_0145 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020022",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0145_ok :
    fault_Outdated_2_0145.ok law_A0020022 none none = true := by
  decide +kernel

def fault_Outdated_2_0146 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020022",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0146_ok :
    fault_Outdated_2_0146.ok law_A0020022 none none = true := by
  decide +kernel

def fault_Outdated_2_0147 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020022",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0147_ok :
    fault_Outdated_2_0147.ok law_A0020022 none none = true := by
  decide +kernel

def fault_Outdated_2_0148 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020022",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0148_ok :
    fault_Outdated_2_0148.ok law_A0020022 none none = true := by
  decide +kernel

def fault_Outdated_2_0149 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020023",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0149_ok :
    fault_Outdated_2_0149.ok law_A0020023 none none = true := by
  decide +kernel

def fault_Outdated_2_0150 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020023",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0150_ok :
    fault_Outdated_2_0150.ok law_A0020023 none none = true := by
  decide +kernel

def fault_Outdated_2_0151 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020023",
    srcArt := "13",
    srcLoc := some { artIdx := 12, artNo := "13" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0151_ok :
    fault_Outdated_2_0151.ok law_A0020023 none none = true := by
  decide +kernel

def fault_Outdated_2_0152 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020023",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0152_ok :
    fault_Outdated_2_0152.ok law_A0020023 none none = true := by
  decide +kernel

def fault_Outdated_2_0153 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020023",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0153_ok :
    fault_Outdated_2_0153.ok law_A0020023 none none = true := by
  decide +kernel

def fault_Outdated_2_0154 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020024",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0154_ok :
    fault_Outdated_2_0154.ok law_A0020024 none none = true := by
  decide +kernel

def fault_Outdated_2_0155 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020024",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0155_ok :
    fault_Outdated_2_0155.ok law_A0020024 none none = true := by
  decide +kernel

def fault_Outdated_2_0156 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020024",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院新聞局」（現為：2012年5月20日裁撤（業務移交文化部、外交部、NCC及行政院新聞傳播處））。" }
theorem fault_Outdated_2_0156_ok :
    fault_Outdated_2_0156.ok law_A0020024 none none = true := by
  decide +kernel

def fault_Outdated_2_0157 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020025",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0157_ok :
    fault_Outdated_2_0157.ok law_A0020025 none none = true := by
  decide +kernel

def fault_Outdated_2_0158 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020025",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0158_ok :
    fault_Outdated_2_0158.ok law_A0020025 none none = true := by
  decide +kernel

def fault_Outdated_2_0159 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020026",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0159_ok :
    fault_Outdated_2_0159.ok law_A0020026 none none = true := by
  decide +kernel

def fault_Outdated_2_0160 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020026",
    srcArt := "13",
    srcLoc := some { artIdx := 12, artNo := "13" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0160_ok :
    fault_Outdated_2_0160.ok law_A0020026 none none = true := by
  decide +kernel

def fault_Outdated_2_0161 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020027",
    srcArt := "17",
    srcLoc := some { artIdx := 16, artNo := "17" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0161_ok :
    fault_Outdated_2_0161.ok law_A0020027 none none = true := by
  decide +kernel

def fault_Outdated_2_0162 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020027",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0162_ok :
    fault_Outdated_2_0162.ok law_A0020027 none none = true := by
  decide +kernel

def fault_Outdated_2_0163 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020027",
    srcArt := "22",
    srcLoc := some { artIdx := 21, artNo := "22" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_2_0163_ok :
    fault_Outdated_2_0163.ok law_A0020027 none none = true := by
  decide +kernel

def fault_Outdated_2_0164 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020027",
    srcArt := "23",
    srcLoc := some { artIdx := 22, artNo := "23" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0164_ok :
    fault_Outdated_2_0164.ok law_A0020027 none none = true := by
  decide +kernel

def fault_Outdated_2_0165 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020027",
    srcArt := "24",
    srcLoc := some { artIdx := 23, artNo := "24" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0165_ok :
    fault_Outdated_2_0165.ok law_A0020027 none none = true := by
  decide +kernel

def fault_Outdated_2_0166 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020027",
    srcArt := "25",
    srcLoc := some { artIdx := 24, artNo := "25" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_2_0166_ok :
    fault_Outdated_2_0166.ok law_A0020027 none none = true := by
  decide +kernel

def fault_Outdated_2_0167 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020027",
    srcArt := "26",
    srcLoc := some { artIdx := 25, artNo := "26" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0167_ok :
    fault_Outdated_2_0167.ok law_A0020027 none none = true := by
  decide +kernel

def fault_Outdated_2_0168 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020027",
    srcArt := "28",
    srcLoc := some { artIdx := 27, artNo := "28" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0168_ok :
    fault_Outdated_2_0168.ok law_A0020027 none none = true := by
  decide +kernel

def fault_Outdated_2_0169 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020027",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0169_ok :
    fault_Outdated_2_0169.ok law_A0020027 none none = true := by
  decide +kernel

def fault_Outdated_2_0170 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020027",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0170_ok :
    fault_Outdated_2_0170.ok law_A0020027 none none = true := by
  decide +kernel

def fault_Outdated_2_0171 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020027",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0171_ok :
    fault_Outdated_2_0171.ok law_A0020027 none none = true := by
  decide +kernel

def fault_Outdated_2_0172 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020034",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院大陸委員會」（現為：大陸委員會（2018年7月2日改制更名））。" }
theorem fault_Outdated_2_0172_ok :
    fault_Outdated_2_0172.ok law_A0020034 none none = true := by
  decide +kernel

def fault_Outdated_2_0173 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020056",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0173_ok :
    fault_Outdated_2_0173.ok law_A0020056 none none = true := by
  decide +kernel

def fault_Outdated_2_0174 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020124",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2020 年裁撤／改制之「公務員懲戒委員會」（現為：懲戒法院（2020年7月17日改制））。" }
theorem fault_Outdated_2_0174_ok :
    fault_Outdated_2_0174.ok law_A0020124 none none = true := by
  decide +kernel

def fault_Outdated_2_0175 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020125",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2020 年裁撤／改制之「公務員懲戒委員會」（現為：懲戒法院（2020年7月17日改制））。" }
theorem fault_Outdated_2_0175_ok :
    fault_Outdated_2_0175.ok law_A0020125 none none = true := by
  decide +kernel

def fault_Outdated_2_0176 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020141",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院大陸委員會」（現為：大陸委員會（2018年7月2日改制更名））。" }
theorem fault_Outdated_2_0176_ok :
    fault_Outdated_2_0176.ok law_A0020141 none none = true := by
  decide +kernel

def fault_Outdated_2_0177 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020154",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院大陸委員會」（現為：大陸委員會（2018年7月2日改制更名））。" }
theorem fault_Outdated_2_0177_ok :
    fault_Outdated_2_0177.ok law_A0020154 none none = true := by
  decide +kernel

def fault_Outdated_2_0178 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020154",
    srcArt := "14",
    srcLoc := some { artIdx := 13, artNo := "14" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_2_0178_ok :
    fault_Outdated_2_0178.ok law_A0020154 none none = true := by
  decide +kernel

def fault_Outdated_2_0179 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "A0030005",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 條文仍規定「三民主義」作為立國／勳章／社團規範準則。" }
theorem fault_Outdated_2_0179_ok :
    fault_Outdated_2_0179.ok law_A0030005 none none = true := by
  decide +kernel

def fault_Outdated_2_0180 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0030007",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2017 年裁撤／改制之「蒙藏委員會」（現為：文化部（蒙藏文化中心）及大陸委員會（2017年9月15日裁撤））。" }
theorem fault_Outdated_2_0180_ok :
    fault_Outdated_2_0180.ok law_A0030007 none none = true := by
  decide +kernel

def fault_Outdated_2_0181 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0030038",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2022 年裁撤／改制之「科技部」（現為：國家科學及技術委員會（2022年7月27日改制））。" }
theorem fault_Outdated_2_0181_ok :
    fault_Outdated_2_0181.ok law_A0030038 none none = true := by
  decide +kernel

def fault_Outdated_2_0182 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0030048",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2014 年裁撤／改制之「行政院經濟建設委員會」（現為：國家發展委員會（2014年1月22日與研考會合併改制））。" }
theorem fault_Outdated_2_0182_ok :
    fault_Outdated_2_0182.ok law_A0030048 none none = true := by
  decide +kernel

def fault_Outdated_2_0183 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0030058",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0183_ok :
    fault_Outdated_2_0183.ok law_A0030058 none none = true := by
  decide +kernel

def fault_Outdated_2_0184 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0030068",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0184_ok :
    fault_Outdated_2_0184.ok law_A0030068 none none = true := by
  decide +kernel

def fault_Outdated_2_0185 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0030068",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_2_0185_ok :
    fault_Outdated_2_0185.ok law_A0030068 none none = true := by
  decide +kernel

def fault_Outdated_2_0186 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0030084",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_2_0186_ok :
    fault_Outdated_2_0186.ok law_A0030084 none none = true := by
  decide +kernel

def fault_Outdated_2_0187 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0030129",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院海岸巡防署」（現為：海洋委員會海巡署（2018年4月28日改隸海洋委員會））。" }
theorem fault_Outdated_2_0187_ok :
    fault_Outdated_2_0187.ok law_A0030129 none none = true := by
  decide +kernel

def fault_Outdated_2_0188 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "A0030131",
    srcArt := "16",
    srcLoc := some { artIdx := 15, artNo := "16" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 條文涉及「戒嚴」制度或戒嚴令（臺灣本島1987年解嚴、金馬1992年解嚴）。" }
theorem fault_Outdated_2_0188_ok :
    fault_Outdated_2_0188.ok law_A0030131 none none = true := by
  decide +kernel

def fault_Outdated_2_0189 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0030162",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院海岸巡防署」（現為：海洋委員會海巡署（2018年4月28日改隸海洋委員會））。" }
theorem fault_Outdated_2_0189_ok :
    fault_Outdated_2_0189.ok law_A0030162 none none = true := by
  decide +kernel

def fault_Outdated_2_0190 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0030211",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院海岸巡防署」（現為：海洋委員會海巡署（2018年4月28日改隸海洋委員會））。" }
theorem fault_Outdated_2_0190_ok :
    fault_Outdated_2_0190.ok law_A0030211 none none = true := by
  decide +kernel

def fault_Outdated_2_0191 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0030211",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「國防部憲兵司令部」（現為：國防部憲兵指揮部（2013年1月1日改制））。" }
theorem fault_Outdated_2_0191_ok :
    fault_Outdated_2_0191.ok law_A0030211 none none = true := by
  decide +kernel

def fault_Outdated_2_0192 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0030269",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院原子能委員會」（現為：核能安全委員會（2023年9月27日改制））。" }
theorem fault_Outdated_2_0192_ok :
    fault_Outdated_2_0192.ok law_A0030269 none none = true := by
  decide +kernel

def fault_Outdated_2_0193 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0030269",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院大陸委員會」（現為：大陸委員會（2018年7月2日改制更名））。" }
theorem fault_Outdated_2_0193_ok :
    fault_Outdated_2_0193.ok law_A0030269 none none = true := by
  decide +kernel

def fault_Outdated_2_0194 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0030269",
    srcArt := "13",
    srcLoc := some { artIdx := 12, artNo := "13" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2017 年裁撤／改制之「蒙藏委員會」（現為：文化部（蒙藏文化中心）及大陸委員會（2017年9月15日裁撤））。" }
theorem fault_Outdated_2_0194_ok :
    fault_Outdated_2_0194.ok law_A0030269 none none = true := by
  decide +kernel

def fault_Outdated_2_0195 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "A0030310",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍使用1940年代舊幣制用語「國幣」（紙幣／硬幣舊稱）。" }
theorem fault_Outdated_2_0195_ok :
    fault_Outdated_2_0195.ok law_A0030310 none none = true := by
  decide +kernel

def fault_Outdated_2_0196 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0040004",
    srcArt := "25",
    srcLoc := some { artIdx := 26, artNo := "25" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「臺灣省政府」（現為：去任務化，業務與預算歸零移交中央各部會（2018年7月1日））。" }
theorem fault_Outdated_2_0196_ok :
    fault_Outdated_2_0196.ok law_A0040004 none none = true := by
  decide +kernel

def fault_Outdated_2_0197 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "C0010032",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2022 年裁撤／改制之「促進轉型正義委員會」（現為：2022年5月30日任務完成依法解散（業務移交行政院及各部會））。" }
theorem fault_Outdated_2_0197_ok :
    fault_Outdated_2_0197.ok law_C0010032 none none = true := by
  decide +kernel

def fault_Outdated_2_0198 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0000122",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院客家委員會」（現為：客家委員會（2012年1月1日改制去行政院銜））。" }
theorem fault_Outdated_2_0198_ok :
    fault_Outdated_2_0198.ok law_D0000122 none none = true := by
  decide +kernel

def fault_Outdated_2_0199 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0000131",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院客家委員會」（現為：客家委員會（2012年1月1日改制去行政院銜））。" }
theorem fault_Outdated_2_0199_ok :
    fault_Outdated_2_0199.ok law_D0000131 none none = true := by
  decide +kernel

def fault_Outdated_2_0200 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0020081",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「臺灣省政府」（現為：去任務化，業務與預算歸零移交中央各部會（2018年7月1日））。" }
theorem fault_Outdated_2_0200_ok :
    fault_Outdated_2_0200.ok law_D0020081 none none = true := by
  decide +kernel

def fault_Outdated_2_0201 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0040038",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「內政部役政署」（現為：內政部役政司／替代役訓練及管理中心（2023年9月20日改制））。" }
theorem fault_Outdated_2_0201_ok :
    fault_Outdated_2_0201.ok law_D0040038 none none = true := by
  decide +kernel

def fault_Outdated_2_0202 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0040041",
    srcArt := "16",
    srcLoc := some { artIdx := 15, artNo := "16" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「內政部役政署」（現為：內政部役政司／替代役訓練及管理中心（2023年9月20日改制））。" }
theorem fault_Outdated_2_0202_ok :
    fault_Outdated_2_0202.ok law_D0040041 none none = true := by
  decide +kernel

def fault_Outdated_2_0203 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0040043",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省政府」（現為：1998年精省虛級化，臺灣省政府（2018）及福建省政府（2019）均已去任務化）。" }
theorem fault_Outdated_2_0203_ok :
    fault_Outdated_2_0203.ok law_D0040043 none none = true := by
  decide +kernel

def fault_Outdated_2_0204 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0050047",
    srcArt := "12-1",
    srcLoc := some { artIdx := 12, artNo := "12-1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省政府」（現為：1998年精省虛級化，臺灣省政府（2018）及福建省政府（2019）均已去任務化）。" }
theorem fault_Outdated_2_0204_ok :
    fault_Outdated_2_0204.ok law_D0050047 none none = true := by
  decide +kernel

def fault_Outdated_2_0205 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0050047",
    srcArt := "12-1",
    srcLoc := some { artIdx := 12, artNo := "12-1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「臺灣省諮議會」（現為：去任務化，人員與業務移交立法院等（2018年7月1日））。" }
theorem fault_Outdated_2_0205_ok :
    fault_Outdated_2_0205.ok law_D0050047 none none = true := by
  decide +kernel

def fault_Outdated_2_0206 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "D0060013",
    srcArt := "57",
    srcLoc := some { artIdx := 86, artNo := "57" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 32 年之法定截止期限：民國 83 年（西元 1994 年）前之作為義務。" }
theorem fault_Outdated_2_0206_ok :
    fault_Outdated_2_0206.ok law_D0060013 none none = true := by
  decide +kernel

def fault_Outdated_2_0207 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0060013",
    srcArt := "9",
    srcLoc := some { artIdx := 11, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_2_0207_ok :
    fault_Outdated_2_0207.ok law_D0060013 none none = true := by
  decide +kernel

def fault_Outdated_2_0208 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0060013",
    srcArt := "9-1",
    srcLoc := some { artIdx := 12, artNo := "9-1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2022 年裁撤／改制之「科技部」（現為：國家科學及技術委員會（2022年7月27日改制））。" }
theorem fault_Outdated_2_0208_ok :
    fault_Outdated_2_0208.ok law_D0060013 none none = true := by
  decide +kernel

def fault_Outdated_2_0209 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0060013",
    srcArt := "9-1",
    srcLoc := some { artIdx := 12, artNo := "9-1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_2_0209_ok :
    fault_Outdated_2_0209.ok law_D0060013 none none = true := by
  decide +kernel

def fault_Outdated_2_0210 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0060021",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_2_0210_ok :
    fault_Outdated_2_0210.ok law_D0060021 none none = true := by
  decide +kernel

def fault_Outdated_2_0211 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0060048",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_2_0211_ok :
    fault_Outdated_2_0211.ok law_D0060048 none none = true := by
  decide +kernel

def fault_Outdated_2_0212 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0060049",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_2_0212_ok :
    fault_Outdated_2_0212.ok law_D0060049 none none = true := by
  decide +kernel

def fault_Outdated_2_0213 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0070022",
    srcArt := "13",
    srcLoc := some { artIdx := 12, artNo := "13" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_2_0213_ok :
    fault_Outdated_2_0213.ok law_D0070022 none none = true := by
  decide +kernel

def fault_Outdated_2_0214 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0070077",
    srcArt := "18",
    srcLoc := some { artIdx := 17, artNo := "18" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_2_0214_ok :
    fault_Outdated_2_0214.ok law_D0070077 none none = true := by
  decide +kernel

def fault_Outdated_2_0215 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0070128",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「內政部營建署」（現為：內政部國土管理署／國家公園署（2023年9月20日分拆改制））。" }
theorem fault_Outdated_2_0215_ok :
    fault_Outdated_2_0215.ok law_D0070128 none none = true := by
  decide +kernel

def fault_Outdated_2_0216 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0070176",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「經濟部中央地質調查所」（現為：經濟部礦業管理及地質調查中心（2023年9月26日整併改制））。" }
theorem fault_Outdated_2_0216_ok :
    fault_Outdated_2_0216.ok law_D0070176 none none = true := by
  decide +kernel

def fault_Outdated_2_0217 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0070207",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「內政部營建署」（現為：內政部國土管理署／國家公園署（2023年9月20日分拆改制））。" }
theorem fault_Outdated_2_0217_ok :
    fault_Outdated_2_0217.ok law_D0070207 none none = true := by
  decide +kernel

def fault_Outdated_2_0218 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0070207",
    srcArt := "17",
    srcLoc := some { artIdx := 16, artNo := "17" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「內政部營建署」（現為：內政部國土管理署／國家公園署（2023年9月20日分拆改制））。" }
theorem fault_Outdated_2_0218_ok :
    fault_Outdated_2_0218.ok law_D0070207 none none = true := by
  decide +kernel

def fault_Outdated_2_0219 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0070207",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「內政部營建署」（現為：內政部國土管理署／國家公園署（2023年9月20日分拆改制））。" }
theorem fault_Outdated_2_0219_ok :
    fault_Outdated_2_0219.ok law_D0070207 none none = true := by
  decide +kernel

def fault_Outdated_2_0220 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0070257",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「內政部營建署」（現為：內政部國土管理署／國家公園署（2023年9月20日分拆改制））。" }
theorem fault_Outdated_2_0220_ok :
    fault_Outdated_2_0220.ok law_D0070257 none none = true := by
  decide +kernel

def fault_Outdated_2_0221 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0070259",
    srcArt := "13",
    srcLoc := some { artIdx := 12, artNo := "13" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「內政部營建署」（現為：內政部國土管理署／國家公園署（2023年9月20日分拆改制））。" }
theorem fault_Outdated_2_0221_ok :
    fault_Outdated_2_0221.ok law_D0070259 none none = true := by
  decide +kernel

def fault_Outdated_2_0222 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0070259",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「內政部營建署」（現為：內政部國土管理署／國家公園署（2023年9月20日分拆改制））。" }
theorem fault_Outdated_2_0222_ok :
    fault_Outdated_2_0222.ok law_D0070259 none none = true := by
  decide +kernel

def fault_Outdated_2_0223 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0070259",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「內政部營建署」（現為：內政部國土管理署／國家公園署（2023年9月20日分拆改制））。" }
theorem fault_Outdated_2_0223_ok :
    fault_Outdated_2_0223.ok law_D0070259 none none = true := by
  decide +kernel

def fault_Outdated_2_0224 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0070301",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「內政部營建署」（現為：內政部國土管理署／國家公園署（2023年9月20日分拆改制））。" }
theorem fault_Outdated_2_0224_ok :
    fault_Outdated_2_0224.ok law_D0070301 none none = true := by
  decide +kernel

def fault_Outdated_2_0225 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0080141",
    srcArt := "10",
    srcLoc := some { artIdx := 11, artNo := "10" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部觀光局」（現為：交通部觀光署（2023年9月15日升格改制））。" }
theorem fault_Outdated_2_0225_ok :
    fault_Outdated_2_0225.ok law_D0080141 none none = true := by
  decide +kernel

def fault_Outdated_2_0226 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0080141",
    srcArt := "11",
    srcLoc := some { artIdx := 12, artNo := "11" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[歷史／過渡／更名銜接條款] 條文仍出現已於 2023 年裁撤／改制之「交通部觀光局」（現為：交通部觀光署（2023年9月15日升格改制））。" }
theorem fault_Outdated_2_0226_ok :
    fault_Outdated_2_0226.ok law_D0080141 none none = true := by
  decide +kernel

def fault_Outdated_2_0227 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0080141",
    srcArt := "12",
    srcLoc := some { artIdx := 13, artNo := "12" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部觀光局」（現為：交通部觀光署（2023年9月15日升格改制））。" }
theorem fault_Outdated_2_0227_ok :
    fault_Outdated_2_0227.ok law_D0080141 none none = true := by
  decide +kernel

def fault_Outdated_2_0228 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0080141",
    srcArt := "13",
    srcLoc := some { artIdx := 14, artNo := "13" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部觀光局」（現為：交通部觀光署（2023年9月15日升格改制））。" }
theorem fault_Outdated_2_0228_ok :
    fault_Outdated_2_0228.ok law_D0080141 none none = true := by
  decide +kernel

def fault_Outdated_2_0229 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0080141",
    srcArt := "18",
    srcLoc := some { artIdx := 19, artNo := "18" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部觀光局」（現為：交通部觀光署（2023年9月15日升格改制））。" }
theorem fault_Outdated_2_0229_ok :
    fault_Outdated_2_0229.ok law_D0080141 none none = true := by
  decide +kernel

def fault_Outdated_2_0230 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0080141",
    srcArt := "19",
    srcLoc := some { artIdx := 20, artNo := "19" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部觀光局」（現為：交通部觀光署（2023年9月15日升格改制））。" }
theorem fault_Outdated_2_0230_ok :
    fault_Outdated_2_0230.ok law_D0080141 none none = true := by
  decide +kernel

def fault_Outdated_2_0231 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0080141",
    srcArt := "20",
    srcLoc := some { artIdx := 21, artNo := "20" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部觀光局」（現為：交通部觀光署（2023年9月15日升格改制））。" }
theorem fault_Outdated_2_0231_ok :
    fault_Outdated_2_0231.ok law_D0080141 none none = true := by
  decide +kernel

def fault_Outdated_2_0232 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0080141",
    srcArt := "22",
    srcLoc := some { artIdx := 23, artNo := "22" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[歷史／過渡／更名銜接條款] 條文仍出現已於 2023 年裁撤／改制之「交通部觀光局」（現為：交通部觀光署（2023年9月15日升格改制））。" }
theorem fault_Outdated_2_0232_ok :
    fault_Outdated_2_0232.ok law_D0080141 none none = true := by
  decide +kernel

def fault_Outdated_2_0233 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0080141",
    srcArt := "23",
    srcLoc := some { artIdx := 24, artNo := "23" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部觀光局」（現為：交通部觀光署（2023年9月15日升格改制））。" }
theorem fault_Outdated_2_0233_ok :
    fault_Outdated_2_0233.ok law_D0080141 none none = true := by
  decide +kernel

def fault_Outdated_2_0234 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0080141",
    srcArt := "24",
    srcLoc := some { artIdx := 25, artNo := "24" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部觀光局」（現為：交通部觀光署（2023年9月15日升格改制））。" }
theorem fault_Outdated_2_0234_ok :
    fault_Outdated_2_0234.ok law_D0080141 none none = true := by
  decide +kernel

def fault_Outdated_2_0235 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0080141",
    srcArt := "25",
    srcLoc := some { artIdx := 26, artNo := "25" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部觀光局」（現為：交通部觀光署（2023年9月15日升格改制））。" }
theorem fault_Outdated_2_0235_ok :
    fault_Outdated_2_0235.ok law_D0080141 none none = true := by
  decide +kernel

def fault_Outdated_2_0236 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0080141",
    srcArt := "25-1",
    srcLoc := some { artIdx := 27, artNo := "25-1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部觀光局」（現為：交通部觀光署（2023年9月15日升格改制））。" }
theorem fault_Outdated_2_0236_ok :
    fault_Outdated_2_0236.ok law_D0080141 none none = true := by
  decide +kernel

def fault_Outdated_2_0237 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0080141",
    srcArt := "26",
    srcLoc := some { artIdx := 28, artNo := "26" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部觀光局」（現為：交通部觀光署（2023年9月15日升格改制））。" }
theorem fault_Outdated_2_0237_ok :
    fault_Outdated_2_0237.ok law_D0080141 none none = true := by
  decide +kernel

def fault_Outdated_2_0238 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0080141",
    srcArt := "27",
    srcLoc := some { artIdx := 29, artNo := "27" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部觀光局」（現為：交通部觀光署（2023年9月15日升格改制））。" }
theorem fault_Outdated_2_0238_ok :
    fault_Outdated_2_0238.ok law_D0080141 none none = true := by
  decide +kernel

def fault_Outdated_2_0239 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0080141",
    srcArt := "29",
    srcLoc := some { artIdx := 31, artNo := "29" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部觀光局」（現為：交通部觀光署（2023年9月15日升格改制））。" }
theorem fault_Outdated_2_0239_ok :
    fault_Outdated_2_0239.ok law_D0080141 none none = true := by
  decide +kernel

def fault_Outdated_2_0240 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0080141",
    srcArt := "4",
    srcLoc := some { artIdx := 4, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部觀光局」（現為：交通部觀光署（2023年9月15日升格改制））。" }
theorem fault_Outdated_2_0240_ok :
    fault_Outdated_2_0240.ok law_D0080141 none none = true := by
  decide +kernel

def fault_Outdated_2_0241 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0080141",
    srcArt := "6",
    srcLoc := some { artIdx := 7, artNo := "6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部觀光局」（現為：交通部觀光署（2023年9月15日升格改制））。" }
theorem fault_Outdated_2_0241_ok :
    fault_Outdated_2_0241.ok law_D0080141 none none = true := by
  decide +kernel

def fault_Outdated_2_0242 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0080141",
    srcArt := "9",
    srcLoc := some { artIdx := 10, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[歷史／過渡／更名銜接條款] 條文仍出現已於 2023 年裁撤／改制之「交通部觀光局」（現為：交通部觀光署（2023年9月15日升格改制））。" }
theorem fault_Outdated_2_0242_ok :
    fault_Outdated_2_0242.ok law_D0080141 none none = true := by
  decide +kernel

def fault_Outdated_2_0243 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0080142",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2015 年裁撤／改制之「內政部入出國及移民署」（現為：內政部移民署（2015年1月2日更名改制））。" }
theorem fault_Outdated_2_0243_ok :
    fault_Outdated_2_0243.ok law_D0080142 none none = true := by
  decide +kernel

def fault_Outdated_2_0244 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0080143",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2015 年裁撤／改制之「內政部入出國及移民署」（現為：內政部移民署（2015年1月2日更名改制））。" }
theorem fault_Outdated_2_0244_ok :
    fault_Outdated_2_0244.ok law_D0080143 none none = true := by
  decide +kernel

def fault_Outdated_2_0245 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "D0080154",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍使用1940年代舊幣制用語「國幣」（紙幣／硬幣舊稱）。" }
theorem fault_Outdated_2_0245_ok :
    fault_Outdated_2_0245.ok law_D0080154 none none = true := by
  decide +kernel

def fault_Outdated_2_0246 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0080155",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2015 年裁撤／改制之「內政部入出國及移民署」（現為：內政部移民署（2015年1月2日更名改制））。" }
theorem fault_Outdated_2_0246_ok :
    fault_Outdated_2_0246.ok law_D0080155 none none = true := by
  decide +kernel

def fault_Outdated_2_0247 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0080170",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2015 年裁撤／改制之「內政部入出國及移民署」（現為：內政部移民署（2015年1月2日更名改制））。" }
theorem fault_Outdated_2_0247_ok :
    fault_Outdated_2_0247.ok law_D0080170 none none = true := by
  decide +kernel

def fault_Outdated_2_0248 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0080173",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2015 年裁撤／改制之「內政部入出國及移民署」（現為：內政部移民署（2015年1月2日更名改制））。" }
theorem fault_Outdated_2_0248_ok :
    fault_Outdated_2_0248.ok law_D0080173 none none = true := by
  decide +kernel

def fault_Outdated_2_0249 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0080184",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2015 年裁撤／改制之「內政部入出國及移民署」（現為：內政部移民署（2015年1月2日更名改制））。" }
theorem fault_Outdated_2_0249_ok :
    fault_Outdated_2_0249.ok law_D0080184 none none = true := by
  decide +kernel

def fault_Outdated_2_0250 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0090015",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院海岸巡防署」（現為：海洋委員會海巡署（2018年4月28日改隸海洋委員會））。" }
theorem fault_Outdated_2_0250_ok :
    fault_Outdated_2_0250.ok law_D0090015 none none = true := by
  decide +kernel

end TwLaw.Generated.Faults
