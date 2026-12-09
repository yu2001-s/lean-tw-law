import TwLaw.Kernel.Basic
import TwLaw.Kernel.Index
import TwLaw.Kernel.Fault
import TwLaw.Generated.Laws.PrefixG_1
import TwLaw.Generated.Laws.PrefixG_2
import TwLaw.Generated.Laws.PrefixG_4
import TwLaw.Generated.Laws.PrefixH_0
import TwLaw.Generated.Laws.PrefixH_1
import TwLaw.Generated.Laws.PrefixH_2
import TwLaw.Generated.Laws.PrefixI_0
import TwLaw.Generated.Laws.PrefixJ_0
import TwLaw.Generated.Laws.PrefixJ_2
import TwLaw.Generated.Laws.PrefixJ_3
import TwLaw.Generated.Laws.PrefixJ_4
import TwLaw.Generated.Laws.PrefixK_0
import TwLaw.Generated.Laws.PrefixK_1
import TwLaw.Generated.Laws.PrefixK_2
import TwLaw.Generated.Laws.PrefixK_3
import TwLaw.Generated.Laws.PrefixK_4
import TwLaw.Generated.Laws.PrefixL_0
import TwLaw.Generated.Laws.PrefixL_2
import TwLaw.Generated.Laws.PrefixM_0
import TwLaw.Generated.Laws.PrefixM_1
import TwLaw.Generated.Laws.PrefixM_2
import TwLaw.Generated.Laws.PrefixN_0
import TwLaw.Generated.Laws.PrefixN_1
import TwLaw.Generated.Laws.PrefixO_0
import TwLaw.Generated.Laws.PrefixO_1

/-! Kernel-proved fault certificates: Outdated_1 (250 faults). -/

namespace TwLaw.Generated.Faults
open TwLaw.Generated.Laws

def fault_Outdated_1_0001 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0360001",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 1938 年裁撤／改制之「鐵道部」（現為：交通部（1938年1月1日裁撤併入交通部））。" }
theorem fault_Outdated_1_0001_ok :
    fault_Outdated_1_0001.ok law_G0360001 none none = true := by
  decide +kernel

def fault_Outdated_1_0002 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "G0360001",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍以「英金（英鎊）／庚子賠款」計價發行1930年代鐵路公債。" }
theorem fault_Outdated_1_0002_ok :
    fault_Outdated_1_0002.ok law_G0360001 none none = true := by
  decide +kernel

def fault_Outdated_1_0003 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0360001",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[歷史／過渡／更名銜接條款] 條文仍出現已於 1938 年裁撤／改制之「鐵道部」（現為：交通部（1938年1月1日裁撤併入交通部））。" }
theorem fault_Outdated_1_0003_ok :
    fault_Outdated_1_0003.ok law_G0360001 none none = true := by
  decide +kernel

def fault_Outdated_1_0004 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0360001",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 1938 年裁撤／改制之「鐵道部」（現為：交通部（1938年1月1日裁撤併入交通部））。" }
theorem fault_Outdated_1_0004_ok :
    fault_Outdated_1_0004.ok law_G0360001 none none = true := by
  decide +kernel

def fault_Outdated_1_0005 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0360001",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 1938 年裁撤／改制之「鐵道部」（現為：交通部（1938年1月1日裁撤併入交通部））。" }
theorem fault_Outdated_1_0005_ok :
    fault_Outdated_1_0005.ok law_G0360001 none none = true := by
  decide +kernel

def fault_Outdated_1_0006 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "G0360002",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍賦權或提及1925–1948年行憲前之「國民政府」。" }
theorem fault_Outdated_1_0006_ok :
    fault_Outdated_1_0006.ok law_G0360002 none none = true := by
  decide +kernel

def fault_Outdated_1_0007 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "G0360002",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍賦權或提及1925–1948年行憲前之「國民政府」。" }
theorem fault_Outdated_1_0007_ok :
    fault_Outdated_1_0007.ok law_G0360002 none none = true := by
  decide +kernel

def fault_Outdated_1_0008 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "G0360002",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍賦權或提及1925–1948年行憲前之「國民政府」。" }
theorem fault_Outdated_1_0008_ok :
    fault_Outdated_1_0008.ok law_G0360002 none none = true := by
  decide +kernel

def fault_Outdated_1_0009 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0360005",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 1938 年裁撤／改制之「鐵道部」（現為：交通部（1938年1月1日裁撤併入交通部））。" }
theorem fault_Outdated_1_0009_ok :
    fault_Outdated_1_0009.ok law_G0360005 none none = true := by
  decide +kernel

def fault_Outdated_1_0010 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0360005",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 1938 年裁撤／改制之「鐵道部」（現為：交通部（1938年1月1日裁撤併入交通部））。" }
theorem fault_Outdated_1_0010_ok :
    fault_Outdated_1_0010.ok law_G0360005 none none = true := by
  decide +kernel

def fault_Outdated_1_0011 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0360005",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 1938 年裁撤／改制之「鐵道部」（現為：交通部（1938年1月1日裁撤併入交通部））。" }
theorem fault_Outdated_1_0011_ok :
    fault_Outdated_1_0011.ok law_G0360005 none none = true := by
  decide +kernel

def fault_Outdated_1_0012 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0360005",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 1938 年裁撤／改制之「鐵道部」（現為：交通部（1938年1月1日裁撤併入交通部））。" }
theorem fault_Outdated_1_0012_ok :
    fault_Outdated_1_0012.ok law_G0360005 none none = true := by
  decide +kernel

def fault_Outdated_1_0013 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0360006",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 1938 年裁撤／改制之「鐵道部」（現為：交通部（1938年1月1日裁撤併入交通部））。" }
theorem fault_Outdated_1_0013_ok :
    fault_Outdated_1_0013.ok law_G0360006 none none = true := by
  decide +kernel

def fault_Outdated_1_0014 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0360006",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 1938 年裁撤／改制之「鐵道部」（現為：交通部（1938年1月1日裁撤併入交通部））。" }
theorem fault_Outdated_1_0014_ok :
    fault_Outdated_1_0014.ok law_G0360006 none none = true := by
  decide +kernel

def fault_Outdated_1_0015 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0360006",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 1938 年裁撤／改制之「鐵道部」（現為：交通部（1938年1月1日裁撤併入交通部））。" }
theorem fault_Outdated_1_0015_ok :
    fault_Outdated_1_0015.ok law_G0360006 none none = true := by
  decide +kernel

def fault_Outdated_1_0016 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0360006",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 1938 年裁撤／改制之「鐵道部」（現為：交通部（1938年1月1日裁撤併入交通部））。" }
theorem fault_Outdated_1_0016_ok :
    fault_Outdated_1_0016.ok law_G0360006 none none = true := by
  decide +kernel

def fault_Outdated_1_0017 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0360007",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 1938 年裁撤／改制之「鐵道部」（現為：交通部（1938年1月1日裁撤併入交通部））。" }
theorem fault_Outdated_1_0017_ok :
    fault_Outdated_1_0017.ok law_G0360007 none none = true := by
  decide +kernel

def fault_Outdated_1_0018 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "G0360007",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍賦權或提及1925–1948年行憲前之「國民政府」。" }
theorem fault_Outdated_1_0018_ok :
    fault_Outdated_1_0018.ok law_G0360007 none none = true := by
  decide +kernel

def fault_Outdated_1_0019 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0360007",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 1938 年裁撤／改制之「鐵道部」（現為：交通部（1938年1月1日裁撤併入交通部））。" }
theorem fault_Outdated_1_0019_ok :
    fault_Outdated_1_0019.ok law_G0360007 none none = true := by
  decide +kernel

def fault_Outdated_1_0020 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "G0360007",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍使用1940年代舊幣制用語「國幣」（紙幣／硬幣舊稱）。" }
theorem fault_Outdated_1_0020_ok :
    fault_Outdated_1_0020.ok law_G0360007 none none = true := by
  decide +kernel

def fault_Outdated_1_0021 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0360007",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 1938 年裁撤／改制之「鐵道部」（現為：交通部（1938年1月1日裁撤併入交通部））。" }
theorem fault_Outdated_1_0021_ok :
    fault_Outdated_1_0021.ok law_G0360007 none none = true := by
  decide +kernel

def fault_Outdated_1_0022 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0360007",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 1938 年裁撤／改制之「鐵道部」（現為：交通部（1938年1月1日裁撤併入交通部））。" }
theorem fault_Outdated_1_0022_ok :
    fault_Outdated_1_0022.ok law_G0360007 none none = true := by
  decide +kernel

def fault_Outdated_1_0023 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0360007",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 1938 年裁撤／改制之「鐵道部」（現為：交通部（1938年1月1日裁撤併入交通部））。" }
theorem fault_Outdated_1_0023_ok :
    fault_Outdated_1_0023.ok law_G0360007 none none = true := by
  decide +kernel

def fault_Outdated_1_0024 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0360008",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 1938 年裁撤／改制之「鐵道部」（現為：交通部（1938年1月1日裁撤併入交通部））。" }
theorem fault_Outdated_1_0024_ok :
    fault_Outdated_1_0024.ok law_G0360008 none none = true := by
  decide +kernel

