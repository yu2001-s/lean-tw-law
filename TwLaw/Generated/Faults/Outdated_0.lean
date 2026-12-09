import TwLaw.Kernel.Basic
import TwLaw.Kernel.Index
import TwLaw.Kernel.Fault
import TwLaw.Generated.Laws.PrefixA_0
import TwLaw.Generated.Laws.PrefixA_1
import TwLaw.Generated.Laws.PrefixA_2
import TwLaw.Generated.Laws.PrefixA_3
import TwLaw.Generated.Laws.PrefixB_0
import TwLaw.Generated.Laws.PrefixC_0
import TwLaw.Generated.Laws.PrefixD_0
import TwLaw.Generated.Laws.PrefixD_1
import TwLaw.Generated.Laws.PrefixD_2
import TwLaw.Generated.Laws.PrefixD_3
import TwLaw.Generated.Laws.PrefixD_4
import TwLaw.Generated.Laws.PrefixD_5
import TwLaw.Generated.Laws.PrefixD_6
import TwLaw.Generated.Laws.PrefixE
import TwLaw.Generated.Laws.PrefixF_0
import TwLaw.Generated.Laws.PrefixF_1
import TwLaw.Generated.Laws.PrefixG_0
import TwLaw.Generated.Laws.PrefixG_1
import TwLaw.Generated.Laws.PrefixN_0

/-! Kernel-proved fault certificates: Outdated_0 (250 faults). -/

namespace TwLaw.Generated.Faults
open TwLaw.Generated.Laws

def fault_Outdated_0_0001 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "A0000001",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 條文仍規定「三民主義」作為立國／勳章／社團規範準則。" }
theorem fault_Outdated_0_0001_ok :
    fault_Outdated_0_0001.ok law_A0000001 none none = true := by
  decide +kernel