def fault_Outdated_1_0025 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "G0360008",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍賦權或提及1925–1948年行憲前之「國民政府」。" }
theorem fault_Outdated_1_0025_ok :
    fault_Outdated_1_0025.ok law_G0360008 none none = true := by
  decide +kernel

def fault_Outdated_1_0026 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "G0360008",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍使用1940年代舊幣制用語「國幣」（紙幣／硬幣舊稱）。" }
theorem fault_Outdated_1_0026_ok :
    fault_Outdated_1_0026.ok law_G0360008 none none = true := by
  decide +kernel

def fault_Outdated_1_0027 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0360008",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 1938 年裁撤／改制之「鐵道部」（現為：交通部（1938年1月1日裁撤併入交通部））。" }
theorem fault_Outdated_1_0027_ok :
    fault_Outdated_1_0027.ok law_G0360008 none none = true := by
  decide +kernel

def fault_Outdated_1_0028 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0360008",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 1938 年裁撤／改制之「鐵道部」（現為：交通部（1938年1月1日裁撤併入交通部））。" }
theorem fault_Outdated_1_0028_ok :
    fault_Outdated_1_0028.ok law_G0360008 none none = true := by
  decide +kernel

def fault_Outdated_1_0029 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "G0380001",
    srcArt := "122",
    srcLoc := some { artIdx := 164, artNo := "122" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍使用1940年代舊幣制用語「國幣」（紙幣／硬幣舊稱）。" }
theorem fault_Outdated_1_0029_ok :
    fault_Outdated_1_0029.ok law_G0380001 none none = true := by
  decide +kernel

def fault_Outdated_1_0030 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "G0380001",
    srcArt := "24",
    srcLoc := some { artIdx := 29, artNo := "24" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍使用1940年代舊幣制用語「國幣」（紙幣／硬幣舊稱）。" }
theorem fault_Outdated_1_0030_ok :
    fault_Outdated_1_0030.ok law_G0380001 none none = true := by
  decide +kernel

def fault_Outdated_1_0031 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0380001",
    srcArt := "62-4",
    srcLoc := some { artIdx := 92, artNo := "62-4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院公平交易委員會」（現為：公平交易委員會（2012年2月6日改制為獨立機關並去行政院銜））。" }
theorem fault_Outdated_1_0031_ok :
    fault_Outdated_1_0031.ok law_G0380001 none none = true := by
  decide +kernel

def fault_Outdated_1_0032 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0380026",
    srcArt := "19-3",
    srcLoc := some { artIdx := 22, artNo := "19-3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院金融監督管理委員會」（現為：金融監督管理委員會（2012年7月1日改制））。" }
theorem fault_Outdated_1_0032_ok :
    fault_Outdated_1_0032.ok law_G0380026 none none = true := by
  decide +kernel

def fault_Outdated_1_0033 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0380112",
    srcArt := "19",
    srcLoc := some { artIdx := 18, artNo := "19" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院公平交易委員會」（現為：公平交易委員會（2012年2月6日改制為獨立機關並去行政院銜））。" }
theorem fault_Outdated_1_0033_ok :
    fault_Outdated_1_0033.ok law_G0380112 none none = true := by
  decide +kernel

def fault_Outdated_1_0034 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0380112",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院公平交易委員會」（現為：公平交易委員會（2012年2月6日改制為獨立機關並去行政院銜））。" }
theorem fault_Outdated_1_0034_ok :
    fault_Outdated_1_0034.ok law_G0380112 none none = true := by
  decide +kernel

def fault_Outdated_1_0035 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0380117",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0035_ok :
    fault_Outdated_1_0035.ok law_G0380117 none none = true := by
  decide +kernel

def fault_Outdated_1_0036 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0380117",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院主計處」（現為：行政院主計總處（2012年2月6日改制））。" }
theorem fault_Outdated_1_0036_ok :
    fault_Outdated_1_0036.ok law_G0380117 none none = true := by
  decide +kernel

def fault_Outdated_1_0037 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0400067",
    srcArt := "50",
    srcLoc := some { artIdx := 50, artNo := "50" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省（市）政府」（現為：直轄市及縣（市）政府（1998年精省、2018–2019年兩省政府均已去任務化））。" }
theorem fault_Outdated_1_0037_ok :
    fault_Outdated_1_0037.ok law_G0400067 none none = true := by
  decide +kernel

def fault_Outdated_1_0038 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0400100",
    srcArt := "123",
    srcLoc := some { artIdx := 126, artNo := "123" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2004 年裁撤／改制之「財政部證券暨期貨管理委員會」（現為：金融監督管理委員會證券期貨局（2004年7月1日改隸））。" }
theorem fault_Outdated_1_0038_ok :
    fault_Outdated_1_0038.ok law_G0400100 none none = true := by
  decide +kernel

def fault_Outdated_1_0039 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "G0410001",
    srcArt := "13",
    srcLoc := some { artIdx := 13, artNo := "13" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍使用1940年代舊幣制用語「國幣」（紙幣／硬幣舊稱）。" }
theorem fault_Outdated_1_0039_ok :
    fault_Outdated_1_0039.ok law_G0410001 none none = true := by
  decide +kernel

def fault_Outdated_1_0040 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "G0410001",
    srcArt := "14",
    srcLoc := some { artIdx := 14, artNo := "14" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍使用1940年代舊幣制用語「國幣」（紙幣／硬幣舊稱）。" }
theorem fault_Outdated_1_0040_ok :
    fault_Outdated_1_0040.ok law_G0410001 none none = true := by
  decide +kernel

def fault_Outdated_1_0041 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "G0410001",
    srcArt := "15",
    srcLoc := some { artIdx := 15, artNo := "15" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍使用1940年代舊幣制用語「國幣」（紙幣／硬幣舊稱）。" }
theorem fault_Outdated_1_0041_ok :
    fault_Outdated_1_0041.ok law_G0410001 none none = true := by
  decide +kernel

def fault_Outdated_1_0042 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "G0410001",
    srcArt := "18-1",
    srcLoc := some { artIdx := 19, artNo := "18-1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍使用1940年代舊幣制用語「國幣」（紙幣／硬幣舊稱）。" }
theorem fault_Outdated_1_0042_ok :
    fault_Outdated_1_0042.ok law_G0410001 none none = true := by
  decide +kernel

def fault_Outdated_1_0043 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "G0410001",
    srcArt := "18-2",
    srcLoc := some { artIdx := 20, artNo := "18-2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍使用1940年代舊幣制用語「國幣」（紙幣／硬幣舊稱）。" }
theorem fault_Outdated_1_0043_ok :
    fault_Outdated_1_0043.ok law_G0410001 none none = true := by
  decide +kernel

def fault_Outdated_1_0044 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "G0410001",
    srcArt := "43",
    srcLoc := some { artIdx := 46, artNo := "43" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍使用1940年代舊幣制用語「國幣」（紙幣／硬幣舊稱）。" }
theorem fault_Outdated_1_0044_ok :
    fault_Outdated_1_0044.ok law_G0410001 none none = true := by
  decide +kernel

def fault_Outdated_1_0045 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "H0020001",
    srcArt := "86",
    srcLoc := some { artIdx := 85, artNo := "86" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院大陸委員會」（現為：大陸委員會（2018年7月2日改制更名））。" }
theorem fault_Outdated_1_0045_ok :
    fault_Outdated_1_0045.ok law_H0020001 none none = true := by
  decide +kernel

def fault_Outdated_1_0046 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "H0030066",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2022 年裁撤／改制之「科技部」（現為：國家科學及技術委員會（2022年7月27日改制））。" }
theorem fault_Outdated_1_0046_ok :
    fault_Outdated_1_0046.ok law_H0030066 none none = true := by
  decide +kernel

def fault_Outdated_1_0047 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "H0070002",
    srcArt := "9",
    srcLoc := some { artIdx := 9, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 全法未改採「新臺幣」，現行罰則仍以舊幣「元」（銀元）計罰（處一百元以下罰鍰），實務須依《現行法規所定貨幣單位折算新臺幣條例》以 1 比 3 折算為新臺幣。" }
theorem fault_Outdated_1_0047_ok :
    fault_Outdated_1_0047.ok law_H0070002 none none = true := by
  decide +kernel

def fault_Outdated_1_0048 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "H0160004",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2022 年裁撤／改制之「科技部」（現為：國家科學及技術委員會（2022年7月27日改制））。" }
theorem fault_Outdated_1_0048_ok :
    fault_Outdated_1_0048.ok law_H0160004 none none = true := by
  decide +kernel

def fault_Outdated_1_0049 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "H0160033",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2014 年裁撤／改制之「行政院國家科學委員會」（現為：2014年改制科技部；2022年7月27日再改制為國家科學及技術委員會）。" }
theorem fault_Outdated_1_0049_ok :
    fault_Outdated_1_0049.ok law_H0160033 none none = true := by
  decide +kernel

def fault_Outdated_1_0050 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "H0160033",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2014 年裁撤／改制之「行政院國家科學委員會」（現為：2014年改制科技部；2022年7月27日再改制為國家科學及技術委員會）。" }
theorem fault_Outdated_1_0050_ok :
    fault_Outdated_1_0050.ok law_H0160033 none none = true := by
  decide +kernel

def fault_Outdated_1_0051 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "H0160033",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2014 年裁撤／改制之「行政院國家科學委員會」（現為：2014年改制科技部；2022年7月27日再改制為國家科學及技術委員會）。" }
theorem fault_Outdated_1_0051_ok :
    fault_Outdated_1_0051.ok law_H0160033 none none = true := by
  decide +kernel

def fault_Outdated_1_0052 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "H0160034",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2014 年裁撤／改制之「行政院國家科學委員會」（現為：2014年改制科技部；2022年7月27日再改制為國家科學及技術委員會）。" }
theorem fault_Outdated_1_0052_ok :
    fault_Outdated_1_0052.ok law_H0160034 none none = true := by
  decide +kernel

def fault_Outdated_1_0053 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "H0160034",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2014 年裁撤／改制之「行政院國家科學委員會」（現為：2014年改制科技部；2022年7月27日再改制為國家科學及技術委員會）。" }
theorem fault_Outdated_1_0053_ok :
    fault_Outdated_1_0053.ok law_H0160034 none none = true := by
  decide +kernel

def fault_Outdated_1_0054 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "I0030053",
    srcArt := "36",
    srcLoc := some { artIdx := 35, artNo := "36" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院大陸委員會」（現為：大陸委員會（2018年7月2日改制更名））。" }
theorem fault_Outdated_1_0054_ok :
    fault_Outdated_1_0054.ok law_I0030053 none none = true := by
  decide +kernel

def fault_Outdated_1_0055 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0000011",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「經濟部工業局」（現為：經濟部產業發展署／產業園區管理局（2023年9月26日改制））。" }
theorem fault_Outdated_1_0055_ok :
    fault_Outdated_1_0055.ok law_J0000011 none none = true := by
  decide +kernel

def fault_Outdated_1_0056 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0000032",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「經濟部國際貿易局」（現為：經濟部國際貿易署（2023年9月26日改制））。" }
theorem fault_Outdated_1_0056_ok :
    fault_Outdated_1_0056.ok law_J0000032 none none = true := by
  decide +kernel

def fault_Outdated_1_0057 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0000032",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「經濟部國際貿易局」（現為：經濟部國際貿易署（2023年9月26日改制））。" }
theorem fault_Outdated_1_0057_ok :
    fault_Outdated_1_0057.ok law_J0000032 none none = true := by
  decide +kernel

def fault_Outdated_1_0058 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0000032",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「經濟部國際貿易局」（現為：經濟部國際貿易署（2023年9月26日改制））。" }
theorem fault_Outdated_1_0058_ok :
    fault_Outdated_1_0058.ok law_J0000032 none none = true := by
  decide +kernel

def fault_Outdated_1_0059 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0000032",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「經濟部國際貿易局」（現為：經濟部國際貿易署（2023年9月26日改制））。" }
theorem fault_Outdated_1_0059_ok :
    fault_Outdated_1_0059.ok law_J0000032 none none = true := by
  decide +kernel

def fault_Outdated_1_0060 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0000036",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「經濟部中小企業處」（現為：經濟部中小及新創企業署（2023年9月26日升格改制））。" }
theorem fault_Outdated_1_0060_ok :
    fault_Outdated_1_0060.ok law_J0000036 none none = true := by
  decide +kernel

def fault_Outdated_1_0061 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0000045",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院原子能委員會」（現為：核能安全委員會（2023年9月27日改制））。" }
theorem fault_Outdated_1_0061_ok :
    fault_Outdated_1_0061.ok law_J0000045 none none = true := by
  decide +kernel

def fault_Outdated_1_0062 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0000045",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院原子能委員會」（現為：核能安全委員會（2023年9月27日改制））。" }
theorem fault_Outdated_1_0062_ok :
    fault_Outdated_1_0062.ok law_J0000045 none none = true := by
  decide +kernel

def fault_Outdated_1_0063 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0000045",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院原子能委員會」（現為：核能安全委員會（2023年9月27日改制））。" }
theorem fault_Outdated_1_0063_ok :
    fault_Outdated_1_0063.ok law_J0000045 none none = true := by
  decide +kernel

def fault_Outdated_1_0064 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0000045",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院原子能委員會」（現為：核能安全委員會（2023年9月27日改制））。" }
theorem fault_Outdated_1_0064_ok :
    fault_Outdated_1_0064.ok law_J0000045 none none = true := by
  decide +kernel

def fault_Outdated_1_0065 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0000047",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院原子能委員會」（現為：核能安全委員會（2023年9月27日改制））。" }
theorem fault_Outdated_1_0065_ok :
    fault_Outdated_1_0065.ok law_J0000047 none none = true := by
  decide +kernel

def fault_Outdated_1_0066 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0000047",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院原子能委員會」（現為：核能安全委員會（2023年9月27日改制））。" }
theorem fault_Outdated_1_0066_ok :
    fault_Outdated_1_0066.ok law_J0000047 none none = true := by
  decide +kernel

def fault_Outdated_1_0067 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0000047",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院原子能委員會」（現為：核能安全委員會（2023年9月27日改制））。" }
theorem fault_Outdated_1_0067_ok :
    fault_Outdated_1_0067.ok law_J0000047 none none = true := by
  decide +kernel

def fault_Outdated_1_0068 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0000048",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院原子能委員會」（現為：核能安全委員會（2023年9月27日改制））。" }
theorem fault_Outdated_1_0068_ok :
    fault_Outdated_1_0068.ok law_J0000048 none none = true := by
  decide +kernel

def fault_Outdated_1_0069 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0000048",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院原子能委員會」（現為：核能安全委員會（2023年9月27日改制））。" }
theorem fault_Outdated_1_0069_ok :
    fault_Outdated_1_0069.ok law_J0000048 none none = true := by
  decide +kernel

def fault_Outdated_1_0070 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0000048",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院原子能委員會」（現為：核能安全委員會（2023年9月27日改制））。" }
theorem fault_Outdated_1_0070_ok :
    fault_Outdated_1_0070.ok law_J0000048 none none = true := by
  decide +kernel

def fault_Outdated_1_0071 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0000048",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院原子能委員會」（現為：核能安全委員會（2023年9月27日改制））。" }
theorem fault_Outdated_1_0071_ok :
    fault_Outdated_1_0071.ok law_J0000048 none none = true := by
  decide +kernel

def fault_Outdated_1_0072 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0000087",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「經濟部能源局」（現為：經濟部能源署（2023年9月26日改制））。" }
theorem fault_Outdated_1_0072_ok :
    fault_Outdated_1_0072.ok law_J0000087 none none = true := by
  decide +kernel

def fault_Outdated_1_0073 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0000093",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[歷史／過渡／更名銜接條款] 條文仍出現已於 2023 年裁撤／改制之「經濟部能源局」（現為：經濟部能源署（2023年9月26日改制））。" }
theorem fault_Outdated_1_0073_ok :
    fault_Outdated_1_0073.ok law_J0000093 none none = true := by
  decide +kernel