def fault_Outdated_0_0002 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0000001",
    srcArt := "100",
    srcLoc := some { artIdx := 99, artNo := "100" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[憲法本文（已由增修條文凍結／停止適用）] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_0_0002_ok :
    fault_Outdated_0_0002.ok law_A0000001 none none = true := by
  decide +kernel

def fault_Outdated_0_0003 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0000001",
    srcArt := "113",
    srcLoc := some { artIdx := 112, artNo := "113" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[憲法本文（已由增修條文凍結／停止適用）] 條文仍出現已於 1998 年裁撤／改制之「省議會」（現為：1998年精省廢止）。" }
theorem fault_Outdated_0_0003_ok :
    fault_Outdated_0_0003.ok law_A0000001 none none = true := by
  decide +kernel

def fault_Outdated_0_0004 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0000001",
    srcArt := "113",
    srcLoc := some { artIdx := 112, artNo := "113" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省政府」（現為：1998年精省虛級化，臺灣省政府（2018）及福建省政府（2019）均已去任務化）。" }
theorem fault_Outdated_0_0004_ok :
    fault_Outdated_0_0004.ok law_A0000001 none none = true := by
  decide +kernel

def fault_Outdated_0_0005 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0000001",
    srcArt := "174",
    srcLoc := some { artIdx := 173, artNo := "174" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[憲法本文（已由增修條文凍結／停止適用）] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_0_0005_ok :
    fault_Outdated_0_0005.ok law_A0000001 none none = true := by
  decide +kernel

def fault_Outdated_0_0006 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0000001",
    srcArt := "174",
    srcLoc := some { artIdx := 173, artNo := "174" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[憲法本文（已由增修條文凍結／停止適用）] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_0_0006_ok :
    fault_Outdated_0_0006.ok law_A0000001 none none = true := by
  decide +kernel

def fault_Outdated_0_0007 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0000001",
    srcArt := "175",
    srcLoc := some { artIdx := 174, artNo := "175" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[憲法本文（已由增修條文凍結／停止適用）] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_0_0007_ok :
    fault_Outdated_0_0007.ok law_A0000001 none none = true := by
  decide +kernel

def fault_Outdated_0_0008 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0000001",
    srcArt := "25",
    srcLoc := some { artIdx := 24, artNo := "25" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_0_0008_ok :
    fault_Outdated_0_0008.ok law_A0000001 none none = true := by
  decide +kernel

def fault_Outdated_0_0009 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0000001",
    srcArt := "26",
    srcLoc := some { artIdx := 25, artNo := "26" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_0_0009_ok :
    fault_Outdated_0_0009.ok law_A0000001 none none = true := by
  decide +kernel

def fault_Outdated_0_0010 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0000001",
    srcArt := "27",
    srcLoc := some { artIdx := 26, artNo := "27" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[憲法本文（已由增修條文凍結／停止適用）] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_0_0010_ok :
    fault_Outdated_0_0010.ok law_A0000001 none none = true := by
  decide +kernel

def fault_Outdated_0_0011 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0000001",
    srcArt := "28",
    srcLoc := some { artIdx := 27, artNo := "28" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_0_0011_ok :
    fault_Outdated_0_0011.ok law_A0000001 none none = true := by
  decide +kernel

def fault_Outdated_0_0012 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0000001",
    srcArt := "28",
    srcLoc := some { artIdx := 27, artNo := "28" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_0_0012_ok :
    fault_Outdated_0_0012.ok law_A0000001 none none = true := by
  decide +kernel

def fault_Outdated_0_0013 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0000001",
    srcArt := "29",
    srcLoc := some { artIdx := 28, artNo := "29" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[憲法本文（已由增修條文凍結／停止適用）] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_0_0013_ok :
    fault_Outdated_0_0013.ok law_A0000001 none none = true := by
  decide +kernel

def fault_Outdated_0_0014 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0000001",
    srcArt := "30",
    srcLoc := some { artIdx := 29, artNo := "30" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[憲法本文（已由增修條文凍結／停止適用）] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_0_0014_ok :
    fault_Outdated_0_0014.ok law_A0000001 none none = true := by
  decide +kernel

def fault_Outdated_0_0015 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0000001",
    srcArt := "30",
    srcLoc := some { artIdx := 29, artNo := "30" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[憲法本文（已由增修條文凍結／停止適用）] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_0_0015_ok :
    fault_Outdated_0_0015.ok law_A0000001 none none = true := by
  decide +kernel

def fault_Outdated_0_0016 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0000001",
    srcArt := "31",
    srcLoc := some { artIdx := 30, artNo := "31" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_0_0016_ok :
    fault_Outdated_0_0016.ok law_A0000001 none none = true := by
  decide +kernel

def fault_Outdated_0_0017 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0000001",
    srcArt := "32",
    srcLoc := some { artIdx := 31, artNo := "32" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[憲法本文（已由增修條文凍結／停止適用）] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_0_0017_ok :
    fault_Outdated_0_0017.ok law_A0000001 none none = true := by
  decide +kernel

def fault_Outdated_0_0018 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0000001",
    srcArt := "33",
    srcLoc := some { artIdx := 32, artNo := "33" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[憲法本文（已由增修條文凍結／停止適用）] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_0_0018_ok :
    fault_Outdated_0_0018.ok law_A0000001 none none = true := by
  decide +kernel

def fault_Outdated_0_0019 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0000001",
    srcArt := "33",
    srcLoc := some { artIdx := 32, artNo := "33" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[憲法本文（已由增修條文凍結／停止適用）] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_0_0019_ok :
    fault_Outdated_0_0019.ok law_A0000001 none none = true := by
  decide +kernel

def fault_Outdated_0_0020 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0000001",
    srcArt := "34",
    srcLoc := some { artIdx := 33, artNo := "34" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[憲法本文（已由增修條文凍結／停止適用）] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_0_0020_ok :
    fault_Outdated_0_0020.ok law_A0000001 none none = true := by
  decide +kernel

def fault_Outdated_0_0021 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0000001",
    srcArt := "34",
    srcLoc := some { artIdx := 33, artNo := "34" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[憲法本文（已由增修條文凍結／停止適用）] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_0_0021_ok :
    fault_Outdated_0_0021.ok law_A0000001 none none = true := by
  decide +kernel

def fault_Outdated_0_0022 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "A0000001",
    srcArt := "39",
    srcLoc := some { artIdx := 38, artNo := "39" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 條文涉及「戒嚴」制度或戒嚴令（臺灣本島1987年解嚴、金馬1992年解嚴）。" }
theorem fault_Outdated_0_0022_ok :
    fault_Outdated_0_0022.ok law_A0000001 none none = true := by
  decide +kernel

def fault_Outdated_0_0023 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0000001",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[憲法本文（已由增修條文凍結／停止適用）] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_0_0023_ok :
    fault_Outdated_0_0023.ok law_A0000001 none none = true := by
  decide +kernel

def fault_Outdated_0_0024 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0000001",
    srcArt := "49",
    srcLoc := some { artIdx := 48, artNo := "49" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_0_0024_ok :
    fault_Outdated_0_0024.ok law_A0000001 none none = true := by
  decide +kernel

def fault_Outdated_0_0025 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "A0000001",
    srcArt := "58",
    srcLoc := some { artIdx := 57, artNo := "58" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 條文涉及「戒嚴」制度或戒嚴令（臺灣本島1987年解嚴、金馬1992年解嚴）。" }
theorem fault_Outdated_0_0025_ok :
    fault_Outdated_0_0025.ok law_A0000001 none none = true := by
  decide +kernel

def fault_Outdated_0_0026 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "A0000001",
    srcArt := "63",
    srcLoc := some { artIdx := 62, artNo := "63" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 條文涉及「戒嚴」制度或戒嚴令（臺灣本島1987年解嚴、金馬1992年解嚴）。" }
theorem fault_Outdated_0_0026_ok :
    fault_Outdated_0_0026.ok law_A0000001 none none = true := by
  decide +kernel

def fault_Outdated_0_0027 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "A0000002",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 條文涉及「戒嚴」制度或戒嚴令（臺灣本島1987年解嚴、金馬1992年解嚴）。" }
theorem fault_Outdated_0_0027_ok :
    fault_Outdated_0_0027.ok law_A0000002 none none = true := by
  decide +kernel

def fault_Outdated_0_0028 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0000002",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省政府」（現為：1998年精省虛級化，臺灣省政府（2018）及福建省政府（2019）均已去任務化）。" }
theorem fault_Outdated_0_0028_ok :
    fault_Outdated_0_0028.ok law_A0000002 none none = true := by
  decide +kernel

def fault_Outdated_0_0029 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0000002",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省諮議會」（現為：2018年去任務化）。" }
theorem fault_Outdated_0_0029_ok :
    fault_Outdated_0_0029.ok law_A0000002 none none = true := by
  decide +kernel

def fault_Outdated_0_0030 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0000002",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「臺灣省政府」（現為：去任務化，業務與預算歸零移交中央各部會（2018年7月1日））。" }
theorem fault_Outdated_0_0030_ok :
    fault_Outdated_0_0030.ok law_A0000002 none none = true := by
  decide +kernel

def fault_Outdated_0_0031 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0000003",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_0_0031_ok :
    fault_Outdated_0_0031.ok law_A0000003 none none = true := by
  decide +kernel

def fault_Outdated_0_0032 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "A0000003",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍賦權或提及1925–1948年行憲前之「國民政府」。" }
theorem fault_Outdated_0_0032_ok :
    fault_Outdated_0_0032.ok law_A0000003 none none = true := by
  decide +kernel

def fault_Outdated_0_0033 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0000003",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_0_0033_ok :
    fault_Outdated_0_0033.ok law_A0000003 none none = true := by
  decide +kernel

def fault_Outdated_0_0034 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "A0000003",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍賦權或提及1925–1948年行憲前之「國民政府」。" }
theorem fault_Outdated_0_0034_ok :
    fault_Outdated_0_0034.ok law_A0000003 none none = true := by
  decide +kernel

def fault_Outdated_0_0035 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0000003",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_0_0035_ok :
    fault_Outdated_0_0035.ok law_A0000003 none none = true := by
  decide +kernel

def fault_Outdated_0_0036 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0000003",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_0_0036_ok :
    fault_Outdated_0_0036.ok law_A0000003 none none = true := by
  decide +kernel

def fault_Outdated_0_0037 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "A0000003",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍賦權或提及1925–1948年行憲前之「國民政府」。" }
theorem fault_Outdated_0_0037_ok :
    fault_Outdated_0_0037.ok law_A0000003 none none = true := by
  decide +kernel

def fault_Outdated_0_0038 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0000003",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_0_0038_ok :
    fault_Outdated_0_0038.ok law_A0000003 none none = true := by
  decide +kernel

def fault_Outdated_0_0039 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0000003",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_0_0039_ok :
    fault_Outdated_0_0039.ok law_A0000003 none none = true := by
  decide +kernel

def fault_Outdated_0_0040 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "A0000003",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍賦權或提及1925–1948年行憲前之「國民政府」。" }
theorem fault_Outdated_0_0040_ok :
    fault_Outdated_0_0040.ok law_A0000003 none none = true := by
  decide +kernel

def fault_Outdated_0_0041 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0000003",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_0_0041_ok :
    fault_Outdated_0_0041.ok law_A0000003 none none = true := by
  decide +kernel

def fault_Outdated_0_0042 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0000003",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_0_0042_ok :
    fault_Outdated_0_0042.ok law_A0000003 none none = true := by
  decide +kernel

def fault_Outdated_0_0043 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0000003",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_0_0043_ok :
    fault_Outdated_0_0043.ok law_A0000003 none none = true := by
  decide +kernel

def fault_Outdated_0_0044 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0000003",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_0_0044_ok :
    fault_Outdated_0_0044.ok law_A0000003 none none = true := by
  decide +kernel

def fault_Outdated_0_0045 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "A0000004",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍賦權或提及1925–1948年行憲前之「國民政府」。" }
theorem fault_Outdated_0_0045_ok :
    fault_Outdated_0_0045.ok law_A0000004 none none = true := by
  decide +kernel

def fault_Outdated_0_0046 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "A0000015",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 條文涉及「戒嚴」制度或戒嚴令（臺灣本島1987年解嚴、金馬1992年解嚴）。" }
theorem fault_Outdated_0_0046_ok :
    fault_Outdated_0_0046.ok law_A0000015 none none = true := by
  decide +kernel

def fault_Outdated_0_0047 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "A0000015",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍殘留「動員戡亂」用語（動員戡亂時期已於1991年5月1日終止）。" }
theorem fault_Outdated_0_0047_ok :
    fault_Outdated_0_0047.ok law_A0000015 none none = true := by
  decide +kernel

def fault_Outdated_0_0048 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "A0000017",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍殘留「動員戡亂」用語（動員戡亂時期已於1991年5月1日終止）。" }
theorem fault_Outdated_0_0048_ok :
    fault_Outdated_0_0048.ok law_A0000017 none none = true := by
  decide +kernel

def fault_Outdated_0_0049 : Fault :=
  { kind := .heldUnconstitutional,
    srcLaw := "A0020058",
    srcArt := "15-1",
    srcLoc := some { artIdx := 16, artNo := "15-1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "【113年憲判字第9號（2024-10-25）｜部分／全部立即失效】國會職權修法案：總統國情報告即問即答、反質詢／藐視國會罰鍰、人事同意權審查期限與罰則、國會調查專案小組及聽證會強制處罰等條文違反權力分立與憲法正當程序，自2024年10月25日起立即失效；現行法條均尚未修正刪除！（全國法規資料庫最後修法日：202..." }
theorem fault_Outdated_0_0049_ok :
    fault_Outdated_0_0049.ok law_A0020058 none none = true := by
  decide +kernel

def fault_Outdated_0_0050 : Fault :=
  { kind := .heldUnconstitutional,
    srcLaw := "A0020058",
    srcArt := "15-2",
    srcLoc := some { artIdx := 17, artNo := "15-2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "【113年憲判字第9號（2024-10-25）｜部分／全部立即失效】國會職權修法案：總統國情報告即問即答、反質詢／藐視國會罰鍰、人事同意權審查期限與罰則、國會調查專案小組及聽證會強制處罰等條文違反權力分立與憲法正當程序，自2024年10月25日起立即失效；現行法條均尚未修正刪除！（全國法規資料庫最後修法日：202..." }
theorem fault_Outdated_0_0050_ok :
    fault_Outdated_0_0050.ok law_A0020058 none none = true := by
  decide +kernel

def fault_Outdated_0_0051 : Fault :=
  { kind := .heldUnconstitutional,
    srcLaw := "A0020058",
    srcArt := "15-4",
    srcLoc := some { artIdx := 19, artNo := "15-4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "【113年憲判字第9號（2024-10-25）｜部分／全部立即失效】國會職權修法案：總統國情報告即問即答、反質詢／藐視國會罰鍰、人事同意權審查期限與罰則、國會調查專案小組及聽證會強制處罰等條文違反權力分立與憲法正當程序，自2024年10月25日起立即失效；現行法條均尚未修正刪除！（全國法規資料庫最後修法日：202..." }
theorem fault_Outdated_0_0051_ok :
    fault_Outdated_0_0051.ok law_A0020058 none none = true := by
  decide +kernel

def fault_Outdated_0_0052 : Fault :=
  { kind := .heldUnconstitutional,
    srcLaw := "A0020058",
    srcArt := "25",
    srcLoc := some { artIdx := 30, artNo := "25" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "【113年憲判字第9號（2024-10-25）｜部分／全部立即失效】國會職權修法案：總統國情報告即問即答、反質詢／藐視國會罰鍰、人事同意權審查期限與罰則、國會調查專案小組及聽證會強制處罰等條文違反權力分立與憲法正當程序，自2024年10月25日起立即失效；現行法條均尚未修正刪除！（全國法規資料庫最後修法日：202..." }
theorem fault_Outdated_0_0052_ok :
    fault_Outdated_0_0052.ok law_A0020058 none none = true := by
  decide +kernel

def fault_Outdated_0_0053 : Fault :=
  { kind := .heldUnconstitutional,
    srcLaw := "A0020058",
    srcArt := "29-1",
    srcLoc := some { artIdx := 37, artNo := "29-1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "【113年憲判字第9號（2024-10-25）｜部分／全部立即失效】國會職權修法案：總統國情報告即問即答、反質詢／藐視國會罰鍰、人事同意權審查期限與罰則、國會調查專案小組及聽證會強制處罰等條文違反權力分立與憲法正當程序，自2024年10月25日起立即失效；現行法條均尚未修正刪除！（全國法規資料庫最後修法日：202..." }
theorem fault_Outdated_0_0053_ok :
    fault_Outdated_0_0053.ok law_A0020058 none none = true := by
  decide +kernel

def fault_Outdated_0_0054 : Fault :=
  { kind := .heldUnconstitutional,
    srcLaw := "A0020058",
    srcArt := "30",
    srcLoc := some { artIdx := 38, artNo := "30" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "【113年憲判字第9號（2024-10-25）｜部分／全部立即失效】國會職權修法案：總統國情報告即問即答、反質詢／藐視國會罰鍰、人事同意權審查期限與罰則、國會調查專案小組及聽證會強制處罰等條文違反權力分立與憲法正當程序，自2024年10月25日起立即失效；現行法條均尚未修正刪除！（全國法規資料庫最後修法日：202..." }
theorem fault_Outdated_0_0054_ok :
    fault_Outdated_0_0054.ok law_A0020058 none none = true := by
  decide +kernel

def fault_Outdated_0_0055 : Fault :=
  { kind := .heldUnconstitutional,
    srcLaw := "A0020058",
    srcArt := "30-1",
    srcLoc := some { artIdx := 39, artNo := "30-1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "【113年憲判字第9號（2024-10-25）｜部分／全部立即失效】國會職權修法案：總統國情報告即問即答、反質詢／藐視國會罰鍰、人事同意權審查期限與罰則、國會調查專案小組及聽證會強制處罰等條文違反權力分立與憲法正當程序，自2024年10月25日起立即失效；現行法條均尚未修正刪除！（全國法規資料庫最後修法日：202..." }
theorem fault_Outdated_0_0055_ok :
    fault_Outdated_0_0055.ok law_A0020058 none none = true := by
  decide +kernel

def fault_Outdated_0_0056 : Fault :=
  { kind := .heldUnconstitutional,
    srcLaw := "A0020058",
    srcArt := "45",
    srcLoc := some { artIdx := 55, artNo := "45" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "【113年憲判字第9號（2024-10-25）｜部分／全部立即失效】國會職權修法案：總統國情報告即問即答、反質詢／藐視國會罰鍰、人事同意權審查期限與罰則、國會調查專案小組及聽證會強制處罰等條文違反權力分立與憲法正當程序，自2024年10月25日起立即失效；現行法條均尚未修正刪除！（全國法規資料庫最後修法日：202..." }
theorem fault_Outdated_0_0056_ok :
    fault_Outdated_0_0056.ok law_A0020058 none none = true := by
  decide +kernel

def fault_Outdated_0_0057 : Fault :=
  { kind := .heldUnconstitutional,
    srcLaw := "A0020058",
    srcArt := "46-2",
    srcLoc := some { artIdx := 58, artNo := "46-2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "【113年憲判字第9號（2024-10-25）｜部分／全部立即失效】國會職權修法案：總統國情報告即問即答、反質詢／藐視國會罰鍰、人事同意權審查期限與罰則、國會調查專案小組及聽證會強制處罰等條文違反權力分立與憲法正當程序，自2024年10月25日起立即失效；現行法條均尚未修正刪除！（全國法規資料庫最後修法日：202..." }
theorem fault_Outdated_0_0057_ok :
    fault_Outdated_0_0057.ok law_A0020058 none none = true := by
  decide +kernel

def fault_Outdated_0_0058 : Fault :=
  { kind := .heldUnconstitutional,
    srcLaw := "A0020058",
    srcArt := "47",
    srcLoc := some { artIdx := 59, artNo := "47" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "【113年憲判字第9號（2024-10-25）｜部分／全部立即失效】國會職權修法案：總統國情報告即問即答、反質詢／藐視國會罰鍰、人事同意權審查期限與罰則、國會調查專案小組及聽證會強制處罰等條文違反權力分立與憲法正當程序，自2024年10月25日起立即失效；現行法條均尚未修正刪除！（全國法規資料庫最後修法日：202..." }
theorem fault_Outdated_0_0058_ok :
    fault_Outdated_0_0058.ok law_A0020058 none none = true := by
  decide +kernel

def fault_Outdated_0_0059 : Fault :=
  { kind := .heldUnconstitutional,
    srcLaw := "A0020058",
    srcArt := "48",
    srcLoc := some { artIdx := 60, artNo := "48" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "【113年憲判字第9號（2024-10-25）｜部分／全部立即失效】國會職權修法案：總統國情報告即問即答、反質詢／藐視國會罰鍰、人事同意權審查期限與罰則、國會調查專案小組及聽證會強制處罰等條文違反權力分立與憲法正當程序，自2024年10月25日起立即失效；現行法條均尚未修正刪除！（全國法規資料庫最後修法日：202..." }
theorem fault_Outdated_0_0059_ok :
    fault_Outdated_0_0059.ok law_A0020058 none none = true := by
  decide +kernel

def fault_Outdated_0_0060 : Fault :=
  { kind := .heldUnconstitutional,
    srcLaw := "A0020058",
    srcArt := "50-1",
    srcLoc := some { artIdx := 63, artNo := "50-1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "【113年憲判字第9號（2024-10-25）｜部分／全部立即失效】國會職權修法案：總統國情報告即問即答、反質詢／藐視國會罰鍰、人事同意權審查期限與罰則、國會調查專案小組及聽證會強制處罰等條文違反權力分立與憲法正當程序，自2024年10月25日起立即失效；現行法條均尚未修正刪除！（全國法規資料庫最後修法日：202..." }
theorem fault_Outdated_0_0060_ok :
    fault_Outdated_0_0060.ok law_A0020058 none none = true := by
  decide +kernel

def fault_Outdated_0_0061 : Fault :=
  { kind := .heldUnconstitutional,
    srcLaw := "A0020058",
    srcArt := "50-2",
    srcLoc := some { artIdx := 64, artNo := "50-2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "【113年憲判字第9號（2024-10-25）｜部分／全部立即失效】國會職權修法案：總統國情報告即問即答、反質詢／藐視國會罰鍰、人事同意權審查期限與罰則、國會調查專案小組及聽證會強制處罰等條文違反權力分立與憲法正當程序，自2024年10月25日起立即失效；現行法條均尚未修正刪除！（全國法規資料庫最後修法日：202..." }
theorem fault_Outdated_0_0061_ok :
    fault_Outdated_0_0061.ok law_A0020058 none none = true := by
  decide +kernel

def fault_Outdated_0_0062 : Fault :=
  { kind := .heldUnconstitutional,
    srcLaw := "A0020058",
    srcArt := "59-1",
    srcLoc := some { artIdx := 77, artNo := "59-1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "【113年憲判字第9號（2024-10-25）｜部分／全部立即失效】國會職權修法案：總統國情報告即問即答、反質詢／藐視國會罰鍰、人事同意權審查期限與罰則、國會調查專案小組及聽證會強制處罰等條文違反權力分立與憲法正當程序，自2024年10月25日起立即失效；現行法條均尚未修正刪除！（全國法規資料庫最後修法日：202..." }
theorem fault_Outdated_0_0062_ok :
    fault_Outdated_0_0062.ok law_A0020058 none none = true := by
  decide +kernel

def fault_Outdated_0_0063 : Fault :=
  { kind := .heldUnconstitutional,
    srcLaw := "A0020058",
    srcArt := "59-3",
    srcLoc := some { artIdx := 79, artNo := "59-3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "【113年憲判字第9號（2024-10-25）｜部分／全部立即失效】國會職權修法案：總統國情報告即問即答、反質詢／藐視國會罰鍰、人事同意權審查期限與罰則、國會調查專案小組及聽證會強制處罰等條文違反權力分立與憲法正當程序，自2024年10月25日起立即失效；現行法條均尚未修正刪除！（全國法規資料庫最後修法日：202..." }
theorem fault_Outdated_0_0063_ok :
    fault_Outdated_0_0063.ok law_A0020058 none none = true := by
  decide +kernel

def fault_Outdated_0_0064 : Fault :=
  { kind := .heldUnconstitutional,
    srcLaw := "A0020058",
    srcArt := "59-4",
    srcLoc := some { artIdx := 80, artNo := "59-4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "【113年憲判字第9號（2024-10-25）｜部分／全部立即失效】國會職權修法案：總統國情報告即問即答、反質詢／藐視國會罰鍰、人事同意權審查期限與罰則、國會調查專案小組及聽證會強制處罰等條文違反權力分立與憲法正當程序，自2024年10月25日起立即失效；現行法條均尚未修正刪除！（全國法規資料庫最後修法日：202..." }
theorem fault_Outdated_0_0064_ok :
    fault_Outdated_0_0064.ok law_A0020058 none none = true := by
  decide +kernel

def fault_Outdated_0_0065 : Fault :=
  { kind := .heldUnconstitutional,
    srcLaw := "A0020058",
    srcArt := "59-5",
    srcLoc := some { artIdx := 81, artNo := "59-5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "【113年憲判字第9號（2024-10-25）｜部分／全部立即失效】國會職權修法案：總統國情報告即問即答、反質詢／藐視國會罰鍰、人事同意權審查期限與罰則、國會調查專案小組及聽證會強制處罰等條文違反權力分立與憲法正當程序，自2024年10月25日起立即失效；現行法條均尚未修正刪除！（全國法規資料庫最後修法日：202..." }
theorem fault_Outdated_0_0065_ok :
    fault_Outdated_0_0065.ok law_A0020058 none none = true := by
  decide +kernel

def fault_Outdated_0_0066 : Fault :=
  { kind := .heldUnconstitutional,
    srcLaw := "A0030159",
    srcArt := "30",
    srcLoc := some { artIdx := 29, artNo := "30" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "【114年憲判字第1號（2025-12-19）｜立即失效】114年1月23日修正公布之第4條第3項、第30條第2項至第6項（提高大法官評議門檻至10人、違憲宣告9人）及第95條，因立法程序具明顯重大瑕疵且違反權力分立，自2025年12月19日公告之日起立即失效；現行條文仍載於法典中！（全國法規資料庫最後修法日：2..." }
theorem fault_Outdated_0_0066_ok :
    fault_Outdated_0_0066.ok law_A0030159 none none = true := by
  decide +kernel

def fault_Outdated_0_0067 : Fault :=
  { kind := .heldUnconstitutional,
    srcLaw := "A0030159",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "【114年憲判字第1號（2025-12-19）｜立即失效】114年1月23日修正公布之第4條第3項、第30條第2項至第6項（提高大法官評議門檻至10人、違憲宣告9人）及第95條，因立法程序具明顯重大瑕疵且違反權力分立，自2025年12月19日公告之日起立即失效；現行條文仍載於法典中！（全國法規資料庫最後修法日：2..." }
theorem fault_Outdated_0_0067_ok :
    fault_Outdated_0_0067.ok law_A0030159 none none = true := by
  decide +kernel

def fault_Outdated_0_0068 : Fault :=
  { kind := .heldUnconstitutional,
    srcLaw := "A0030159",
    srcArt := "95",
    srcLoc := some { artIdx := 94, artNo := "95" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "【114年憲判字第1號（2025-12-19）｜立即失效】114年1月23日修正公布之第4條第3項、第30條第2項至第6項（提高大法官評議門檻至10人、違憲宣告9人）及第95條，因立法程序具明顯重大瑕疵且違反權力分立，自2025年12月19日公告之日起立即失效；現行條文仍載於法典中！（全國法規資料庫最後修法日：2..." }
theorem fault_Outdated_0_0068_ok :
    fault_Outdated_0_0068.ok law_A0030159 none none = true := by
  decide +kernel

def fault_Outdated_0_0069 : Fault :=
  { kind := .heldUnconstitutional,
    srcLaw := "B0000001",
    srcArt := "1052",
    srcLoc := some { artIdx := 1217, artNo := "1052" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "【112年憲判字第4號（2023-03-24）｜定期修正（已於2025-03-24屆期）】第1052條第2項但書一律禁止唯一有責配偶請求裁判離婚，未區分長期分居等個案顯然過苛情形，違反憲法第22條婚姻自由，諭知2年內修法（已屆期仍未修正）。（全國法規資料庫最後修法日：20260817，條文原文至今未修正）" }
theorem fault_Outdated_0_0069_ok :
    fault_Outdated_0_0069.ok law_B0000001 none none = true := by
  decide +kernel

def fault_Outdated_0_0070 : Fault :=
  { kind := .heldUnconstitutional,
    srcLaw := "C0000001",
    srcArt := "140",
    srcLoc := some { artIdx := 153, artNo := "140" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "【113年憲判字第5號（2024-05-24）｜部分立即失效】第140條關於「對於其依法執行之職務公然侮辱」（侮辱職務罪）部分，違反憲法第11條言論自由，自2024年5月24日宣示之日起立即失效；現行刑法第140條仍保留原文字未修正！（全國法規資料庫最後修法日：20261120，條文原文至今未修正）" }
theorem fault_Outdated_0_0070_ok :
    fault_Outdated_0_0070.ok law_C0000001 none none = true := by
  decide +kernel

def fault_Outdated_0_0071 : Fault :=
  { kind := .heldUnconstitutional,
    srcLaw := "C0000001",
    srcArt := "141-1",
    srcLoc := some { artIdx := 155, artNo := "141-1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "【113年憲判字第9號（2024-10-25）｜立即失效】第141條之1「藐視國會罪」（公務員於立法院聽證或受質詢時虛偽陳述處1年以下有期徒刑、拘役或20萬元以下罰金），違反比例原則與權力分立，自2024年10月25日宣示之日起立即失效；現行刑法仍未刪除！（全國法規資料庫最後修法日：20261120，條文原文至今..." }
theorem fault_Outdated_0_0071_ok :
    fault_Outdated_0_0071.ok law_C0000001 none none = true := by
  decide +kernel

def fault_Outdated_0_0072 : Fault :=
  { kind := .heldUnconstitutional,
    srcLaw := "C0000001",
    srcArt := "47",
    srcLoc := some { artIdx := 54, artNo := "47" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "【釋字第775號（2019-02-22）｜定期修正（已於2021-02-22屆期）】第47條第1項累犯不分情節一律加重最低本刑至二分之一，於個案情輕法重時違反罪刑相當原則，諭知2年內修法；現行條文仍為「加重本刑至二分之一」未修正。（全國法規資料庫最後修法日：20261120，條文原文至今未修正）" }
theorem fault_Outdated_0_0072_ok :
    fault_Outdated_0_0072.ok law_C0000001 none none = true := by
  decide +kernel

def fault_Outdated_0_0073 : Fault :=
  { kind := .heldUnconstitutional,
    srcLaw := "C0000001",
    srcArt := "48",
    srcLoc := some { artIdx := 55, artNo := "48" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "【釋字第775號（2019-02-22）｜立即失效】第48條前段「裁判確定後，發覺為累犯者，依前條之規定更定其刑」違反一事不再理原則，自2019年2月22日起立即失效；歷經多次刑法修正迄今仍保留未刪除！（全國法規資料庫最後修法日：20261120，條文原文至今未修正）" }
theorem fault_Outdated_0_0073_ok :
    fault_Outdated_0_0073.ok law_C0000001 none none = true := by
  decide +kernel

def fault_Outdated_0_0074 : Fault :=
  { kind := .heldUnconstitutional,
    srcLaw := "C0000001",
    srcArt := "90",
    srcLoc := some { artIdx := 101, artNo := "90" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "【釋字第812號（2021-12-10）｜立即失效】第90條關於令入勞動場所「強制工作」之保安處分規定，違反比例原則與明顯區隔原則，自2021年12月10日公布之日起立即失效；現行刑法第90條仍未刪除！（全國法規資料庫最後修法日：20261120，條文原文至今未修正）" }
theorem fault_Outdated_0_0074_ok :
    fault_Outdated_0_0074.ok law_C0000001 none none = true := by
  decide +kernel

def fault_Outdated_0_0075 : Fault :=
  { kind := .heldUnconstitutional,
    srcLaw := "C0000008",
    srcArt := "4",
    srcLoc := some { artIdx := 5, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "【112年憲判字第13號（2023-08-11）｜定期修正（已於2025-08-11屆期）】第4條第1項前段販賣第一級毒品一律處死刑或無期徒刑，對情節極輕微之個案縱依刑法第59條減刑仍嫌情輕法重，違反罪刑相當原則，諭知2年內修法（已屆期未修正）。（全國法規資料庫最後修法日：20220504，條文原文至今未修正）" }
theorem fault_Outdated_0_0075_ok :
    fault_Outdated_0_0075.ok law_C0000008 none none = true := by
  decide +kernel

def fault_Outdated_0_0076 : Fault :=
  { kind := .heldUnconstitutional,
    srcLaw := "C0010001",
    srcArt := "122",
    srcLoc := some { artIdx := 154, artNo := "122" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "【112年憲判字第9號（2023-06-16）｜定期修正（已於2025-06-16屆期）】搜索律師事務所案：刑事訴訟法第122條第2項及第133條第1項未將律師與當事人間基於秘密自由溝通權所生文件資料排除於搜索扣押之外，諭知2年內修法（已屆期仍未修正）。（全國法規資料庫最後修法日：20260513，條文原文至今未修正）" }
theorem fault_Outdated_0_0076_ok :
    fault_Outdated_0_0076.ok law_C0010001 none none = true := by
  decide +kernel

def fault_Outdated_0_0077 : Fault :=
  { kind := .heldUnconstitutional,
    srcLaw := "C0010001",
    srcArt := "133",
    srcLoc := some { artIdx := 169, artNo := "133" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "【112年憲判字第9號（2023-06-16）｜定期修正（已於2025-06-16屆期）】搜索律師事務所案：刑事訴訟法第122條第2項及第133條第1項未將律師與當事人間基於秘密自由溝通權所生文件資料排除於搜索扣押之外，諭知2年內修法（已屆期仍未修正）。（全國法規資料庫最後修法日：20260513，條文原文至今未修正）" }
theorem fault_Outdated_0_0077_ok :
    fault_Outdated_0_0077.ok law_C0010001 none none = true := by
  decide +kernel

def fault_Outdated_0_0078 : Fault :=
  { kind := .heldUnconstitutional,
    srcLaw := "D0020010",
    srcArt := "69",
    srcLoc := some { artIdx := 75, artNo := "69" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "【112年憲判字第18號（2023-11-17）｜定期修正（已於2025-11-17屆期）】第69條第1項前段就票數差距千分之三內聲請重新計票僅限區域及原住民立委、直轄市長、縣市長，排除其餘公職人員選舉違反平等權，諭知2年內修法（已屆期仍未修正）。（全國法規資料庫最後修法日：20260701，條文原文至今未修正）" }
theorem fault_Outdated_0_0078_ok :
    fault_Outdated_0_0078.ok law_D0020010 none none = true := by
  decide +kernel

def fault_Outdated_0_0079 : Fault :=
  { kind := .heldUnconstitutional,
    srcLaw := "D0020027",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "【釋字第573號（2004-02-27）｜定期失效（已於2006-02-27屆期失效，逾20年未修）】第8條規定寺廟不動產及法物處分須呈請官署許可、第2條第1項僅規範佛道教寺廟，違反宗教自由與平等權，宣告至遲於2年屆滿時失其效力；全法自1929年公布迄今97年未修正！（全國法規資料庫最後修法日：19291207，..." }
theorem fault_Outdated_0_0079_ok :
    fault_Outdated_0_0079.ok law_D0020027 none none = true := by
  decide +kernel

def fault_Outdated_0_0080 : Fault :=
  { kind := .heldUnconstitutional,
    srcLaw := "D0020027",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "【釋字第573號（2004-02-27）｜定期失效（已於2006-02-27屆期失效，逾20年未修）】第8條規定寺廟不動產及法物處分須呈請官署許可、第2條第1項僅規範佛道教寺廟，違反宗教自由與平等權，宣告至遲於2年屆滿時失其效力；全法自1929年公布迄今97年未修正！（全國法規資料庫最後修法日：19291207，..." }
theorem fault_Outdated_0_0080_ok :
    fault_Outdated_0_0080.ok law_D0020027 none none = true := by
  decide +kernel

def fault_Outdated_0_0081 : Fault :=
  { kind := .heldUnconstitutional,
    srcLaw := "D0060008",
    srcArt := "19",
    srcLoc := some { artIdx := 18, artNo := "19" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "【釋字第580號（2004-07-09）｜定期失效（已於2006-07-09屆期失效，逾20年未修）】第19條第3項強制出租人於租約期滿擴大家庭農場收回耕地時，須準用第17條第2項補償承租人三分之一地價，侵害財產權，宣告至遲於2年屆滿時失其效力；逾20年仍未刪除！（全國法規資料庫最後修法日：20020515，條文..." }
theorem fault_Outdated_0_0081_ok :
    fault_Outdated_0_0081.ok law_D0060008 none none = true := by
  decide +kernel

def fault_Outdated_0_0082 : Fault :=
  { kind := .heldUnconstitutional,
    srcLaw := "D0080058",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "【釋字第718號（2014-03-14）｜定期失效（已於2015-01-01屆期失效，逾11年未修）】第8條第1項、第9條第1項但書及第12條第2項就「緊急性及偶發性集會遊行」仍採事前許可制，違背憲法第14條集會自由，自104年1月1日起失其效力；逾11年仍未修法。（全國法規資料庫最後修法日：20210127，條..." }
theorem fault_Outdated_0_0082_ok :
    fault_Outdated_0_0082.ok law_D0080058 none none = true := by
  decide +kernel

def fault_Outdated_0_0083 : Fault :=
  { kind := .heldUnconstitutional,
    srcLaw := "D0080058",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "【釋字第718號（2014-03-14）｜定期失效（已於2015-01-01屆期失效，逾11年未修）】第8條第1項、第9條第1項但書及第12條第2項就「緊急性及偶發性集會遊行」仍採事前許可制，違背憲法第14條集會自由，自104年1月1日起失其效力；逾11年仍未修法。（全國法規資料庫最後修法日：20210127，條..." }
theorem fault_Outdated_0_0083_ok :
    fault_Outdated_0_0083.ok law_D0080058 none none = true := by
  decide +kernel

def fault_Outdated_0_0084 : Fault :=
  { kind := .heldUnconstitutional,
    srcLaw := "D0080058",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "【釋字第718號（2014-03-14）｜定期失效（已於2015-01-01屆期失效，逾11年未修）】第8條第1項、第9條第1項但書及第12條第2項就「緊急性及偶發性集會遊行」仍採事前許可制，違背憲法第14條集會自由，自104年1月1日起失其效力；逾11年仍未修法。（全國法規資料庫最後修法日：20210127，條..." }
theorem fault_Outdated_0_0084_ok :
    fault_Outdated_0_0084.ok law_D0080058 none none = true := by
  decide +kernel

def fault_Outdated_0_0085 : Fault :=
  { kind := .heldUnconstitutional,
    srcLaw := "D0080132",
    srcArt := "56",
    srcLoc := some { artIdx := 67, artNo := "56" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "【115年憲判字第7號（2026-10-08）｜立即失效】第56條第4項本文及第79條第1項第4款就移民業務廣告採事前審查及罰鍰，違反憲法第11條言論自由與比例原則，自2026年10月8日公告之日起立即失效。（全國法規資料庫最後修法日：20230628，條文原文至今未修正）" }
theorem fault_Outdated_0_0085_ok :
    fault_Outdated_0_0085.ok law_D0080132 none none = true := by
  decide +kernel

def fault_Outdated_0_0086 : Fault :=
  { kind := .heldUnconstitutional,
    srcLaw := "D0080132",
    srcArt := "79",
    srcLoc := some { artIdx := 92, artNo := "79" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "【115年憲判字第7號（2026-10-08）｜立即失效】第56條第4項本文及第79條第1項第4款就移民業務廣告採事前審查及罰鍰，違反憲法第11條言論自由與比例原則，自2026年10月8日公告之日起立即失效。（全國法規資料庫最後修法日：20230628，條文原文至今未修正）" }
theorem fault_Outdated_0_0086_ok :
    fault_Outdated_0_0086.ok law_D0080132 none none = true := by
  decide +kernel

def fault_Outdated_0_0087 : Fault :=
  { kind := .heldUnconstitutional,
    srcLaw := "D0130006",
    srcArt := "24",
    srcLoc := some { artIdx := 23, artNo := "24" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "【釋字第810號（2021-10-08）｜定期修正（已於2023-10-08屆期）】第24條第2項就政府採購未足額進用原住民之代金一律以差額人數乘以每月基本工資計算而未設調整上限，致個案代金超過採購金額顯然過苛，違反比例原則，諭知2年內修法。（全國法規資料庫最後修法日：20150204，條文原文至今未修正）" }
theorem fault_Outdated_0_0087_ok :
    fault_Outdated_0_0087.ok law_D0130006 none none = true := by
  decide +kernel

def fault_Outdated_0_0088 : Fault :=
  { kind := .heldUnconstitutional,
    srcLaw := "N0030001",
    srcArt := "49",
    srcLoc := some { artIdx := 55, artNo := "49" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "【釋字第807號（2021-08-20）｜立即失效】第49條第1項原則禁止女性勞工於午後10時至翌晨6時夜間工作，違反憲法第7條性別平等，自2021年8月20日公布之日起立即失效；現行條文竟仍保留未刪除或修正！（全國法規資料庫最後修法日：20240731，條文原文至今未修正）" }
theorem fault_Outdated_0_0088_ok :
    fault_Outdated_0_0088.ok law_N0030001 none none = true := by
  decide +kernel

def fault_Outdated_0_0089 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010001",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_0_0089_ok :
    fault_Outdated_0_0089.ok law_A0010001 none none = true := by
  decide +kernel

def fault_Outdated_0_0090 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010001",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_0_0090_ok :
    fault_Outdated_0_0090.ok law_A0010001 none none = true := by
  decide +kernel

def fault_Outdated_0_0091 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010001",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_0_0091_ok :
    fault_Outdated_0_0091.ok law_A0010001 none none = true := by
  decide +kernel

def fault_Outdated_0_0092 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010001",
    srcArt := "13",
    srcLoc := some { artIdx := 12, artNo := "13" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_0_0092_ok :
    fault_Outdated_0_0092.ok law_A0010001 none none = true := by
  decide +kernel

def fault_Outdated_0_0093 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010001",
    srcArt := "13",
    srcLoc := some { artIdx := 12, artNo := "13" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_0_0093_ok :
    fault_Outdated_0_0093.ok law_A0010001 none none = true := by
  decide +kernel

def fault_Outdated_0_0094 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010001",
    srcArt := "13-1",
    srcLoc := some { artIdx := 13, artNo := "13-1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_0_0094_ok :
    fault_Outdated_0_0094.ok law_A0010001 none none = true := by
  decide +kernel

def fault_Outdated_0_0095 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "A0010001",
    srcArt := "14",
    srcLoc := some { artIdx := 14, artNo := "14" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 23 年之法定截止期限：民國 92 年（西元 2003 年）前之作為義務。" }
theorem fault_Outdated_0_0095_ok :
    fault_Outdated_0_0095.ok law_A0010001 none none = true := by
  decide +kernel

def fault_Outdated_0_0096 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010001",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_0_0096_ok :
    fault_Outdated_0_0096.ok law_A0010001 none none = true := by
  decide +kernel

def fault_Outdated_0_0097 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010001",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_0_0097_ok :
    fault_Outdated_0_0097.ok law_A0010001 none none = true := by
  decide +kernel

def fault_Outdated_0_0098 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010001",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_0_0098_ok :
    fault_Outdated_0_0098.ok law_A0010001 none none = true := by
  decide +kernel

def fault_Outdated_0_0099 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010001",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_0_0099_ok :
    fault_Outdated_0_0099.ok law_A0010001 none none = true := by
  decide +kernel

def fault_Outdated_0_0100 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010001",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_0_0100_ok :
    fault_Outdated_0_0100.ok law_A0010001 none none = true := by
  decide +kernel

def fault_Outdated_0_0101 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010001",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_0_0101_ok :
    fault_Outdated_0_0101.ok law_A0010001 none none = true := by
  decide +kernel

def fault_Outdated_0_0102 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010001",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_0_0102_ok :
    fault_Outdated_0_0102.ok law_A0010001 none none = true := by
  decide +kernel

def fault_Outdated_0_0103 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010001",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_0_0103_ok :
    fault_Outdated_0_0103.ok law_A0010001 none none = true := by
  decide +kernel

def fault_Outdated_0_0104 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010001",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_0_0104_ok :
    fault_Outdated_0_0104.ok law_A0010001 none none = true := by
  decide +kernel

def fault_Outdated_0_0105 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010001",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_0_0105_ok :
    fault_Outdated_0_0105.ok law_A0010001 none none = true := by
  decide +kernel

def fault_Outdated_0_0106 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010001",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_0_0106_ok :
    fault_Outdated_0_0106.ok law_A0010001 none none = true := by
  decide +kernel

def fault_Outdated_0_0107 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "A0010018",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍賦權或提及1925–1948年行憲前之「國民政府」。" }
theorem fault_Outdated_0_0107_ok :
    fault_Outdated_0_0107.ok law_A0010018 none none = true := by
  decide +kernel

def fault_Outdated_0_0108 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "A0010018",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍賦權或提及1925–1948年行憲前之「國民政府」。" }
theorem fault_Outdated_0_0108_ok :
    fault_Outdated_0_0108.ok law_A0010018 none none = true := by
  decide +kernel

def fault_Outdated_0_0109 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "A0010018",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍賦權或提及1925–1948年行憲前之「國民政府」。" }
theorem fault_Outdated_0_0109_ok :
    fault_Outdated_0_0109.ok law_A0010018 none none = true := by
  decide +kernel

def fault_Outdated_0_0110 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010021",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院大陸委員會」（現為：大陸委員會（2018年7月2日改制更名））。" }
theorem fault_Outdated_0_0110_ok :
    fault_Outdated_0_0110.ok law_A0010021 none none = true := by
  decide +kernel

def fault_Outdated_0_0111 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010037",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省（市）政府」（現為：直轄市及縣（市）政府（1998年精省、2018–2019年兩省政府均已去任務化））。" }
theorem fault_Outdated_0_0111_ok :
    fault_Outdated_0_0111.ok law_A0010037 none none = true := by
  decide +kernel

def fault_Outdated_0_0112 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010106",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[從未成立之幽靈部會] 條文直接賦權予從未設立之「經濟及能源部」（從未成立之組改草案部會（2010年組改藍圖擬由經濟部改制，後擱置未設立，現仍為經濟部））。" }
theorem fault_Outdated_0_0112_ok :
    fault_Outdated_0_0112.ok law_A0010106 none none = true := by
  decide +kernel

def fault_Outdated_0_0113 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010106",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[從未成立之幽靈部會] 條文直接賦權予從未設立之「交通及建設部」（從未成立之組改草案部會（2010年組改藍圖擬由交通部改制，後擱置未設立，現仍為交通部））。" }
theorem fault_Outdated_0_0113_ok :
    fault_Outdated_0_0113.ok law_A0010106 none none = true := by
  decide +kernel

def fault_Outdated_0_0114 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010106",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[從未成立之幽靈部會] 條文直接賦權予從未設立之「環境資源部」（從未成立之組改草案部會（2010年組改藍圖擬由環保署升格，後改於2023年設立環境部））。" }
theorem fault_Outdated_0_0114_ok :
    fault_Outdated_0_0114.ok law_A0010106 none none = true := by
  decide +kernel

def fault_Outdated_0_0115 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0010106",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2022 年裁撤／改制之「科技部」（現為：國家科學及技術委員會（2022年7月27日改制））。" }
theorem fault_Outdated_0_0115_ok :
    fault_Outdated_0_0115.ok law_A0010106 none none = true := by
  decide +kernel

def fault_Outdated_0_0116 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020002",
    srcArt := "15",
    srcLoc := some { artIdx := 14, artNo := "15" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_0_0116_ok :
    fault_Outdated_0_0116.ok law_A0020002 none none = true := by
  decide +kernel

def fault_Outdated_0_0117 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020002",
    srcArt := "16",
    srcLoc := some { artIdx := 15, artNo := "16" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_0_0117_ok :
    fault_Outdated_0_0117.ok law_A0020002 none none = true := by
  decide +kernel

def fault_Outdated_0_0118 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020002",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_0_0118_ok :
    fault_Outdated_0_0118.ok law_A0020002 none none = true := by
  decide +kernel

def fault_Outdated_0_0119 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020002",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_0_0119_ok :
    fault_Outdated_0_0119.ok law_A0020002 none none = true := by
  decide +kernel

def fault_Outdated_0_0120 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020002",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_0_0120_ok :
    fault_Outdated_0_0120.ok law_A0020002 none none = true := by
  decide +kernel

def fault_Outdated_0_0121 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020002",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_0_0121_ok :
    fault_Outdated_0_0121.ok law_A0020002 none none = true := by
  decide +kernel

def fault_Outdated_0_0122 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0020041",
    srcArt := "22",
    srcLoc := some { artIdx := 21, artNo := "22" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「最高法院檢察署」（現為：最高檢察署（2018年5月25日法院組織法修正更名））。" }
theorem fault_Outdated_0_0122_ok :
    fault_Outdated_0_0122.ok law_A0020041 none none = true := by
  decide +kernel

def fault_Outdated_0_0123 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "A0030006",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 條文仍規定「三民主義」作為立國／勳章／社團規範準則。" }
theorem fault_Outdated_0_0123_ok :
    fault_Outdated_0_0123.ok law_A0030006 none none = true := by
  decide +kernel

def fault_Outdated_0_0124 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "A0030006",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍保留冷戰時期用語「反共」。" }
theorem fault_Outdated_0_0124_ok :
    fault_Outdated_0_0124.ok law_A0030006 none none = true := by
  decide +kernel

def fault_Outdated_0_0125 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0030011",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省（市）政府」（現為：直轄市及縣（市）政府（1998年精省、2018–2019年兩省政府均已去任務化））。" }
theorem fault_Outdated_0_0125_ok :
    fault_Outdated_0_0125.ok law_A0030011 none none = true := by
  decide +kernel

def fault_Outdated_0_0126 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0030011",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省（市）政府」（現為：直轄市及縣（市）政府（1998年精省、2018–2019年兩省政府均已去任務化））。" }
theorem fault_Outdated_0_0126_ok :
    fault_Outdated_0_0126.ok law_A0030011 none none = true := by
  decide +kernel

def fault_Outdated_0_0127 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0030011",
    srcArt := "14",
    srcLoc := some { artIdx := 13, artNo := "14" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省（市）政府」（現為：直轄市及縣（市）政府（1998年精省、2018–2019年兩省政府均已去任務化））。" }
theorem fault_Outdated_0_0127_ok :
    fault_Outdated_0_0127.ok law_A0030011 none none = true := by
  decide +kernel

def fault_Outdated_0_0128 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0030011",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省（市）政府」（現為：直轄市及縣（市）政府（1998年精省、2018–2019年兩省政府均已去任務化））。" }
theorem fault_Outdated_0_0128_ok :
    fault_Outdated_0_0128.ok law_A0030011 none none = true := by
  decide +kernel

def fault_Outdated_0_0129 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0030025",
    srcArt := "20",
    srcLoc := some { artIdx := 19, artNo := "20" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省（市）政府」（現為：直轄市及縣（市）政府（1998年精省、2018–2019年兩省政府均已去任務化））。" }
theorem fault_Outdated_0_0129_ok :
    fault_Outdated_0_0129.ok law_A0030025 none none = true := by
  decide +kernel

def fault_Outdated_0_0130 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0030057",
    srcArt := "13",
    srcLoc := some { artIdx := 13, artNo := "13" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院主計處」（現為：行政院主計總處（2012年2月6日改制））。" }
theorem fault_Outdated_0_0130_ok :
    fault_Outdated_0_0130.ok law_A0030057 none none = true := by
  decide +kernel

def fault_Outdated_0_0131 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0030296",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2022 年裁撤／改制之「促進轉型正義委員會」（現為：2022年5月30日任務完成依法解散（業務移交行政院及各部會））。" }
theorem fault_Outdated_0_0131_ok :
    fault_Outdated_0_0131.ok law_A0030296 none none = true := by
  decide +kernel

def fault_Outdated_0_0132 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0030312",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2022 年裁撤／改制之「促進轉型正義委員會」（現為：2022年5月30日任務完成依法解散（業務移交行政院及各部會））。" }
theorem fault_Outdated_0_0132_ok :
    fault_Outdated_0_0132.ok law_A0030312 none none = true := by
  decide +kernel

def fault_Outdated_0_0133 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0040003",
    srcArt := "10",
    srcLoc := some { artIdx := 12, artNo := "10" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省諮議會」（現為：2018年去任務化）。" }
theorem fault_Outdated_0_0133_ok :
    fault_Outdated_0_0133.ok law_A0040003 none none = true := by
  decide +kernel

def fault_Outdated_0_0134 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0040003",
    srcArt := "10",
    srcLoc := some { artIdx := 12, artNo := "10" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省政府」（現為：1998年精省虛級化，臺灣省政府（2018）及福建省政府（2019）均已去任務化）。" }
theorem fault_Outdated_0_0134_ok :
    fault_Outdated_0_0134.ok law_A0040003 none none = true := by
  decide +kernel

def fault_Outdated_0_0135 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0040003",
    srcArt := "11",
    srcLoc := some { artIdx := 13, artNo := "11" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省諮議會」（現為：2018年去任務化）。" }
theorem fault_Outdated_0_0135_ok :
    fault_Outdated_0_0135.ok law_A0040003 none none = true := by
  decide +kernel

def fault_Outdated_0_0136 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0040003",
    srcArt := "12",
    srcLoc := some { artIdx := 14, artNo := "12" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省政府」（現為：1998年精省虛級化，臺灣省政府（2018）及福建省政府（2019）均已去任務化）。" }
theorem fault_Outdated_0_0136_ok :
    fault_Outdated_0_0136.ok law_A0040003 none none = true := by
  decide +kernel

def fault_Outdated_0_0137 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0040003",
    srcArt := "12",
    srcLoc := some { artIdx := 14, artNo := "12" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省諮議會」（現為：2018年去任務化）。" }
theorem fault_Outdated_0_0137_ok :
    fault_Outdated_0_0137.ok law_A0040003 none none = true := by
  decide +kernel

def fault_Outdated_0_0138 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0040003",
    srcArt := "13",
    srcLoc := some { artIdx := 15, artNo := "13" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省政府」（現為：1998年精省虛級化，臺灣省政府（2018）及福建省政府（2019）均已去任務化）。" }
theorem fault_Outdated_0_0138_ok :
    fault_Outdated_0_0138.ok law_A0040003 none none = true := by
  decide +kernel

def fault_Outdated_0_0139 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0040003",
    srcArt := "13",
    srcLoc := some { artIdx := 15, artNo := "13" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省諮議會」（現為：2018年去任務化）。" }
theorem fault_Outdated_0_0139_ok :
    fault_Outdated_0_0139.ok law_A0040003 none none = true := by
  decide +kernel

def fault_Outdated_0_0140 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0040003",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省政府」（現為：1998年精省虛級化，臺灣省政府（2018）及福建省政府（2019）均已去任務化）。" }
theorem fault_Outdated_0_0140_ok :
    fault_Outdated_0_0140.ok law_A0040003 none none = true := by
  decide +kernel

def fault_Outdated_0_0141 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0040003",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省政府」（現為：1998年精省虛級化，臺灣省政府（2018）及福建省政府（2019）均已去任務化）。" }
theorem fault_Outdated_0_0141_ok :
    fault_Outdated_0_0141.ok law_A0040003 none none = true := by
  decide +kernel

def fault_Outdated_0_0142 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0040003",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省諮議會」（現為：2018年去任務化）。" }
theorem fault_Outdated_0_0142_ok :
    fault_Outdated_0_0142.ok law_A0040003 none none = true := by
  decide +kernel

def fault_Outdated_0_0143 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0040003",
    srcArt := "75",
    srcLoc := some { artIdx := 82, artNo := "75" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省政府」（現為：1998年精省虛級化，臺灣省政府（2018）及福建省政府（2019）均已去任務化）。" }
theorem fault_Outdated_0_0143_ok :
    fault_Outdated_0_0143.ok law_A0040003 none none = true := by
  decide +kernel

def fault_Outdated_0_0144 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0040003",
    srcArt := "8",
    srcLoc := some { artIdx := 10, artNo := "8" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省政府」（現為：1998年精省虛級化，臺灣省政府（2018）及福建省政府（2019）均已去任務化）。" }
theorem fault_Outdated_0_0144_ok :
    fault_Outdated_0_0144.ok law_A0040003 none none = true := by
  decide +kernel

def fault_Outdated_0_0145 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0040003",
    srcArt := "85",
    srcLoc := some { artIdx := 100, artNo := "85" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省政府」（現為：1998年精省虛級化，臺灣省政府（2018）及福建省政府（2019）均已去任務化）。" }
theorem fault_Outdated_0_0145_ok :
    fault_Outdated_0_0145.ok law_A0040003 none none = true := by
  decide +kernel

def fault_Outdated_0_0146 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0040003",
    srcArt := "85",
    srcLoc := some { artIdx := 100, artNo := "85" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省諮議會」（現為：2018年去任務化）。" }
theorem fault_Outdated_0_0146_ok :
    fault_Outdated_0_0146.ok law_A0040003 none none = true := by
  decide +kernel

def fault_Outdated_0_0147 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "A0040003",
    srcArt := "9",
    srcLoc := some { artIdx := 11, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省政府」（現為：1998年精省虛級化，臺灣省政府（2018）及福建省政府（2019）均已去任務化）。" }
theorem fault_Outdated_0_0147_ok :
    fault_Outdated_0_0147.ok law_A0040003 none none = true := by
  decide +kernel

def fault_Outdated_0_0148 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "C0000002",
    srcArt := "5",
    srcLoc := some { artIdx := 8, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍賦權或提及1925–1948年行憲前之「國民政府」。" }
theorem fault_Outdated_0_0148_ok :
    fault_Outdated_0_0148.ok law_C0000002 none none = true := by
  decide +kernel

def fault_Outdated_0_0149 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "C0000003",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍使用1940年代舊幣制用語「國幣」（紙幣／硬幣舊稱）。" }
theorem fault_Outdated_0_0149_ok :
    fault_Outdated_0_0149.ok law_C0000003 none none = true := by
  decide +kernel

def fault_Outdated_0_0150 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "C0000008",
    srcArt := "11-1",
    srcLoc := some { artIdx := 13, artNo := "11-1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院衛生署」（現為：衛生福利部（2013年7月23日升格改制））。" }
theorem fault_Outdated_0_0150_ok :
    fault_Outdated_0_0150.ok law_C0000008 none none = true := by
  decide +kernel

def fault_Outdated_0_0151 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "C0000009",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 1985年以前制定未修之「戰時」舊時代特別法／戰時管制條文。" }
theorem fault_Outdated_0_0151_ok :
    fault_Outdated_0_0151.ok law_C0000009 none none = true := by
  decide +kernel

def fault_Outdated_0_0152 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "C0010006",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍殘留「戡亂時期」用語（已於1991年終止）。" }
theorem fault_Outdated_0_0152_ok :
    fault_Outdated_0_0152.ok law_C0010006 none none = true := by
  decide +kernel

def fault_Outdated_0_0153 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "C0010006",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍使用1940年代舊幣制用語「國幣」（紙幣／硬幣舊稱）。" }
theorem fault_Outdated_0_0153_ok :
    fault_Outdated_0_0153.ok law_C0010006 none none = true := by
  decide +kernel

def fault_Outdated_0_0154 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "C0010007",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍殘留「戡亂時期」用語（已於1991年終止）。" }
theorem fault_Outdated_0_0154_ok :
    fault_Outdated_0_0154.ok law_C0010007 none none = true := by
  decide +kernel

def fault_Outdated_0_0155 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "C0010007",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍殘留「戡亂時期」用語（已於1991年終止）。" }
theorem fault_Outdated_0_0155_ok :
    fault_Outdated_0_0155.ok law_C0010007 none none = true := by
  decide +kernel

def fault_Outdated_0_0156 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "C0010007",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍使用1940年代舊幣制用語「國幣」（紙幣／硬幣舊稱）。" }
theorem fault_Outdated_0_0156_ok :
    fault_Outdated_0_0156.ok law_C0010007 none none = true := by
  decide +kernel

def fault_Outdated_0_0157 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "C0010017",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍殘留「戡亂時期」用語（已於1991年終止）。" }
theorem fault_Outdated_0_0157_ok :
    fault_Outdated_0_0157.ok law_C0010017 none none = true := by
  decide +kernel

def fault_Outdated_0_0158 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "C0010017",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍使用1940年代舊幣制用語「國幣」（紙幣／硬幣舊稱）。" }
theorem fault_Outdated_0_0158_ok :
    fault_Outdated_0_0158.ok law_C0010017 none none = true := by
  decide +kernel

def fault_Outdated_0_0159 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "C0010017",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 條文涉及「戒嚴」制度或戒嚴令（臺灣本島1987年解嚴、金馬1992年解嚴）。" }
theorem fault_Outdated_0_0159_ok :
    fault_Outdated_0_0159.ok law_C0010017 none none = true := by
  decide +kernel

def fault_Outdated_0_0160 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "C0010017",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍殘留「動員戡亂」用語（動員戡亂時期已於1991年5月1日終止）。" }
theorem fault_Outdated_0_0160_ok :
    fault_Outdated_0_0160.ok law_C0010017 none none = true := by
  decide +kernel

def fault_Outdated_0_0161 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "C0010018",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍殘留「戡亂時期」用語（已於1991年終止）。" }
theorem fault_Outdated_0_0161_ok :
    fault_Outdated_0_0161.ok law_C0010018 none none = true := by
  decide +kernel

def fault_Outdated_0_0162 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "C0010018",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍使用1940年代舊幣制用語「國幣」（紙幣／硬幣舊稱）。" }
theorem fault_Outdated_0_0162_ok :
    fault_Outdated_0_0162.ok law_C0010018 none none = true := by
  decide +kernel

def fault_Outdated_0_0163 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "C0010018",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍殘留「戡亂時期」用語（已於1991年終止）。" }
theorem fault_Outdated_0_0163_ok :
    fault_Outdated_0_0163.ok law_C0010018 none none = true := by
  decide +kernel

def fault_Outdated_0_0164 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "C0010018",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍使用1940年代舊幣制用語「國幣」（紙幣／硬幣舊稱）。" }
theorem fault_Outdated_0_0164_ok :
    fault_Outdated_0_0164.ok law_C0010018 none none = true := by
  decide +kernel

def fault_Outdated_0_0165 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "C0010018",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍殘留「動員戡亂」用語（動員戡亂時期已於1991年5月1日終止）。" }
theorem fault_Outdated_0_0165_ok :
    fault_Outdated_0_0165.ok law_C0010018 none none = true := by
  decide +kernel

def fault_Outdated_0_0166 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "C0010026",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍使用1940年代舊幣制用語「國幣」（紙幣／硬幣舊稱）。" }
theorem fault_Outdated_0_0166_ok :
    fault_Outdated_0_0166.ok law_C0010026 none none = true := by
  decide +kernel

def fault_Outdated_0_0167 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0000008",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「內政部營建署」（現為：內政部國土管理署／國家公園署（2023年9月20日分拆改制））。" }
theorem fault_Outdated_0_0167_ok :
    fault_Outdated_0_0167.ok law_D0000008 none none = true := by
  decide +kernel

def fault_Outdated_0_0168 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0000128",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2014 年裁撤／改制之「行政院原住民族委員會」（現為：原住民族委員會（2014年3月26日去行政院銜改制））。" }
theorem fault_Outdated_0_0168_ok :
    fault_Outdated_0_0168.ok law_D0000128 none none = true := by
  decide +kernel

def fault_Outdated_0_0169 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0000128",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2014 年裁撤／改制之「行政院原住民族委員會」（現為：原住民族委員會（2014年3月26日去行政院銜改制））。" }
theorem fault_Outdated_0_0169_ok :
    fault_Outdated_0_0169.ok law_D0000128 none none = true := by
  decide +kernel

def fault_Outdated_0_0170 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0000128",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2014 年裁撤／改制之「行政院原住民族委員會」（現為：原住民族委員會（2014年3月26日去行政院銜改制））。" }
theorem fault_Outdated_0_0170_ok :
    fault_Outdated_0_0170.ok law_D0000128 none none = true := by
  decide +kernel

def fault_Outdated_0_0171 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0000148",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院海岸巡防署」（現為：海洋委員會海巡署（2018年4月28日改隸海洋委員會））。" }
theorem fault_Outdated_0_0171_ok :
    fault_Outdated_0_0171.ok law_D0000148 none none = true := by
  decide +kernel

def fault_Outdated_0_0172 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0020036",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_0_0172_ok :
    fault_Outdated_0_0172.ok law_D0020036 none none = true := by
  decide +kernel

def fault_Outdated_0_0173 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0020036",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_0_0173_ok :
    fault_Outdated_0_0173.ok law_D0020036 none none = true := by
  decide +kernel

def fault_Outdated_0_0174 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0020040",
    srcArt := "52",
    srcLoc := some { artIdx := 60, artNo := "52" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院金融監督管理委員會」（現為：金融監督管理委員會（2012年7月1日改制））。" }
theorem fault_Outdated_0_0174_ok :
    fault_Outdated_0_0174.ok law_D0020040 none none = true := by
  decide +kernel

def fault_Outdated_0_0175 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0020056",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_0_0175_ok :
    fault_Outdated_0_0175.ok law_D0020056 none none = true := by
  decide +kernel

def fault_Outdated_0_0176 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0020056",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_0_0176_ok :
    fault_Outdated_0_0176.ok law_D0020056 none none = true := by
  decide +kernel

def fault_Outdated_0_0177 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0020056",
    srcArt := "13",
    srcLoc := some { artIdx := 12, artNo := "13" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_0_0177_ok :
    fault_Outdated_0_0177.ok law_D0020056 none none = true := by
  decide +kernel

def fault_Outdated_0_0178 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0020056",
    srcArt := "14",
    srcLoc := some { artIdx := 13, artNo := "14" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_0_0178_ok :
    fault_Outdated_0_0178.ok law_D0020056 none none = true := by
  decide +kernel

def fault_Outdated_0_0179 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0020056",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_0_0179_ok :
    fault_Outdated_0_0179.ok law_D0020056 none none = true := by
  decide +kernel

def fault_Outdated_0_0180 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0020056",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_0_0180_ok :
    fault_Outdated_0_0180.ok law_D0020056 none none = true := by
  decide +kernel

def fault_Outdated_0_0181 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0020056",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_0_0181_ok :
    fault_Outdated_0_0181.ok law_D0020056 none none = true := by
  decide +kernel

def fault_Outdated_0_0182 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0020056",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_0_0182_ok :
    fault_Outdated_0_0182.ok law_D0020056 none none = true := by
  decide +kernel

def fault_Outdated_0_0183 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0020056",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會」（現為：職權移交立法院與公民複決（2005年第七次修憲凍結／廢止））。" }
theorem fault_Outdated_0_0183_ok :
    fault_Outdated_0_0183.ok law_D0020056 none none = true := by
  decide +kernel

def fault_Outdated_0_0184 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0020056",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_0_0184_ok :
    fault_Outdated_0_0184.ok law_D0020056 none none = true := by
  decide +kernel

def fault_Outdated_0_0185 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0020056",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2005 年裁撤／改制之「國民大會代表」（現為：職權移交立法院與公民複決（2005年憲法增修條文廢止任務型國大））。" }
theorem fault_Outdated_0_0185_ok :
    fault_Outdated_0_0185.ok law_D0020056 none none = true := by
  decide +kernel

def fault_Outdated_0_0186 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0040008",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院國軍退除役官兵輔導委員會」（現為：國軍退除役官兵輔導委員會（2013年11月1日更名改制））。" }
theorem fault_Outdated_0_0186_ok :
    fault_Outdated_0_0186.ok law_D0040008 none none = true := by
  decide +kernel

def fault_Outdated_0_0187 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0040017",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「內政部役政署」（現為：內政部役政司／替代役訓練及管理中心（2023年9月20日改制））。" }
theorem fault_Outdated_0_0187_ok :
    fault_Outdated_0_0187.ok law_D0040017 none none = true := by
  decide +kernel

def fault_Outdated_0_0188 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0050084",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_0_0188_ok :
    fault_Outdated_0_0188.ok law_D0050084 none none = true := by
  decide +kernel

def fault_Outdated_0_0189 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0060007",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_0_0189_ok :
    fault_Outdated_0_0189.ok law_D0060007 none none = true := by
  decide +kernel

def fault_Outdated_0_0190 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "D0060008",
    srcArt := "23",
    srcLoc := some { artIdx := 22, artNo := "23" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 全法未改採「新臺幣」，現行罰則仍以舊幣「元」（銀元）計罰（科四百元以上四千元以下罰金），實務須依《現行法規所定貨幣單位折算新臺幣條例》以 1 比 3 折算為新臺幣。" }
theorem fault_Outdated_0_0190_ok :
    fault_Outdated_0_0190.ok law_D0060008 none none = true := by
  decide +kernel

def fault_Outdated_0_0191 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "D0060008",
    srcArt := "24",
    srcLoc := some { artIdx := 23, artNo := "24" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 全法未改採「新臺幣」，現行罰則仍以舊幣「元」（銀元）計罰（科四百元以上四千元以下罰金），實務須依《現行法規所定貨幣單位折算新臺幣條例》以 1 比 3 折算為新臺幣。" }
theorem fault_Outdated_0_0191_ok :
    fault_Outdated_0_0191.ok law_D0060008 none none = true := by
  decide +kernel

def fault_Outdated_0_0192 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "D0060019",
    srcArt := "40",
    srcLoc := some { artIdx := 39, artNo := "40" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 全法未改採「新臺幣」，現行罰則仍以舊幣「元」（銀元）計罰（併科五千元以下罰金），實務須依《現行法規所定貨幣單位折算新臺幣條例》以 1 比 3 折算為新臺幣。" }
theorem fault_Outdated_0_0192_ok :
    fault_Outdated_0_0192.ok law_D0060019 none none = true := by
  decide +kernel

def fault_Outdated_0_0193 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "D0070105",
    srcArt := "25",
    srcLoc := some { artIdx := 24, artNo := "25" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 全法未改採「新臺幣」，現行罰則仍以舊幣「元」（銀元）計罰（處一千元以下罰鍰），實務須依《現行法規所定貨幣單位折算新臺幣條例》以 1 比 3 折算為新臺幣。" }
theorem fault_Outdated_0_0193_ok :
    fault_Outdated_0_0193.ok law_D0070105 none none = true := by
  decide +kernel

def fault_Outdated_0_0194 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "D0070105",
    srcArt := "26",
    srcLoc := some { artIdx := 25, artNo := "26" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 全法未改採「新臺幣」，現行罰則仍以舊幣「元」（銀元）計罰（處一千元以下罰鍰），實務須依《現行法規所定貨幣單位折算新臺幣條例》以 1 比 3 折算為新臺幣。" }
theorem fault_Outdated_0_0194_ok :
    fault_Outdated_0_0194.ok law_D0070105 none none = true := by
  decide +kernel

def fault_Outdated_0_0195 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "D0070112",
    srcArt := "52-1",
    srcLoc := some { artIdx := 57, artNo := "52-1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 41 年之法定截止期限：民國 74 年（西元 1985 年）前之作為義務。" }
theorem fault_Outdated_0_0195_ok :
    fault_Outdated_0_0195.ok law_D0070112 none none = true := by
  decide +kernel

def fault_Outdated_0_0196 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "D0080037",
    srcArt := "17",
    srcLoc := some { artIdx := 16, artNo := "17" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 全法未改採「新臺幣」，現行罰則仍以舊幣「元」（銀元）計罰（處一百元以下罰鍰），實務須依《現行法規所定貨幣單位折算新臺幣條例》以 1 比 3 折算為新臺幣。" }
theorem fault_Outdated_0_0196_ok :
    fault_Outdated_0_0196.ok law_D0080037 none none = true := by
  decide +kernel

def fault_Outdated_0_0197 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "D0080037",
    srcArt := "17",
    srcLoc := some { artIdx := 16, artNo := "17" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 條文涉及「戒嚴」制度或戒嚴令（臺灣本島1987年解嚴、金馬1992年解嚴）。" }
theorem fault_Outdated_0_0197_ok :
    fault_Outdated_0_0197.ok law_D0080037 none none = true := by
  decide +kernel

def fault_Outdated_0_0198 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "D0080037",
    srcArt := "18",
    srcLoc := some { artIdx := 17, artNo := "18" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 全法未改採「新臺幣」，現行罰則仍以舊幣「元」（銀元）計罰（處一百元以下罰鍰），實務須依《現行法規所定貨幣單位折算新臺幣條例》以 1 比 3 折算為新臺幣。" }
theorem fault_Outdated_0_0198_ok :
    fault_Outdated_0_0198.ok law_D0080037 none none = true := by
  decide +kernel

def fault_Outdated_0_0199 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0080118",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_0_0199_ok :
    fault_Outdated_0_0199.ok law_D0080118 none none = true := by
  decide +kernel

def fault_Outdated_0_0200 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0130032",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_0_0200_ok :
    fault_Outdated_0_0200.ok law_D0130032 none none = true := by
  decide +kernel

def fault_Outdated_0_0201 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "E0000012",
    srcArt := "8",
    srcLoc := some { artIdx := 9, artNo := "8" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_0_0201_ok :
    fault_Outdated_0_0201.ok law_E0000012 none none = true := by
  decide +kernel

def fault_Outdated_0_0202 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "F0000083",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2014 年裁撤／改制之「行政院國家科學委員會」（現為：2014年改制科技部；2022年7月27日再改制為國家科學及技術委員會）。" }
theorem fault_Outdated_0_0202_ok :
    fault_Outdated_0_0202.ok law_F0000083 none none = true := by
  decide +kernel

def fault_Outdated_0_0203 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "F0030010",
    srcArt := "13",
    srcLoc := some { artIdx := 12, artNo := "13" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「國防部後備司令部」（現為：國防部全民防衛動員署後備指揮部（2013年改制後備指揮部））。" }
theorem fault_Outdated_0_0203_ok :
    fault_Outdated_0_0203.ok law_F0030010 none none = true := by
  decide +kernel

def fault_Outdated_0_0204 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "F0030012",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 1985年以前制定未修之「戰時」舊時代特別法／戰時管制條文。" }
theorem fault_Outdated_0_0204_ok :
    fault_Outdated_0_0204.ok law_F0030012 none none = true := by
  decide +kernel

def fault_Outdated_0_0205 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "F0030012",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 1985年以前制定未修之「戰時」舊時代特別法／戰時管制條文。" }
theorem fault_Outdated_0_0205_ok :
    fault_Outdated_0_0205.ok law_F0030012 none none = true := by
  decide +kernel

def fault_Outdated_0_0206 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "F0030013",
    srcArt := "77",
    srcLoc := some { artIdx := 76, artNo := "77" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 條文涉及「戒嚴」制度或戒嚴令（臺灣本島1987年解嚴、金馬1992年解嚴）。" }
theorem fault_Outdated_0_0206_ok :
    fault_Outdated_0_0206.ok law_F0030013 none none = true := by
  decide +kernel

def fault_Outdated_0_0207 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "F0030049",
    srcArt := "75",
    srcLoc := some { artIdx := 74, artNo := "75" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 條文涉及「戒嚴」制度或戒嚴令（臺灣本島1987年解嚴、金馬1992年解嚴）。" }
theorem fault_Outdated_0_0207_ok :
    fault_Outdated_0_0207.ok law_F0030049 none none = true := by
  decide +kernel

def fault_Outdated_0_0208 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "F0040020",
    srcArt := "25",
    srcLoc := some { artIdx := 24, artNo := "25" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2020 年裁撤／改制之「公務員懲戒委員會」（現為：懲戒法院（2020年7月17日改制））。" }
theorem fault_Outdated_0_0208_ok :
    fault_Outdated_0_0208.ok law_F0040020 none none = true := by
  decide +kernel

def fault_Outdated_0_0209 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "F0070001",
    srcArt := "14-1",
    srcLoc := some { artIdx := 16, artNo := "14-1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 全法未改採「新臺幣」，現行罰則仍以舊幣「元」（銀元）計罰（處十萬元以上五十萬元以下罰鍰），實務須依《現行法規所定貨幣單位折算新臺幣條例》以 1 比 3 折算為新臺幣。" }
theorem fault_Outdated_0_0209_ok :
    fault_Outdated_0_0209.ok law_F0070001 none none = true := by
  decide +kernel

def fault_Outdated_0_0210 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "F0070002",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 條文涉及「戒嚴」制度或戒嚴令（臺灣本島1987年解嚴、金馬1992年解嚴）。" }
theorem fault_Outdated_0_0210_ok :
    fault_Outdated_0_0210.ok law_F0070002 none none = true := by
  decide +kernel

def fault_Outdated_0_0211 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "F0070002",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 條文涉及「戒嚴」制度或戒嚴令（臺灣本島1987年解嚴、金馬1992年解嚴）。" }
theorem fault_Outdated_0_0211_ok :
    fault_Outdated_0_0211.ok law_F0070002 none none = true := by
  decide +kernel

def fault_Outdated_0_0212 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "F0070002",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 條文涉及「戒嚴」制度或戒嚴令（臺灣本島1987年解嚴、金馬1992年解嚴）。" }
theorem fault_Outdated_0_0212_ok :
    fault_Outdated_0_0212.ok law_F0070002 none none = true := by
  decide +kernel

def fault_Outdated_0_0213 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "F0070002",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 條文涉及「戒嚴」制度或戒嚴令（臺灣本島1987年解嚴、金馬1992年解嚴）。" }
theorem fault_Outdated_0_0213_ok :
    fault_Outdated_0_0213.ok law_F0070002 none none = true := by
  decide +kernel

def fault_Outdated_0_0214 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "F0070002",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 1985年以前制定未修之「戰時」舊時代特別法／戰時管制條文。" }
theorem fault_Outdated_0_0214_ok :
    fault_Outdated_0_0214.ok law_F0070002 none none = true := by
  decide +kernel

def fault_Outdated_0_0215 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "F0070002",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 條文涉及「戒嚴」制度或戒嚴令（臺灣本島1987年解嚴、金馬1992年解嚴）。" }
theorem fault_Outdated_0_0215_ok :
    fault_Outdated_0_0215.ok law_F0070002 none none = true := by
  decide +kernel

def fault_Outdated_0_0216 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "F0070002",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 條文涉及「戒嚴」制度或戒嚴令（臺灣本島1987年解嚴、金馬1992年解嚴）。" }
theorem fault_Outdated_0_0216_ok :
    fault_Outdated_0_0216.ok law_F0070002 none none = true := by
  decide +kernel

def fault_Outdated_0_0217 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "F0070002",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 條文涉及「戒嚴」制度或戒嚴令（臺灣本島1987年解嚴、金馬1992年解嚴）。" }
theorem fault_Outdated_0_0217_ok :
    fault_Outdated_0_0217.ok law_F0070002 none none = true := by
  decide +kernel

def fault_Outdated_0_0218 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "F0070013",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2022 年裁撤／改制之「科技部」（現為：國家科學及技術委員會（2022年7月27日改制））。" }
theorem fault_Outdated_0_0218_ok :
    fault_Outdated_0_0218.ok law_F0070013 none none = true := by
  decide +kernel

def fault_Outdated_0_0219 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "F0120001",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 條文涉及「戒嚴」制度或戒嚴令（臺灣本島1987年解嚴、金馬1992年解嚴）。" }
theorem fault_Outdated_0_0219_ok :
    fault_Outdated_0_0219.ok law_F0120001 none none = true := by
  decide +kernel

def fault_Outdated_0_0220 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "F0120006",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 1985年以前制定未修之「戰時」舊時代特別法／戰時管制條文。" }
theorem fault_Outdated_0_0220_ok :
    fault_Outdated_0_0220.ok law_F0120006 none none = true := by
  decide +kernel

def fault_Outdated_0_0221 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "F0120006",
    srcArt := "25",
    srcLoc := some { artIdx := 24, artNo := "25" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 1985年以前制定未修之「戰時」舊時代特別法／戰時管制條文。" }
theorem fault_Outdated_0_0221_ok :
    fault_Outdated_0_0221.ok law_F0120006 none none = true := by
  decide +kernel

def fault_Outdated_0_0222 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "F0120006",
    srcArt := "45",
    srcLoc := some { artIdx := 44, artNo := "45" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 1985年以前制定未修之「戰時」舊時代特別法／戰時管制條文。" }
theorem fault_Outdated_0_0222_ok :
    fault_Outdated_0_0222.ok law_F0120006 none none = true := by
  decide +kernel

def fault_Outdated_0_0223 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "F0120006",
    srcArt := "46",
    srcLoc := some { artIdx := 45, artNo := "46" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 1985年以前制定未修之「戰時」舊時代特別法／戰時管制條文。" }
theorem fault_Outdated_0_0223_ok :
    fault_Outdated_0_0223.ok law_F0120006 none none = true := by
  decide +kernel

def fault_Outdated_0_0224 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "F0120006",
    srcArt := "47",
    srcLoc := some { artIdx := 46, artNo := "47" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 1985年以前制定未修之「戰時」舊時代特別法／戰時管制條文。" }
theorem fault_Outdated_0_0224_ok :
    fault_Outdated_0_0224.ok law_F0120006 none none = true := by
  decide +kernel

def fault_Outdated_0_0225 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "F0120006",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 1985年以前制定未修之「戰時」舊時代特別法／戰時管制條文。" }
theorem fault_Outdated_0_0225_ok :
    fault_Outdated_0_0225.ok law_F0120006 none none = true := by
  decide +kernel

def fault_Outdated_0_0226 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "F0120006",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 1985年以前制定未修之「戰時」舊時代特別法／戰時管制條文。" }
theorem fault_Outdated_0_0226_ok :
    fault_Outdated_0_0226.ok law_F0120006 none none = true := by
  decide +kernel

def fault_Outdated_0_0227 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "F0120007",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 1985年以前制定未修之「戰時」舊時代特別法／戰時管制條文。" }
theorem fault_Outdated_0_0227_ok :
    fault_Outdated_0_0227.ok law_F0120007 none none = true := by
  decide +kernel

def fault_Outdated_0_0228 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "F0120007",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 1985年以前制定未修之「戰時」舊時代特別法／戰時管制條文。" }
theorem fault_Outdated_0_0228_ok :
    fault_Outdated_0_0228.ok law_F0120007 none none = true := by
  decide +kernel

def fault_Outdated_0_0229 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "F0120007",
    srcArt := "15",
    srcLoc := some { artIdx := 14, artNo := "15" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 1985年以前制定未修之「戰時」舊時代特別法／戰時管制條文。" }
theorem fault_Outdated_0_0229_ok :
    fault_Outdated_0_0229.ok law_F0120007 none none = true := by
  decide +kernel

def fault_Outdated_0_0230 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "F0120007",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 1985年以前制定未修之「戰時」舊時代特別法／戰時管制條文。" }
theorem fault_Outdated_0_0230_ok :
    fault_Outdated_0_0230.ok law_F0120007 none none = true := by
  decide +kernel

def fault_Outdated_0_0231 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "F0120007",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 1985年以前制定未修之「戰時」舊時代特別法／戰時管制條文。" }
theorem fault_Outdated_0_0231_ok :
    fault_Outdated_0_0231.ok law_F0120007 none none = true := by
  decide +kernel

def fault_Outdated_0_0232 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "F0120008",
    srcArt := "226",
    srcLoc := some { artIdx := 229, artNo := "226" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「最高法院檢察署」（現為：最高檢察署（2018年5月25日法院組織法修正更名））。" }
theorem fault_Outdated_0_0232_ok :
    fault_Outdated_0_0232.ok law_F0120008 none none = true := by
  decide +kernel

def fault_Outdated_0_0233 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "F0120008",
    srcArt := "227",
    srcLoc := some { artIdx := 230, artNo := "227" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「最高法院檢察署」（現為：最高檢察署（2018年5月25日法院組織法修正更名））。" }
theorem fault_Outdated_0_0233_ok :
    fault_Outdated_0_0233.ok law_F0120008 none none = true := by
  decide +kernel

def fault_Outdated_0_0234 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "F0120008",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 條文涉及「戒嚴」制度或戒嚴令（臺灣本島1987年解嚴、金馬1992年解嚴）。" }
theorem fault_Outdated_0_0234_ok :
    fault_Outdated_0_0234.ok law_F0120008 none none = true := by
  decide +kernel

def fault_Outdated_0_0235 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "F0120009",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 條文涉及「戒嚴」制度或戒嚴令（臺灣本島1987年解嚴、金馬1992年解嚴）。" }
theorem fault_Outdated_0_0235_ok :
    fault_Outdated_0_0235.ok law_F0120009 none none = true := by
  decide +kernel

def fault_Outdated_0_0236 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "F0140013",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍保留冷戰時期用語「反共」。" }
theorem fault_Outdated_0_0236_ok :
    fault_Outdated_0_0236.ok law_F0140013 none none = true := by
  decide +kernel

def fault_Outdated_0_0237 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "F0140013",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院文化建設委員會」（現為：文化部（2012年5月20日改制））。" }
theorem fault_Outdated_0_0237_ok :
    fault_Outdated_0_0237.ok law_F0140013 none none = true := by
  decide +kernel

def fault_Outdated_0_0238 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0300035",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[從未成立之幽靈部會] 條文直接賦權予從未設立之「經濟及能源部」（從未成立之組改草案部會（2010年組改藍圖擬由經濟部改制，後擱置未設立，現仍為經濟部））。" }
theorem fault_Outdated_0_0238_ok :
    fault_Outdated_0_0238.ok law_G0300035 none none = true := by
  decide +kernel

def fault_Outdated_0_0239 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0300040",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院主計處」（現為：行政院主計總處（2012年2月6日改制））。" }
theorem fault_Outdated_0_0239_ok :
    fault_Outdated_0_0239.ok law_G0300040 none none = true := by
  decide +kernel

def fault_Outdated_0_0240 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0300040",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2014 年裁撤／改制之「行政院勞工委員會」（現為：勞動部（2014年2月17日升格改制））。" }
theorem fault_Outdated_0_0240_ok :
    fault_Outdated_0_0240.ok law_G0300040 none none = true := by
  decide +kernel

def fault_Outdated_0_0241 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0340003",
    srcArt := "3-4",
    srcLoc := some { artIdx := 6, artNo := "3-4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院金融監督管理委員會」（現為：金融監督管理委員會（2012年7月1日改制））。" }
theorem fault_Outdated_0_0241_ok :
    fault_Outdated_0_0241.ok law_G0340003 none none = true := by
  decide +kernel

def fault_Outdated_0_0242 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0340023",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省政府」（現為：1998年精省虛級化，臺灣省政府（2018）及福建省政府（2019）均已去任務化）。" }
theorem fault_Outdated_0_0242_ok :
    fault_Outdated_0_0242.ok law_G0340023 none none = true := by
  decide +kernel

def fault_Outdated_0_0243 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0340076",
    srcArt := "12-6",
    srcLoc := some { artIdx := 19, artNo := "12-6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[歷史／過渡／更名銜接條款] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_0_0243_ok :
    fault_Outdated_0_0243.ok law_G0340076 none none = true := by
  decide +kernel

def fault_Outdated_0_0244 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "G0340091",
    srcArt := "23",
    srcLoc := some { artIdx := 22, artNo := "23" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 全法未改採「新臺幣」，現行罰則仍以舊幣「元」（銀元）計罰（處一千元以下罰鍰），實務須依《現行法規所定貨幣單位折算新臺幣條例》以 1 比 3 折算為新臺幣。" }
theorem fault_Outdated_0_0244_ok :
    fault_Outdated_0_0244.ok law_G0340091 none none = true := by
  decide +kernel

def fault_Outdated_0_0245 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "G0340091",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍使用1940年代舊幣制用語「國幣」（紙幣／硬幣舊稱）。" }
theorem fault_Outdated_0_0245_ok :
    fault_Outdated_0_0245.ok law_G0340091 none none = true := by
  decide +kernel

def fault_Outdated_0_0246 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0360001",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 1938 年裁撤／改制之「鐵道部」（現為：交通部（1938年1月1日裁撤併入交通部））。" }
theorem fault_Outdated_0_0246_ok :
    fault_Outdated_0_0246.ok law_G0360001 none none = true := by
  decide +kernel

def fault_Outdated_0_0247 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "G0360001",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍賦權或提及1925–1948年行憲前之「國民政府」。" }
theorem fault_Outdated_0_0247_ok :
    fault_Outdated_0_0247.ok law_G0360001 none none = true := by
  decide +kernel

def fault_Outdated_0_0248 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "G0360001",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍以「英金（英鎊）／庚子賠款」計價發行1930年代鐵路公債。" }
theorem fault_Outdated_0_0248_ok :
    fault_Outdated_0_0248.ok law_G0360001 none none = true := by
  decide +kernel

def fault_Outdated_0_0249 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0360001",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 1938 年裁撤／改制之「鐵道部」（現為：交通部（1938年1月1日裁撤併入交通部））。" }
theorem fault_Outdated_0_0249_ok :
    fault_Outdated_0_0249.ok law_G0360001 none none = true := by
  decide +kernel

def fault_Outdated_0_0250 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "G0360001",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍以「英金（英鎊）／庚子賠款」計價發行1930年代鐵路公債。" }
theorem fault_Outdated_0_0250_ok :
    fault_Outdated_0_0250.ok law_G0360001 none none = true := by
  decide +kernel

end TwLaw.Generated.Faults