def fault_Outdated_1_0074 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "J0020008",
    srcArt := "40",
    srcLoc := some { artIdx := 39, artNo := "40" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 全法未改採「新臺幣」，現行罰則仍以舊幣「元」（銀元）計罰（併科五萬元以下罰金），實務須依《現行法規所定貨幣單位折算新臺幣條例》以 1 比 3 折算為新臺幣。" }
theorem fault_Outdated_1_0074_ok :
    fault_Outdated_1_0074.ok law_J0020008 none none = true := by
  decide +kernel

def fault_Outdated_1_0075 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "J0020008",
    srcArt := "41",
    srcLoc := some { artIdx := 40, artNo := "41" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 全法未改採「新臺幣」，現行罰則仍以舊幣「元」（銀元）計罰（併科三萬元以下罰金），實務須依《現行法規所定貨幣單位折算新臺幣條例》以 1 比 3 折算為新臺幣。" }
theorem fault_Outdated_1_0075_ok :
    fault_Outdated_1_0075.ok law_J0020008 none none = true := by
  decide +kernel

def fault_Outdated_1_0076 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "J0020008",
    srcArt := "42",
    srcLoc := some { artIdx := 41, artNo := "42" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 全法未改採「新臺幣」，現行罰則仍以舊幣「元」（銀元）計罰（併科一萬元以下罰金），實務須依《現行法規所定貨幣單位折算新臺幣條例》以 1 比 3 折算為新臺幣。" }
theorem fault_Outdated_1_0076_ok :
    fault_Outdated_1_0076.ok law_J0020008 none none = true := by
  decide +kernel

def fault_Outdated_1_0077 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "J0020008",
    srcArt := "43",
    srcLoc := some { artIdx := 42, artNo := "43" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 全法未改採「新臺幣」，現行罰則仍以舊幣「元」（銀元）計罰（處五千元以上二萬元以下罰鍰），實務須依《現行法規所定貨幣單位折算新臺幣條例》以 1 比 3 折算為新臺幣。" }
theorem fault_Outdated_1_0077_ok :
    fault_Outdated_1_0077.ok law_J0020008 none none = true := by
  decide +kernel

def fault_Outdated_1_0078 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0040051",
    srcArt := "12-2",
    srcLoc := some { artIdx := 16, artNo := "12-2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2022 年裁撤／改制之「科技部」（現為：國家科學及技術委員會（2022年7月27日改制））。" }
theorem fault_Outdated_1_0078_ok :
    fault_Outdated_1_0078.ok law_J0040051 none none = true := by
  decide +kernel

def fault_Outdated_1_0079 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0070007",
    srcArt := "87",
    srcLoc := some { artIdx := 87, artNo := "87" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院公平交易委員會」（現為：公平交易委員會（2012年2月6日改制為獨立機關並去行政院銜））。" }
theorem fault_Outdated_1_0079_ok :
    fault_Outdated_1_0079.ok law_J0070007 none none = true := by
  decide +kernel

def fault_Outdated_1_0080 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0070027",
    srcArt := "24",
    srcLoc := some { artIdx := 23, artNo := "24" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院公平交易委員會」（現為：公平交易委員會（2012年2月6日改制為獨立機關並去行政院銜））。" }
theorem fault_Outdated_1_0080_ok :
    fault_Outdated_1_0080.ok law_J0070027 none none = true := by
  decide +kernel

def fault_Outdated_1_0081 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "J0080009",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍使用1940年代舊幣制用語「國幣」（紙幣／硬幣舊稱）。" }
theorem fault_Outdated_1_0081_ok :
    fault_Outdated_1_0081.ok law_J0080009 none none = true := by
  decide +kernel

def fault_Outdated_1_0082 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0090004",
    srcArt := "10",
    srcLoc := some { artIdx := 10, artNo := "10" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「經濟部國際貿易局」（現為：經濟部國際貿易署（2023年9月26日改制））。" }
theorem fault_Outdated_1_0082_ok :
    fault_Outdated_1_0082.ok law_J0090004 none none = true := by
  decide +kernel

def fault_Outdated_1_0083 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0090004",
    srcArt := "14",
    srcLoc := some { artIdx := 15, artNo := "14" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「經濟部國際貿易局」（現為：經濟部國際貿易署（2023年9月26日改制））。" }
theorem fault_Outdated_1_0083_ok :
    fault_Outdated_1_0083.ok law_J0090004 none none = true := by
  decide +kernel

def fault_Outdated_1_0084 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0090004",
    srcArt := "15-1",
    srcLoc := some { artIdx := 17, artNo := "15-1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「經濟部國際貿易局」（現為：經濟部國際貿易署（2023年9月26日改制））。" }
theorem fault_Outdated_1_0084_ok :
    fault_Outdated_1_0084.ok law_J0090004 none none = true := by
  decide +kernel

def fault_Outdated_1_0085 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0090004",
    srcArt := "16",
    srcLoc := some { artIdx := 18, artNo := "16" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「經濟部國際貿易局」（現為：經濟部國際貿易署（2023年9月26日改制））。" }
theorem fault_Outdated_1_0085_ok :
    fault_Outdated_1_0085.ok law_J0090004 none none = true := by
  decide +kernel

def fault_Outdated_1_0086 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0090004",
    srcArt := "20-2",
    srcLoc := some { artIdx := 25, artNo := "20-2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「經濟部國際貿易局」（現為：經濟部國際貿易署（2023年9月26日改制））。" }
theorem fault_Outdated_1_0086_ok :
    fault_Outdated_1_0086.ok law_J0090004 none none = true := by
  decide +kernel

def fault_Outdated_1_0087 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0090004",
    srcArt := "20-3",
    srcLoc := some { artIdx := 26, artNo := "20-3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「經濟部國際貿易局」（現為：經濟部國際貿易署（2023年9月26日改制））。" }
theorem fault_Outdated_1_0087_ok :
    fault_Outdated_1_0087.ok law_J0090004 none none = true := by
  decide +kernel

def fault_Outdated_1_0088 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0090004",
    srcArt := "24",
    srcLoc := some { artIdx := 32, artNo := "24" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「經濟部國際貿易局」（現為：經濟部國際貿易署（2023年9月26日改制））。" }
theorem fault_Outdated_1_0088_ok :
    fault_Outdated_1_0088.ok law_J0090004 none none = true := by
  decide +kernel

def fault_Outdated_1_0089 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0090004",
    srcArt := "27-2",
    srcLoc := some { artIdx := 37, artNo := "27-2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「經濟部國際貿易局」（現為：經濟部國際貿易署（2023年9月26日改制））。" }
theorem fault_Outdated_1_0089_ok :
    fault_Outdated_1_0089.ok law_J0090004 none none = true := by
  decide +kernel

def fault_Outdated_1_0090 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0090004",
    srcArt := "28",
    srcLoc := some { artIdx := 38, artNo := "28" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「經濟部國際貿易局」（現為：經濟部國際貿易署（2023年9月26日改制））。" }
theorem fault_Outdated_1_0090_ok :
    fault_Outdated_1_0090.ok law_J0090004 none none = true := by
  decide +kernel

def fault_Outdated_1_0091 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0090004",
    srcArt := "29",
    srcLoc := some { artIdx := 39, artNo := "29" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「經濟部國際貿易局」（現為：經濟部國際貿易署（2023年9月26日改制））。" }
theorem fault_Outdated_1_0091_ok :
    fault_Outdated_1_0091.ok law_J0090004 none none = true := by
  decide +kernel

def fault_Outdated_1_0092 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0090004",
    srcArt := "30",
    srcLoc := some { artIdx := 40, artNo := "30" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「經濟部國際貿易局」（現為：經濟部國際貿易署（2023年9月26日改制））。" }
theorem fault_Outdated_1_0092_ok :
    fault_Outdated_1_0092.ok law_J0090004 none none = true := by
  decide +kernel

def fault_Outdated_1_0093 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0090004",
    srcArt := "32",
    srcLoc := some { artIdx := 42, artNo := "32" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「經濟部國際貿易局」（現為：經濟部國際貿易署（2023年9月26日改制））。" }
theorem fault_Outdated_1_0093_ok :
    fault_Outdated_1_0093.ok law_J0090004 none none = true := by
  decide +kernel

def fault_Outdated_1_0094 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0090004",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「經濟部國際貿易局」（現為：經濟部國際貿易署（2023年9月26日改制））。" }
theorem fault_Outdated_1_0094_ok :
    fault_Outdated_1_0094.ok law_J0090004 none none = true := by
  decide +kernel

def fault_Outdated_1_0095 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "J0110040",
    srcArt := "31",
    srcLoc := some { artIdx := 30, artNo := "31" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 13 年之法定截止期限：民國 102 年（西元 2013 年）前之作為義務。" }
theorem fault_Outdated_1_0095_ok :
    fault_Outdated_1_0095.ok law_J0110040 none none = true := by
  decide +kernel

def fault_Outdated_1_0096 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "J0160001",
    srcArt := "30",
    srcLoc := some { artIdx := 29, artNo := "30" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 全法未改採「新臺幣」，現行罰則仍以舊幣「元」（銀元）計罰（併科一萬元以下罰金），實務須依《現行法規所定貨幣單位折算新臺幣條例》以 1 比 3 折算為新臺幣。" }
theorem fault_Outdated_1_0096_ok :
    fault_Outdated_1_0096.ok law_J0160001 none none = true := by
  decide +kernel

def fault_Outdated_1_0097 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "J0160001",
    srcArt := "31",
    srcLoc := some { artIdx := 30, artNo := "31" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 全法未改採「新臺幣」，現行罰則仍以舊幣「元」（銀元）計罰（併科五千元以下罰金），實務須依《現行法規所定貨幣單位折算新臺幣條例》以 1 比 3 折算為新臺幣。" }
theorem fault_Outdated_1_0097_ok :
    fault_Outdated_1_0097.ok law_J0160001 none none = true := by
  decide +kernel

def fault_Outdated_1_0098 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "J0160001",
    srcArt := "32",
    srcLoc := some { artIdx := 31, artNo := "32" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 全法未改採「新臺幣」，現行罰則仍以舊幣「元」（銀元）計罰（併科三千元以下罰金），實務須依《現行法規所定貨幣單位折算新臺幣條例》以 1 比 3 折算為新臺幣。" }
theorem fault_Outdated_1_0098_ok :
    fault_Outdated_1_0098.ok law_J0160001 none none = true := by
  decide +kernel

def fault_Outdated_1_0099 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0160003",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院原子能委員會」（現為：核能安全委員會（2023年9月27日改制））。" }
theorem fault_Outdated_1_0099_ok :
    fault_Outdated_1_0099.ok law_J0160003 none none = true := by
  decide +kernel

def fault_Outdated_1_0100 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0160003",
    srcArt := "25",
    srcLoc := some { artIdx := 24, artNo := "25" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院原子能委員會」（現為：核能安全委員會（2023年9月27日改制））。" }
theorem fault_Outdated_1_0100_ok :
    fault_Outdated_1_0100.ok law_J0160003 none none = true := by
  decide +kernel

def fault_Outdated_1_0101 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0160003",
    srcArt := "25",
    srcLoc := some { artIdx := 24, artNo := "25" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省（市）政府」（現為：直轄市及縣（市）政府（1998年精省、2018–2019年兩省政府均已去任務化））。" }
theorem fault_Outdated_1_0101_ok :
    fault_Outdated_1_0101.ok law_J0160003 none none = true := by
  decide +kernel

def fault_Outdated_1_0102 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0160003",
    srcArt := "32",
    srcLoc := some { artIdx := 31, artNo := "32" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院原子能委員會」（現為：核能安全委員會（2023年9月27日改制））。" }
theorem fault_Outdated_1_0102_ok :
    fault_Outdated_1_0102.ok law_J0160003 none none = true := by
  decide +kernel

def fault_Outdated_1_0103 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0160003",
    srcArt := "36",
    srcLoc := some { artIdx := 35, artNo := "36" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院原子能委員會」（現為：核能安全委員會（2023年9月27日改制））。" }
theorem fault_Outdated_1_0103_ok :
    fault_Outdated_1_0103.ok law_J0160003 none none = true := by
  decide +kernel

def fault_Outdated_1_0104 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0160009",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院原子能委員會」（現為：核能安全委員會（2023年9月27日改制））。" }
theorem fault_Outdated_1_0104_ok :
    fault_Outdated_1_0104.ok law_J0160009 none none = true := by
  decide +kernel

def fault_Outdated_1_0105 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0160015",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院原子能委員會」（現為：核能安全委員會（2023年9月27日改制））。" }
theorem fault_Outdated_1_0105_ok :
    fault_Outdated_1_0105.ok law_J0160015 none none = true := by
  decide +kernel

def fault_Outdated_1_0106 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0160019",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院原子能委員會」（現為：核能安全委員會（2023年9月27日改制））。" }
theorem fault_Outdated_1_0106_ok :
    fault_Outdated_1_0106.ok law_J0160019 none none = true := by
  decide +kernel

def fault_Outdated_1_0107 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0160056",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院原子能委員會」（現為：核能安全委員會（2023年9月27日改制））。" }
theorem fault_Outdated_1_0107_ok :
    fault_Outdated_1_0107.ok law_J0160056 none none = true := by
  decide +kernel

def fault_Outdated_1_0108 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0160079",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院原子能委員會」（現為：核能安全委員會（2023年9月27日改制））。" }
theorem fault_Outdated_1_0108_ok :
    fault_Outdated_1_0108.ok law_J0160079 none none = true := by
  decide +kernel

def fault_Outdated_1_0109 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0000025",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部中央氣象局」（現為：交通部中央氣象署（2023年9月15日升格改制））。" }
theorem fault_Outdated_1_0109_ok :
    fault_Outdated_1_0109.ok law_K0000025 none none = true := by
  decide +kernel

def fault_Outdated_1_0110 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0000026",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部中央氣象局」（現為：交通部中央氣象署（2023年9月15日升格改制））。" }
theorem fault_Outdated_1_0110_ok :
    fault_Outdated_1_0110.ok law_K0000026 none none = true := by
  decide +kernel

def fault_Outdated_1_0111 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0000058",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部公路總局」（現為：交通部公路局（2023年9月15日改制））。" }
theorem fault_Outdated_1_0111_ok :
    fault_Outdated_1_0111.ok law_K0000058 none none = true := by
  decide +kernel

def fault_Outdated_1_0112 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0000059",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部公路總局」（現為：交通部公路局（2023年9月15日改制））。" }
theorem fault_Outdated_1_0112_ok :
    fault_Outdated_1_0112.ok law_K0000059 none none = true := by
  decide +kernel

def fault_Outdated_1_0113 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0000059",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部公路總局」（現為：交通部公路局（2023年9月15日改制））。" }
theorem fault_Outdated_1_0113_ok :
    fault_Outdated_1_0113.ok law_K0000059 none none = true := by
  decide +kernel

def fault_Outdated_1_0114 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0000060",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部公路總局」（現為：交通部公路局（2023年9月15日改制））。" }
theorem fault_Outdated_1_0114_ok :
    fault_Outdated_1_0114.ok law_K0000060 none none = true := by
  decide +kernel

def fault_Outdated_1_0115 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0000060",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部公路總局」（現為：交通部公路局（2023年9月15日改制））。" }
theorem fault_Outdated_1_0115_ok :
    fault_Outdated_1_0115.ok law_K0000060 none none = true := by
  decide +kernel

def fault_Outdated_1_0116 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0000061",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部公路總局」（現為：交通部公路局（2023年9月15日改制））。" }
theorem fault_Outdated_1_0116_ok :
    fault_Outdated_1_0116.ok law_K0000061 none none = true := by
  decide +kernel

def fault_Outdated_1_0117 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0000061",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部公路總局」（現為：交通部公路局（2023年9月15日改制））。" }
theorem fault_Outdated_1_0117_ok :
    fault_Outdated_1_0117.ok law_K0000061 none none = true := by
  decide +kernel

def fault_Outdated_1_0118 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0000084",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部觀光局」（現為：交通部觀光署（2023年9月15日升格改制））。" }
theorem fault_Outdated_1_0118_ok :
    fault_Outdated_1_0118.ok law_K0000084 none none = true := by
  decide +kernel

def fault_Outdated_1_0119 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0000084",
    srcArt := "14",
    srcLoc := some { artIdx := 13, artNo := "14" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部觀光局」（現為：交通部觀光署（2023年9月15日升格改制））。" }
theorem fault_Outdated_1_0119_ok :
    fault_Outdated_1_0119.ok law_K0000084 none none = true := by
  decide +kernel

def fault_Outdated_1_0120 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0000084",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部觀光局」（現為：交通部觀光署（2023年9月15日升格改制））。" }
theorem fault_Outdated_1_0120_ok :
    fault_Outdated_1_0120.ok law_K0000084 none none = true := by
  decide +kernel

def fault_Outdated_1_0121 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0000145",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[從未成立之幽靈部會] 條文直接賦權予從未設立之「交通及建設部」（從未成立之組改草案部會（2010年組改藍圖擬由交通部改制，後擱置未設立，現仍為交通部））。" }
theorem fault_Outdated_1_0121_ok :
    fault_Outdated_1_0121.ok law_K0000145 none none = true := by
  decide +kernel

def fault_Outdated_1_0122 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0000145",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[從未成立之幽靈部會] 條文直接賦權予從未設立之「交通及建設部」（從未成立之組改草案部會（2010年組改藍圖擬由交通部改制，後擱置未設立，現仍為交通部））。" }
theorem fault_Outdated_1_0122_ok :
    fault_Outdated_1_0122.ok law_K0000145 none none = true := by
  decide +kernel

def fault_Outdated_1_0123 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0000145",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[從未成立之幽靈部會] 條文直接賦權予從未設立之「交通及建設部」（從未成立之組改草案部會（2010年組改藍圖擬由交通部改制，後擱置未設立，現仍為交通部））。" }
theorem fault_Outdated_1_0123_ok :
    fault_Outdated_1_0123.ok law_K0000145 none none = true := by
  decide +kernel

def fault_Outdated_1_0124 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0000145",
    srcArt := "18",
    srcLoc := some { artIdx := 17, artNo := "18" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[從未成立之幽靈部會] 條文直接賦權予從未設立之「交通及建設部」（從未成立之組改草案部會（2010年組改藍圖擬由交通部改制，後擱置未設立，現仍為交通部））。" }
theorem fault_Outdated_1_0124_ok :
    fault_Outdated_1_0124.ok law_K0000145 none none = true := by
  decide +kernel

def fault_Outdated_1_0125 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0000145",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[從未成立之幽靈部會] 條文直接賦權予從未設立之「交通及建設部」（從未成立之組改草案部會（2010年組改藍圖擬由交通部改制，後擱置未設立，現仍為交通部））。" }
theorem fault_Outdated_1_0125_ok :
    fault_Outdated_1_0125.ok law_K0000145 none none = true := by
  decide +kernel

def fault_Outdated_1_0126 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0000145",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[從未成立之幽靈部會] 條文直接賦權予從未設立之「交通及建設部」（從未成立之組改草案部會（2010年組改藍圖擬由交通部改制，後擱置未設立，現仍為交通部））。" }
theorem fault_Outdated_1_0126_ok :
    fault_Outdated_1_0126.ok law_K0000145 none none = true := by
  decide +kernel

def fault_Outdated_1_0127 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0000145",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[從未成立之幽靈部會] 條文直接賦權予從未設立之「交通及建設部」（從未成立之組改草案部會（2010年組改藍圖擬由交通部改制，後擱置未設立，現仍為交通部））。" }
theorem fault_Outdated_1_0127_ok :
    fault_Outdated_1_0127.ok law_K0000145 none none = true := by
  decide +kernel

def fault_Outdated_1_0128 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0040001",
    srcArt := "63-1",
    srcLoc := some { artIdx := 75, artNo := "63-1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院消費者保護委員會」（現為：行政院消費者保護處（2012年1月1日改制併入行政院院本部））。" }
theorem fault_Outdated_1_0128_ok :
    fault_Outdated_1_0128.ok law_K0040001 none none = true := by
  decide +kernel

def fault_Outdated_1_0129 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0040012",
    srcArt := "82-1",
    srcLoc := some { artIdx := 112, artNo := "82-1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_1_0129_ok :
    fault_Outdated_1_0129.ok law_K0040012 none none = true := by
  decide +kernel

def fault_Outdated_1_0130 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0060001",
    srcArt := "26",
    srcLoc := some { artIdx := 26, artNo := "26" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院主計處」（現為：行政院主計總處（2012年2月6日改制））。" }
theorem fault_Outdated_1_0130_ok :
    fault_Outdated_1_0130.ok law_K0060001 none none = true := by
  decide +kernel

def fault_Outdated_1_0131 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0070001",
    srcArt := "27-1",
    srcLoc := some { artIdx := 27, artNo := "27-1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院海岸巡防署」（現為：海洋委員會海巡署（2018年4月28日改隸海洋委員會））。" }
theorem fault_Outdated_1_0131_ok :
    fault_Outdated_1_0131.ok law_K0070001 none none = true := by
  decide +kernel

def fault_Outdated_1_0132 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0090001",
    srcArt := "35",
    srcLoc := some { artIdx := 43, artNo := "35" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_1_0132_ok :
    fault_Outdated_1_0132.ok law_K0090001 none none = true := by
  decide +kernel

def fault_Outdated_1_0133 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0100003",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部中央氣象局」（現為：交通部中央氣象署（2023年9月15日升格改制））。" }
theorem fault_Outdated_1_0133_ok :
    fault_Outdated_1_0133.ok law_K0100003 none none = true := by
  decide +kernel

def fault_Outdated_1_0134 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "K0110001",
    srcArt := "70-1",
    srcLoc := some { artIdx := 74, artNo := "70-1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 15 年之法定截止期限：民國 100 年（西元 2011 年）前之作為義務。" }
theorem fault_Outdated_1_0134_ok :
    fault_Outdated_1_0134.ok law_K0110001 none none = true := by
  decide +kernel

def fault_Outdated_1_0135 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "L0000030",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院衛生署」（現為：衛生福利部（2013年7月23日升格改制））。" }
theorem fault_Outdated_1_0135_ok :
    fault_Outdated_1_0135.ok law_L0000030 none none = true := by
  decide +kernel

def fault_Outdated_1_0136 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "L0000030",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院衛生署」（現為：衛生福利部（2013年7月23日升格改制））。" }
theorem fault_Outdated_1_0136_ok :
    fault_Outdated_1_0136.ok law_L0000030 none none = true := by
  decide +kernel

def fault_Outdated_1_0137 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "L0020001",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 15 年之法定截止期限：民國 100 年（西元 2011 年）前之作為義務。" }
theorem fault_Outdated_1_0137_ok :
    fault_Outdated_1_0137.ok law_L0020001 none none = true := by
  decide +kernel

def fault_Outdated_1_0138 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "L0020024",
    srcArt := "1-1",
    srcLoc := some { artIdx := 1, artNo := "1-1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院衛生署」（現為：衛生福利部（2013年7月23日升格改制））。" }
theorem fault_Outdated_1_0138_ok :
    fault_Outdated_1_0138.ok law_L0020024 none none = true := by
  decide +kernel

def fault_Outdated_1_0139 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "L0020045",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院衛生署」（現為：衛生福利部（2013年7月23日升格改制））。" }
theorem fault_Outdated_1_0139_ok :
    fault_Outdated_1_0139.ok law_L0020045 none none = true := by
  decide +kernel

def fault_Outdated_1_0140 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "L0020066",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院衛生署」（現為：衛生福利部（2013年7月23日升格改制））。" }
theorem fault_Outdated_1_0140_ok :
    fault_Outdated_1_0140.ok law_L0020066 none none = true := by
  decide +kernel

def fault_Outdated_1_0141 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "L0020089",
    srcArt := "18",
    srcLoc := some { artIdx := 17, artNo := "18" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院原子能委員會」（現為：核能安全委員會（2023年9月27日改制））。" }
theorem fault_Outdated_1_0141_ok :
    fault_Outdated_1_0141.ok law_L0020089 none none = true := by
  decide +kernel

def fault_Outdated_1_0142 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "L0020150",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院衛生署」（現為：衛生福利部（2013年7月23日升格改制））。" }
theorem fault_Outdated_1_0142_ok :
    fault_Outdated_1_0142.ok law_L0020150 none none = true := by
  decide +kernel

def fault_Outdated_1_0143 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "L0060001",
    srcArt := "27",
    srcLoc := some { artIdx := 26, artNo := "27" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院國軍退除役官兵輔導委員會」（現為：國軍退除役官兵輔導委員會（2013年11月1日更名改制））。" }
theorem fault_Outdated_1_0143_ok :
    fault_Outdated_1_0143.ok law_L0060001 none none = true := by
  decide +kernel

def fault_Outdated_1_0144 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "L0060001",
    srcArt := "75",
    srcLoc := some { artIdx := 74, artNo := "75" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院公平交易委員會」（現為：公平交易委員會（2012年2月6日改制為獨立機關並去行政院銜））。" }
theorem fault_Outdated_1_0144_ok :
    fault_Outdated_1_0144.ok law_L0060001 none none = true := by
  decide +kernel

def fault_Outdated_1_0145 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "L0070001",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 全法未改採「新臺幣」，現行罰則仍以舊幣「元」（銀元）計罰（處一萬元以上三萬元以下罰鍰），實務須依《現行法規所定貨幣單位折算新臺幣條例》以 1 比 3 折算為新臺幣。" }
theorem fault_Outdated_1_0145_ok :
    fault_Outdated_1_0145.ok law_L0070001 none none = true := by
  decide +kernel

def fault_Outdated_1_0146 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "L0070001",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院衛生署」（現為：衛生福利部（2013年7月23日升格改制））。" }
theorem fault_Outdated_1_0146_ok :
    fault_Outdated_1_0146.ok law_L0070001 none none = true := by
  decide +kernel

def fault_Outdated_1_0147 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "L0070039",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 6 年之法定截止期限：民國 109 年（西元 2020 年）前之作為義務。" }
theorem fault_Outdated_1_0147_ok :
    fault_Outdated_1_0147.ok law_L0070039 none none = true := by
  decide +kernel

def fault_Outdated_1_0148 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0000001",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省（市）政府」（現為：直轄市及縣（市）政府（1998年精省、2018–2019年兩省政府均已去任務化））。" }
theorem fault_Outdated_1_0148_ok :
    fault_Outdated_1_0148.ok law_M0000001 none none = true := by
  decide +kernel

def fault_Outdated_1_0149 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0000001",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省（市）政府」（現為：直轄市及縣（市）政府（1998年精省、2018–2019年兩省政府均已去任務化））。" }
theorem fault_Outdated_1_0149_ok :
    fault_Outdated_1_0149.ok law_M0000001 none none = true := by
  decide +kernel

def fault_Outdated_1_0150 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0000004",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0150_ok :
    fault_Outdated_1_0150.ok law_M0000004 none none = true := by
  decide +kernel

def fault_Outdated_1_0151 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0000004",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0151_ok :
    fault_Outdated_1_0151.ok law_M0000004 none none = true := by
  decide +kernel

def fault_Outdated_1_0152 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0000004",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0152_ok :
    fault_Outdated_1_0152.ok law_M0000004 none none = true := by
  decide +kernel

def fault_Outdated_1_0153 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0000004",
    srcArt := "14",
    srcLoc := some { artIdx := 13, artNo := "14" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0153_ok :
    fault_Outdated_1_0153.ok law_M0000004 none none = true := by
  decide +kernel

def fault_Outdated_1_0154 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0000004",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0154_ok :
    fault_Outdated_1_0154.ok law_M0000004 none none = true := by
  decide +kernel

def fault_Outdated_1_0155 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0000006",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0155_ok :
    fault_Outdated_1_0155.ok law_M0000006 none none = true := by
  decide +kernel

def fault_Outdated_1_0156 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0000006",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0156_ok :
    fault_Outdated_1_0156.ok law_M0000006 none none = true := by
  decide +kernel

def fault_Outdated_1_0157 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0000006",
    srcArt := "13",
    srcLoc := some { artIdx := 12, artNo := "13" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0157_ok :
    fault_Outdated_1_0157.ok law_M0000006 none none = true := by
  decide +kernel

def fault_Outdated_1_0158 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0000006",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0158_ok :
    fault_Outdated_1_0158.ok law_M0000006 none none = true := by
  decide +kernel

def fault_Outdated_1_0159 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0000007",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0159_ok :
    fault_Outdated_1_0159.ok law_M0000007 none none = true := by
  decide +kernel

def fault_Outdated_1_0160 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0000007",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0160_ok :
    fault_Outdated_1_0160.ok law_M0000007 none none = true := by
  decide +kernel

def fault_Outdated_1_0161 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0000007",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0161_ok :
    fault_Outdated_1_0161.ok law_M0000007 none none = true := by
  decide +kernel

def fault_Outdated_1_0162 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0000012",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0162_ok :
    fault_Outdated_1_0162.ok law_M0000012 none none = true := by
  decide +kernel

def fault_Outdated_1_0163 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0000012",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0163_ok :
    fault_Outdated_1_0163.ok law_M0000012 none none = true := by
  decide +kernel

def fault_Outdated_1_0164 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0000012",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0164_ok :
    fault_Outdated_1_0164.ok law_M0000012 none none = true := by
  decide +kernel

def fault_Outdated_1_0165 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0000012",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0165_ok :
    fault_Outdated_1_0165.ok law_M0000012 none none = true := by
  decide +kernel

def fault_Outdated_1_0166 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0000013",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0166_ok :
    fault_Outdated_1_0166.ok law_M0000013 none none = true := by
  decide +kernel

def fault_Outdated_1_0167 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0000013",
    srcArt := "13",
    srcLoc := some { artIdx := 12, artNo := "13" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0167_ok :
    fault_Outdated_1_0167.ok law_M0000013 none none = true := by
  decide +kernel

def fault_Outdated_1_0168 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0000013",
    srcArt := "14",
    srcLoc := some { artIdx := 13, artNo := "14" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0168_ok :
    fault_Outdated_1_0168.ok law_M0000013 none none = true := by
  decide +kernel

def fault_Outdated_1_0169 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0000013",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0169_ok :
    fault_Outdated_1_0169.ok law_M0000013 none none = true := by
  decide +kernel

def fault_Outdated_1_0170 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0000014",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0170_ok :
    fault_Outdated_1_0170.ok law_M0000014 none none = true := by
  decide +kernel

def fault_Outdated_1_0171 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0000014",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0171_ok :
    fault_Outdated_1_0171.ok law_M0000014 none none = true := by
  decide +kernel

def fault_Outdated_1_0172 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0000014",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0172_ok :
    fault_Outdated_1_0172.ok law_M0000014 none none = true := by
  decide +kernel

def fault_Outdated_1_0173 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0000036",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0173_ok :
    fault_Outdated_1_0173.ok law_M0000036 none none = true := by
  decide +kernel

def fault_Outdated_1_0174 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0000037",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0174_ok :
    fault_Outdated_1_0174.ok law_M0000037 none none = true := by
  decide +kernel

def fault_Outdated_1_0175 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0030024",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0175_ok :
    fault_Outdated_1_0175.ok law_M0030024 none none = true := by
  decide +kernel

def fault_Outdated_1_0176 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0030024",
    srcArt := "30",
    srcLoc := some { artIdx := 29, artNo := "30" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院公平交易委員會」（現為：公平交易委員會（2012年2月6日改制為獨立機關並去行政院銜））。" }
theorem fault_Outdated_1_0176_ok :
    fault_Outdated_1_0176.ok law_M0030024 none none = true := by
  decide +kernel

def fault_Outdated_1_0177 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0030037",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0177_ok :
    fault_Outdated_1_0177.ok law_M0030037 none none = true := by
  decide +kernel

def fault_Outdated_1_0178 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0030039",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0178_ok :
    fault_Outdated_1_0178.ok law_M0030039 none none = true := by
  decide +kernel

def fault_Outdated_1_0179 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0030070",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0179_ok :
    fault_Outdated_1_0179.ok law_M0030070 none none = true := by
  decide +kernel

def fault_Outdated_1_0180 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0030093",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0180_ok :
    fault_Outdated_1_0180.ok law_M0030093 none none = true := by
  decide +kernel

def fault_Outdated_1_0181 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0040001",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0181_ok :
    fault_Outdated_1_0181.ok law_M0040001 none none = true := by
  decide +kernel

def fault_Outdated_1_0182 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0050001",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0182_ok :
    fault_Outdated_1_0182.ok law_M0050001 none none = true := by
  decide +kernel

def fault_Outdated_1_0183 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0050001",
    srcArt := "39-1",
    srcLoc := some { artIdx := 41, artNo := "39-1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院海岸巡防署」（現為：海洋委員會海巡署（2018年4月28日改隸海洋委員會））。" }
theorem fault_Outdated_1_0183_ok :
    fault_Outdated_1_0183.ok law_M0050001 none none = true := by
  decide +kernel

def fault_Outdated_1_0184 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0050010",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0184_ok :
    fault_Outdated_1_0184.ok law_M0050010 none none = true := by
  decide +kernel

def fault_Outdated_1_0185 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0050026",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0185_ok :
    fault_Outdated_1_0185.ok law_M0050026 none none = true := by
  decide +kernel

def fault_Outdated_1_0186 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0050037",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0186_ok :
    fault_Outdated_1_0186.ok law_M0050037 none none = true := by
  decide +kernel

def fault_Outdated_1_0187 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0060001",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0187_ok :
    fault_Outdated_1_0187.ok law_M0060001 none none = true := by
  decide +kernel

def fault_Outdated_1_0188 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0060023",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0188_ok :
    fault_Outdated_1_0188.ok law_M0060023 none none = true := by
  decide +kernel

def fault_Outdated_1_0189 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0060027",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0189_ok :
    fault_Outdated_1_0189.ok law_M0060027 none none = true := by
  decide +kernel

def fault_Outdated_1_0190 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0060072",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0190_ok :
    fault_Outdated_1_0190.ok law_M0060072 none none = true := by
  decide +kernel

def fault_Outdated_1_0191 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0070013",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0191_ok :
    fault_Outdated_1_0191.ok law_M0070013 none none = true := by
  decide +kernel

def fault_Outdated_1_0192 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0090001",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0192_ok :
    fault_Outdated_1_0192.ok law_M0090001 none none = true := by
  decide +kernel

def fault_Outdated_1_0193 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0090015",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0193_ok :
    fault_Outdated_1_0193.ok law_M0090015 none none = true := by
  decide +kernel

def fault_Outdated_1_0194 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0090039",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0194_ok :
    fault_Outdated_1_0194.ok law_M0090039 none none = true := by
  decide +kernel

def fault_Outdated_1_0195 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0100001",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0195_ok :
    fault_Outdated_1_0195.ok law_M0100001 none none = true := by
  decide +kernel

def fault_Outdated_1_0196 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0100016",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0196_ok :
    fault_Outdated_1_0196.ok law_M0100016 none none = true := by
  decide +kernel

def fault_Outdated_1_0197 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0110017",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0197_ok :
    fault_Outdated_1_0197.ok law_M0110017 none none = true := by
  decide +kernel

def fault_Outdated_1_0198 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0130001",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0198_ok :
    fault_Outdated_1_0198.ok law_M0130001 none none = true := by
  decide +kernel

def fault_Outdated_1_0199 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0130003",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0199_ok :
    fault_Outdated_1_0199.ok law_M0130003 none none = true := by
  decide +kernel

def fault_Outdated_1_0200 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0130015",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0200_ok :
    fault_Outdated_1_0200.ok law_M0130015 none none = true := by
  decide +kernel

def fault_Outdated_1_0201 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0140001",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0201_ok :
    fault_Outdated_1_0201.ok law_M0140001 none none = true := by
  decide +kernel

def fault_Outdated_1_0202 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0140012",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0202_ok :
    fault_Outdated_1_0202.ok law_M0140012 none none = true := by
  decide +kernel

def fault_Outdated_1_0203 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0140012",
    srcArt := "20",
    srcLoc := some { artIdx := 19, artNo := "20" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_1_0203_ok :
    fault_Outdated_1_0203.ok law_M0140012 none none = true := by
  decide +kernel

def fault_Outdated_1_0204 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "N0020006",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院人事行政局」（現為：行政院人事行政總處（2012年2月6日改制））。" }
theorem fault_Outdated_1_0204_ok :
    fault_Outdated_1_0204.ok law_N0020006 none none = true := by
  decide +kernel

def fault_Outdated_1_0205 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "N0060041",
    srcArt := "14",
    srcLoc := some { artIdx := 13, artNo := "14" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院衛生署」（現為：衛生福利部（2013年7月23日升格改制））。" }
theorem fault_Outdated_1_0205_ok :
    fault_Outdated_1_0205.ok law_N0060041 none none = true := by
  decide +kernel

def fault_Outdated_1_0206 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "N0060041",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2014 年裁撤／改制之「行政院勞工委員會」（現為：勞動部（2014年2月17日升格改制））。" }
theorem fault_Outdated_1_0206_ok :
    fault_Outdated_1_0206.ok law_N0060041 none none = true := by
  decide +kernel

def fault_Outdated_1_0207 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "N0060041",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[歷史／過渡／更名銜接條款] 條文仍出現已於 2014 年裁撤／改制之「行政院勞工委員會」（現為：勞動部（2014年2月17日升格改制））。" }
theorem fault_Outdated_1_0207_ok :
    fault_Outdated_1_0207.ok law_N0060041 none none = true := by
  decide +kernel

def fault_Outdated_1_0208 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0000001",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_1_0208_ok :
    fault_Outdated_1_0208.ok law_O0000001 none none = true := by
  decide +kernel

def fault_Outdated_1_0209 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0000001",
    srcArt := "17-2",
    srcLoc := some { artIdx := 18, artNo := "17-2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_1_0209_ok :
    fault_Outdated_1_0209.ok law_O0000001 none none = true := by
  decide +kernel

def fault_Outdated_1_0210 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0000004",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_1_0210_ok :
    fault_Outdated_1_0210.ok law_O0000004 none none = true := by
  decide +kernel

def fault_Outdated_1_0211 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0000004",
    srcArt := "12",
    srcLoc := some { artIdx := 12, artNo := "12" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_1_0211_ok :
    fault_Outdated_1_0211.ok law_O0000004 none none = true := by
  decide +kernel

def fault_Outdated_1_0212 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0000004",
    srcArt := "13",
    srcLoc := some { artIdx := 13, artNo := "13" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_1_0212_ok :
    fault_Outdated_1_0212.ok law_O0000004 none none = true := by
  decide +kernel

def fault_Outdated_1_0213 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0000004",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_1_0213_ok :
    fault_Outdated_1_0213.ok law_O0000004 none none = true := by
  decide +kernel

def fault_Outdated_1_0214 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0000004",
    srcArt := "9",
    srcLoc := some { artIdx := 9, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_1_0214_ok :
    fault_Outdated_1_0214.ok law_O0000004 none none = true := by
  decide +kernel

def fault_Outdated_1_0215 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0000005",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_1_0215_ok :
    fault_Outdated_1_0215.ok law_O0000005 none none = true := by
  decide +kernel

def fault_Outdated_1_0216 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0000005",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_1_0216_ok :
    fault_Outdated_1_0216.ok law_O0000005 none none = true := by
  decide +kernel

def fault_Outdated_1_0217 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0000005",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_1_0217_ok :
    fault_Outdated_1_0217.ok law_O0000005 none none = true := by
  decide +kernel

def fault_Outdated_1_0218 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0000005",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_1_0218_ok :
    fault_Outdated_1_0218.ok law_O0000005 none none = true := by
  decide +kernel

def fault_Outdated_1_0219 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0000018",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_1_0219_ok :
    fault_Outdated_1_0219.ok law_O0000018 none none = true := by
  decide +kernel

def fault_Outdated_1_0220 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0020001",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_1_0220_ok :
    fault_Outdated_1_0220.ok law_O0020001 none none = true := by
  decide +kernel

def fault_Outdated_1_0221 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0020001",
    srcArt := "83",
    srcLoc := some { artIdx := 82, artNo := "83" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_1_0221_ok :
    fault_Outdated_1_0221.ok law_O0020001 none none = true := by
  decide +kernel

def fault_Outdated_1_0222 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0020098",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_1_0222_ok :
    fault_Outdated_1_0222.ok law_O0020098 none none = true := by
  decide +kernel

def fault_Outdated_1_0223 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0020098",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_1_0223_ok :
    fault_Outdated_1_0223.ok law_O0020098 none none = true := by
  decide +kernel

def fault_Outdated_1_0224 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0020098",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0224_ok :
    fault_Outdated_1_0224.ok law_O0020098 none none = true := by
  decide +kernel

def fault_Outdated_1_0225 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0040001",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_1_0225_ok :
    fault_Outdated_1_0225.ok law_O0040001 none none = true := by
  decide +kernel

def fault_Outdated_1_0226 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0040001",
    srcArt := "64",
    srcLoc := some { artIdx := 69, artNo := "64" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_1_0226_ok :
    fault_Outdated_1_0226.ok law_O0040001 none none = true := by
  decide +kernel

def fault_Outdated_1_0227 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0040010",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_1_0227_ok :
    fault_Outdated_1_0227.ok law_O0040010 none none = true := by
  decide +kernel

def fault_Outdated_1_0228 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0040010",
    srcArt := "26",
    srcLoc := some { artIdx := 32, artNo := "26" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_1_0228_ok :
    fault_Outdated_1_0228.ok law_O0040010 none none = true := by
  decide +kernel

def fault_Outdated_1_0229 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0060001",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_1_0229_ok :
    fault_Outdated_1_0229.ok law_O0060001 none none = true := by
  decide +kernel

def fault_Outdated_1_0230 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0060012",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_1_0230_ok :
    fault_Outdated_1_0230.ok law_O0060012 none none = true := by
  decide +kernel

def fault_Outdated_1_0231 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0060012",
    srcArt := "65",
    srcLoc := some { artIdx := 64, artNo := "65" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_1_0231_ok :
    fault_Outdated_1_0231.ok law_O0060012 none none = true := by
  decide +kernel

def fault_Outdated_1_0232 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0080001",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_1_0232_ok :
    fault_Outdated_1_0232.ok law_O0080001 none none = true := by
  decide +kernel

def fault_Outdated_1_0233 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0080001",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_1_0233_ok :
    fault_Outdated_1_0233.ok law_O0080001 none none = true := by
  decide +kernel

def fault_Outdated_1_0234 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0080001",
    srcArt := "46",
    srcLoc := some { artIdx := 45, artNo := "46" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_1_0234_ok :
    fault_Outdated_1_0234.ok law_O0080001 none none = true := by
  decide +kernel

def fault_Outdated_1_0235 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0080001",
    srcArt := "46",
    srcLoc := some { artIdx := 45, artNo := "46" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院新聞局」（現為：2012年5月20日裁撤（業務移交文化部、外交部、NCC及行政院新聞傳播處））。" }
theorem fault_Outdated_1_0235_ok :
    fault_Outdated_1_0235.ok law_O0080001 none none = true := by
  decide +kernel

def fault_Outdated_1_0236 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0080001",
    srcArt := "46",
    srcLoc := some { artIdx := 45, artNo := "46" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院衛生署」（現為：衛生福利部（2013年7月23日升格改制））。" }
theorem fault_Outdated_1_0236_ok :
    fault_Outdated_1_0236.ok law_O0080001 none none = true := by
  decide +kernel

def fault_Outdated_1_0237 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0080001",
    srcArt := "46",
    srcLoc := some { artIdx := 45, artNo := "46" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_1_0237_ok :
    fault_Outdated_1_0237.ok law_O0080001 none none = true := by
  decide +kernel

def fault_Outdated_1_0238 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0080001",
    srcArt := "46",
    srcLoc := some { artIdx := 45, artNo := "46" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2014 年裁撤／改制之「行政院勞工委員會」（現為：勞動部（2014年2月17日升格改制））。" }
theorem fault_Outdated_1_0238_ok :
    fault_Outdated_1_0238.ok law_O0080001 none none = true := by
  decide +kernel

def fault_Outdated_1_0239 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0080001",
    srcArt := "47",
    srcLoc := some { artIdx := 46, artNo := "47" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_1_0239_ok :
    fault_Outdated_1_0239.ok law_O0080001 none none = true := by
  decide +kernel

def fault_Outdated_1_0240 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0080001",
    srcArt := "48",
    srcLoc := some { artIdx := 47, artNo := "48" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_1_0240_ok :
    fault_Outdated_1_0240.ok law_O0080001 none none = true := by
  decide +kernel

def fault_Outdated_1_0241 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0080001",
    srcArt := "50",
    srcLoc := some { artIdx := 49, artNo := "50" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_1_0241_ok :
    fault_Outdated_1_0241.ok law_O0080001 none none = true := by
  decide +kernel

def fault_Outdated_1_0242 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0080001",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_1_0242_ok :
    fault_Outdated_1_0242.ok law_O0080001 none none = true := by
  decide +kernel

def fault_Outdated_1_0243 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0080001",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_1_0243_ok :
    fault_Outdated_1_0243.ok law_O0080001 none none = true := by
  decide +kernel

def fault_Outdated_1_0244 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0090001",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_1_0244_ok :
    fault_Outdated_1_0244.ok law_O0090001 none none = true := by
  decide +kernel

def fault_Outdated_1_0245 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0090001",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_1_0245_ok :
    fault_Outdated_1_0245.ok law_O0090001 none none = true := by
  decide +kernel

def fault_Outdated_1_0246 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0110001",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_1_0246_ok :
    fault_Outdated_1_0246.ok law_O0110001 none none = true := by
  decide +kernel

def fault_Outdated_1_0247 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0110001",
    srcArt := "46",
    srcLoc := some { artIdx := 45, artNo := "46" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_1_0247_ok :
    fault_Outdated_1_0247.ok law_O0110001 none none = true := by
  decide +kernel

def fault_Outdated_1_0248 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0120001",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[歷史／過渡／更名銜接條款] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_1_0248_ok :
    fault_Outdated_1_0248.ok law_O0120001 none none = true := by
  decide +kernel

def fault_Outdated_1_0249 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0120001",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_1_0249_ok :
    fault_Outdated_1_0249.ok law_O0120001 none none = true := by
  decide +kernel

def fault_Outdated_1_0250 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0120001",
    srcArt := "22",
    srcLoc := some { artIdx := 21, artNo := "22" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2022 年裁撤／改制之「科技部」（現為：國家科學及技術委員會（2022年7月27日改制））。" }
theorem fault_Outdated_1_0250_ok :
    fault_Outdated_1_0250.ok law_O0120001 none none = true := by
  decide +kernel

end TwLaw.Generated.Faults
