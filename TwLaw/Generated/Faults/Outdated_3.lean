import TwLaw.Kernel.Basic
import TwLaw.Kernel.Index
import TwLaw.Kernel.Fault
import TwLaw.Generated.Laws.PrefixD_6
import TwLaw.Generated.Laws.PrefixE
import TwLaw.Generated.Laws.PrefixF_0
import TwLaw.Generated.Laws.PrefixF_1
import TwLaw.Generated.Laws.PrefixG_0
import TwLaw.Generated.Laws.PrefixG_1
import TwLaw.Generated.Laws.PrefixG_2
import TwLaw.Generated.Laws.PrefixG_3
import TwLaw.Generated.Laws.PrefixG_4
import TwLaw.Generated.Laws.PrefixH_0
import TwLaw.Generated.Laws.PrefixH_1
import TwLaw.Generated.Laws.PrefixH_2
import TwLaw.Generated.Laws.PrefixI_0
import TwLaw.Generated.Laws.PrefixI_1
import TwLaw.Generated.Laws.PrefixJ_0
import TwLaw.Generated.Laws.PrefixJ_1
import TwLaw.Generated.Laws.PrefixJ_2
import TwLaw.Generated.Laws.PrefixJ_3
import TwLaw.Generated.Laws.PrefixJ_4
import TwLaw.Generated.Laws.PrefixK_0
import TwLaw.Generated.Laws.PrefixK_1
import TwLaw.Generated.Laws.PrefixK_2
import TwLaw.Generated.Laws.PrefixK_3
import TwLaw.Generated.Laws.PrefixK_4
import TwLaw.Generated.Laws.PrefixL_0
import TwLaw.Generated.Laws.PrefixL_1
import TwLaw.Generated.Laws.PrefixM_0

/-! Kernel-proved fault certificates: Outdated_3 (250 faults). -/

namespace TwLaw.Generated.Faults
open TwLaw.Generated.Laws

def fault_Outdated_3_0001 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0090015",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_3_0001_ok :
    fault_Outdated_3_0001.ok law_D0090015 none none = true := by
  decide +kernel

def fault_Outdated_3_0002 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0090016",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_3_0002_ok :
    fault_Outdated_3_0002.ok law_D0090016 none none = true := by
  decide +kernel

def fault_Outdated_3_0003 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0090016",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_3_0003_ok :
    fault_Outdated_3_0003.ok law_D0090016 none none = true := by
  decide +kernel

def fault_Outdated_3_0004 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0120015",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_3_0004_ok :
    fault_Outdated_3_0004.ok law_D0120015 none none = true := by
  decide +kernel

def fault_Outdated_3_0005 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0130015",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2014 年裁撤／改制之「行政院原住民族委員會」（現為：原住民族委員會（2014年3月26日去行政院銜改制））。" }
theorem fault_Outdated_3_0005_ok :
    fault_Outdated_3_0005.ok law_D0130015 none none = true := by
  decide +kernel

def fault_Outdated_3_0006 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "D0130042",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍使用1940年代舊幣制用語「國幣」（紙幣／硬幣舊稱）。" }
theorem fault_Outdated_3_0006_ok :
    fault_Outdated_3_0006.ok law_D0130042 none none = true := by
  decide +kernel

def fault_Outdated_3_0007 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "D0140002",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院客家委員會」（現為：客家委員會（2012年1月1日改制去行政院銜））。" }
theorem fault_Outdated_3_0007_ok :
    fault_Outdated_3_0007.ok law_D0140002 none none = true := by
  decide +kernel

def fault_Outdated_3_0008 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "D0140024",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍使用1940年代舊幣制用語「國幣」（紙幣／硬幣舊稱）。" }
theorem fault_Outdated_3_0008_ok :
    fault_Outdated_3_0008.ok law_D0140024 none none = true := by
  decide +kernel

def fault_Outdated_3_0009 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "E0000021",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2019 年裁撤／改制之「北美事務協調委員會」（現為：臺灣美國事務委員會（2019年6月6日更名））。" }
theorem fault_Outdated_3_0009_ok :
    fault_Outdated_3_0009.ok law_E0000021 none none = true := by
  decide +kernel

def fault_Outdated_3_0010 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "E0020024",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍使用1940年代舊幣制用語「國幣」（紙幣／硬幣舊稱）。" }
theorem fault_Outdated_3_0010_ok :
    fault_Outdated_3_0010.ok law_E0020024 none none = true := by
  decide +kernel

def fault_Outdated_3_0011 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "E0040026",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍使用1940年代舊幣制用語「國幣」（紙幣／硬幣舊稱）。" }
theorem fault_Outdated_3_0011_ok :
    fault_Outdated_3_0011.ok law_E0040026 none none = true := by
  decide +kernel

def fault_Outdated_3_0012 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "F0000034",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院國軍退除役官兵輔導委員會」（現為：國軍退除役官兵輔導委員會（2013年11月1日更名改制））。" }
theorem fault_Outdated_3_0012_ok :
    fault_Outdated_3_0012.ok law_F0000034 none none = true := by
  decide +kernel

def fault_Outdated_3_0013 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "F0000035",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院國軍退除役官兵輔導委員會」（現為：國軍退除役官兵輔導委員會（2013年11月1日更名改制））。" }
theorem fault_Outdated_3_0013_ok :
    fault_Outdated_3_0013.ok law_F0000035 none none = true := by
  decide +kernel

def fault_Outdated_3_0014 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "F0010070",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍使用1940年代舊幣制用語「國幣」（紙幣／硬幣舊稱）。" }
theorem fault_Outdated_3_0014_ok :
    fault_Outdated_3_0014.ok law_F0010070 none none = true := by
  decide +kernel

def fault_Outdated_3_0015 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "F0030011",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「國防部後備司令部」（現為：國防部全民防衛動員署後備指揮部（2013年改制後備指揮部））。" }
theorem fault_Outdated_3_0015_ok :
    fault_Outdated_3_0015.ok law_F0030011 none none = true := by
  decide +kernel

def fault_Outdated_3_0016 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "F0030011",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「國防部憲兵司令部」（現為：國防部憲兵指揮部（2013年1月1日改制））。" }
theorem fault_Outdated_3_0016_ok :
    fault_Outdated_3_0016.ok law_F0030011 none none = true := by
  decide +kernel

def fault_Outdated_3_0017 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "F0030034",
    srcArt := "13",
    srcLoc := some { artIdx := 12, artNo := "13" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院國軍退除役官兵輔導委員會」（現為：國軍退除役官兵輔導委員會（2013年11月1日更名改制））。" }
theorem fault_Outdated_3_0017_ok :
    fault_Outdated_3_0017.ok law_F0030034 none none = true := by
  decide +kernel

def fault_Outdated_3_0018 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "F0030034",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「國防部後備司令部」（現為：國防部全民防衛動員署後備指揮部（2013年改制後備指揮部））。" }
theorem fault_Outdated_3_0018_ok :
    fault_Outdated_3_0018.ok law_F0030034 none none = true := by
  decide +kernel

def fault_Outdated_3_0019 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "F0040021",
    srcArt := "63",
    srcLoc := some { artIdx := 62, artNo := "63" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 條文仍規定「三民主義」作為立國／勳章／社團規範準則。" }
theorem fault_Outdated_3_0019_ok :
    fault_Outdated_3_0019.ok law_F0040021 none none = true := by
  decide +kernel

def fault_Outdated_3_0020 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "F0040025",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2025 年裁撤／改制之「教育部體育署」（現為：運動部（2025年9月9日升格改制））。" }
theorem fault_Outdated_3_0020_ok :
    fault_Outdated_3_0020.ok law_F0040025 none none = true := by
  decide +kernel

def fault_Outdated_3_0021 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "F0040029",
    srcArt := "20",
    srcLoc := some { artIdx := 19, artNo := "20" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「內政部役政署」（現為：內政部役政司／替代役訓練及管理中心（2023年9月20日改制））。" }
theorem fault_Outdated_3_0021_ok :
    fault_Outdated_3_0021.ok law_F0040029 none none = true := by
  decide +kernel

def fault_Outdated_3_0022 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "F0070015",
    srcArt := "14",
    srcLoc := some { artIdx := 13, artNo := "14" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「國防部後備司令部」（現為：國防部全民防衛動員署後備指揮部（2013年改制後備指揮部））。" }
theorem fault_Outdated_3_0022_ok :
    fault_Outdated_3_0022.ok law_F0070015 none none = true := by
  decide +kernel

def fault_Outdated_3_0023 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "F0070015",
    srcArt := "14",
    srcLoc := some { artIdx := 13, artNo := "14" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「國防部憲兵司令部」（現為：國防部憲兵指揮部（2013年1月1日改制））。" }
theorem fault_Outdated_3_0023_ok :
    fault_Outdated_3_0023.ok law_F0070015 none none = true := by
  decide +kernel

def fault_Outdated_3_0024 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "F0070015",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院海岸巡防署」（現為：海洋委員會海巡署（2018年4月28日改隸海洋委員會））。" }
theorem fault_Outdated_3_0024_ok :
    fault_Outdated_3_0024.ok law_F0070015 none none = true := by
  decide +kernel

def fault_Outdated_3_0025 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "F0070015",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_3_0025_ok :
    fault_Outdated_3_0025.ok law_F0070015 none none = true := by
  decide +kernel

def fault_Outdated_3_0026 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "F0070015",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部公路總局」（現為：交通部公路局（2023年9月15日改制））。" }
theorem fault_Outdated_3_0026_ok :
    fault_Outdated_3_0026.ok law_F0070015 none none = true := by
  decide +kernel

def fault_Outdated_3_0027 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "F0070015",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部中央氣象局」（現為：交通部中央氣象署（2023年9月15日升格改制））。" }
theorem fault_Outdated_3_0027_ok :
    fault_Outdated_3_0027.ok law_F0070015 none none = true := by
  decide +kernel

def fault_Outdated_3_0028 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "F0070021",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_3_0028_ok :
    fault_Outdated_3_0028.ok law_F0070021 none none = true := by
  decide +kernel

def fault_Outdated_3_0029 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "F0070021",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_3_0029_ok :
    fault_Outdated_3_0029.ok law_F0070021 none none = true := by
  decide +kernel

def fault_Outdated_3_0030 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "F0080001",
    srcArt := "22",
    srcLoc := some { artIdx := 21, artNo := "22" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「國防部總政治作戰局」（現為：國防部政治作戰局（2013年1月1日改制））。" }
theorem fault_Outdated_3_0030_ok :
    fault_Outdated_3_0030.ok law_F0080001 none none = true := by
  decide +kernel

def fault_Outdated_3_0031 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "F0080001",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「國防部總政治作戰局」（現為：國防部政治作戰局（2013年1月1日改制））。" }
theorem fault_Outdated_3_0031_ok :
    fault_Outdated_3_0031.ok law_F0080001 none none = true := by
  decide +kernel

def fault_Outdated_3_0032 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "F0120020",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院衛生署」（現為：衛生福利部（2013年7月23日升格改制））。" }
theorem fault_Outdated_3_0032_ok :
    fault_Outdated_3_0032.ok law_F0120020 none none = true := by
  decide +kernel

def fault_Outdated_3_0033 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "F0140019",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「內政部營建署」（現為：內政部國土管理署／國家公園署（2023年9月20日分拆改制））。" }
theorem fault_Outdated_3_0033_ok :
    fault_Outdated_3_0033.ok law_F0140019 none none = true := by
  decide +kernel

def fault_Outdated_3_0034 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "F0150003",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院國軍退除役官兵輔導委員會」（現為：國軍退除役官兵輔導委員會（2013年11月1日更名改制））。" }
theorem fault_Outdated_3_0034_ok :
    fault_Outdated_3_0034.ok law_F0150003 none none = true := by
  decide +kernel

def fault_Outdated_3_0035 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "F0150004",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院國軍退除役官兵輔導委員會」（現為：國軍退除役官兵輔導委員會（2013年11月1日更名改制））。" }
theorem fault_Outdated_3_0035_ok :
    fault_Outdated_3_0035.ok law_F0150004 none none = true := by
  decide +kernel

def fault_Outdated_3_0036 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "F0150008",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院國軍退除役官兵輔導委員會」（現為：國軍退除役官兵輔導委員會（2013年11月1日更名改制））。" }
theorem fault_Outdated_3_0036_ok :
    fault_Outdated_3_0036.ok law_F0150008 none none = true := by
  decide +kernel

def fault_Outdated_3_0037 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "F0150008",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院人事行政局」（現為：行政院人事行政總處（2012年2月6日改制））。" }
theorem fault_Outdated_3_0037_ok :
    fault_Outdated_3_0037.ok law_F0150008 none none = true := by
  decide +kernel

def fault_Outdated_3_0038 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "F0150008",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院人事行政局」（現為：行政院人事行政總處（2012年2月6日改制））。" }
theorem fault_Outdated_3_0038_ok :
    fault_Outdated_3_0038.ok law_F0150008 none none = true := by
  decide +kernel

def fault_Outdated_3_0039 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "F0150010",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院國軍退除役官兵輔導委員會」（現為：國軍退除役官兵輔導委員會（2013年11月1日更名改制））。" }
theorem fault_Outdated_3_0039_ok :
    fault_Outdated_3_0039.ok law_F0150010 none none = true := by
  decide +kernel

def fault_Outdated_3_0040 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "F0150033",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院國軍退除役官兵輔導委員會」（現為：國軍退除役官兵輔導委員會（2013年11月1日更名改制））。" }
theorem fault_Outdated_3_0040_ok :
    fault_Outdated_3_0040.ok law_F0150033 none none = true := by
  decide +kernel

def fault_Outdated_3_0041 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "F0150111",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍使用1940年代舊幣制用語「國幣」（紙幣／硬幣舊稱）。" }
theorem fault_Outdated_3_0041_ok :
    fault_Outdated_3_0041.ok law_F0150111 none none = true := by
  decide +kernel

def fault_Outdated_3_0042 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0300020",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「最高法院檢察署」（現為：最高檢察署（2018年5月25日法院組織法修正更名））。" }
theorem fault_Outdated_3_0042_ok :
    fault_Outdated_3_0042.ok law_G0300020 none none = true := by
  decide +kernel

def fault_Outdated_3_0043 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "G0300050",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍使用1940年代舊幣制用語「國幣」（紙幣／硬幣舊稱）。" }
theorem fault_Outdated_3_0043_ok :
    fault_Outdated_3_0043.ok law_G0300050 none none = true := by
  decide +kernel

def fault_Outdated_3_0044 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0310042",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院金融監督管理委員會」（現為：金融監督管理委員會（2012年7月1日改制））。" }
theorem fault_Outdated_3_0044_ok :
    fault_Outdated_3_0044.ok law_G0310042 none none = true := by
  decide +kernel

def fault_Outdated_3_0045 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "G0320029",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 14 年之法定截止期限：民國 101 年（西元 2012 年）前之作為義務。" }
theorem fault_Outdated_3_0045_ok :
    fault_Outdated_3_0045.ok law_G0320029 none none = true := by
  decide +kernel

def fault_Outdated_3_0046 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0330016",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「經濟部工業局」（現為：經濟部產業發展署／產業園區管理局（2023年9月26日改制））。" }
theorem fault_Outdated_3_0046_ok :
    fault_Outdated_3_0046.ok law_G0330016 none none = true := by
  decide +kernel

def fault_Outdated_3_0047 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0330016",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「經濟部能源局」（現為：經濟部能源署（2023年9月26日改制））。" }
theorem fault_Outdated_3_0047_ok :
    fault_Outdated_3_0047.ok law_G0330016 none none = true := by
  decide +kernel

def fault_Outdated_3_0048 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0340008",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院金融監督管理委員會」（現為：金融監督管理委員會（2012年7月1日改制））。" }
theorem fault_Outdated_3_0048_ok :
    fault_Outdated_3_0048.ok law_G0340008 none none = true := by
  decide +kernel

def fault_Outdated_3_0049 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0340008",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院金融監督管理委員會」（現為：金融監督管理委員會（2012年7月1日改制））。" }
theorem fault_Outdated_3_0049_ok :
    fault_Outdated_3_0049.ok law_G0340008 none none = true := by
  decide +kernel

def fault_Outdated_3_0050 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0340018",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院海岸巡防署」（現為：海洋委員會海巡署（2018年4月28日改隸海洋委員會））。" }
theorem fault_Outdated_3_0050_ok :
    fault_Outdated_3_0050.ok law_G0340018 none none = true := by
  decide +kernel

def fault_Outdated_3_0051 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0340033",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_3_0051_ok :
    fault_Outdated_3_0051.ok law_G0340033 none none = true := by
  decide +kernel

def fault_Outdated_3_0052 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0340051",
    srcArt := "86",
    srcLoc := some { artIdx := 100, artNo := "86" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「經濟部工業局」（現為：經濟部產業發展署／產業園區管理局（2023年9月26日改制））。" }
theorem fault_Outdated_3_0052_ok :
    fault_Outdated_3_0052.ok law_G0340051 none none = true := by
  decide +kernel

def fault_Outdated_3_0053 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0340058",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2014 年裁撤／改制之「行政院勞工委員會」（現為：勞動部（2014年2月17日升格改制））。" }
theorem fault_Outdated_3_0053_ok :
    fault_Outdated_3_0053.ok law_G0340058 none none = true := by
  decide +kernel

def fault_Outdated_3_0054 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0340077",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「經濟部國際貿易局」（現為：經濟部國際貿易署（2023年9月26日改制））。" }
theorem fault_Outdated_3_0054_ok :
    fault_Outdated_3_0054.ok law_G0340077 none none = true := by
  decide +kernel

def fault_Outdated_3_0055 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0340097",
    srcArt := "36",
    srcLoc := some { artIdx := 35, artNo := "36" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[歷史／過渡／更名銜接條款] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_3_0055_ok :
    fault_Outdated_3_0055.ok law_G0340097 none none = true := by
  decide +kernel

def fault_Outdated_3_0056 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0340097",
    srcArt := "41",
    srcLoc := some { artIdx := 40, artNo := "41" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省（市）政府」（現為：直轄市及縣（市）政府（1998年精省、2018–2019年兩省政府均已去任務化））。" }
theorem fault_Outdated_3_0056_ok :
    fault_Outdated_3_0056.ok law_G0340097 none none = true := by
  decide +kernel

def fault_Outdated_3_0057 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "G0340147",
    srcArt := "39",
    srcLoc := some { artIdx := 38, artNo := "39" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 7 年之法定截止期限：民國 108 年（西元 2019 年）前之作為義務。" }
theorem fault_Outdated_3_0057_ok :
    fault_Outdated_3_0057.ok law_G0340147 none none = true := by
  decide +kernel

def fault_Outdated_3_0058 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "G0340147",
    srcArt := "44",
    srcLoc := some { artIdx := 43, artNo := "44" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 6 年之法定截止期限：民國 109 年（西元 2020 年）前之作為義務。" }
theorem fault_Outdated_3_0058_ok :
    fault_Outdated_3_0058.ok law_G0340147 none none = true := by
  decide +kernel

def fault_Outdated_3_0059 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0340153",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「經濟部能源局」（現為：經濟部能源署（2023年9月26日改制））。" }
theorem fault_Outdated_3_0059_ok :
    fault_Outdated_3_0059.ok law_G0340153 none none = true := by
  decide +kernel

def fault_Outdated_3_0060 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0370002",
    srcArt := "31",
    srcLoc := some { artIdx := 30, artNo := "31" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省政府」（現為：1998年精省虛級化，臺灣省政府（2018）及福建省政府（2019）均已去任務化）。" }
theorem fault_Outdated_3_0060_ok :
    fault_Outdated_3_0060.ok law_G0370002 none none = true := by
  decide +kernel

def fault_Outdated_3_0061 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0370002",
    srcArt := "31",
    srcLoc := some { artIdx := 30, artNo := "31" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省諮議會」（現為：2018年去任務化）。" }
theorem fault_Outdated_3_0061_ok :
    fault_Outdated_3_0061.ok law_G0370002 none none = true := by
  decide +kernel

def fault_Outdated_3_0062 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0370002",
    srcArt := "32",
    srcLoc := some { artIdx := 31, artNo := "32" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省諮議會」（現為：2018年去任務化）。" }
theorem fault_Outdated_3_0062_ok :
    fault_Outdated_3_0062.ok law_G0370002 none none = true := by
  decide +kernel

def fault_Outdated_3_0063 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0370013",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_3_0063_ok :
    fault_Outdated_3_0063.ok law_G0370013 none none = true := by
  decide +kernel

def fault_Outdated_3_0064 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0370013",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_3_0064_ok :
    fault_Outdated_3_0064.ok law_G0370013 none none = true := by
  decide +kernel

def fault_Outdated_3_0065 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0370013",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省政府」（現為：1998年精省虛級化，臺灣省政府（2018）及福建省政府（2019）均已去任務化）。" }
theorem fault_Outdated_3_0065_ok :
    fault_Outdated_3_0065.ok law_G0370013 none none = true := by
  decide +kernel

def fault_Outdated_3_0066 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0370020",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「臺灣省政府」（現為：去任務化，業務與預算歸零移交中央各部會（2018年7月1日））。" }
theorem fault_Outdated_3_0066_ok :
    fault_Outdated_3_0066.ok law_G0370020 none none = true := by
  decide +kernel

def fault_Outdated_3_0067 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0370020",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省政府」（現為：1998年精省虛級化，臺灣省政府（2018）及福建省政府（2019）均已去任務化）。" }
theorem fault_Outdated_3_0067_ok :
    fault_Outdated_3_0067.ok law_G0370020 none none = true := by
  decide +kernel

def fault_Outdated_3_0068 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "G0370020",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 27 年之法定截止期限：民國 88 年（西元 1999 年）前之作為義務。" }
theorem fault_Outdated_3_0068_ok :
    fault_Outdated_3_0068.ok law_G0370020 none none = true := by
  decide +kernel

def fault_Outdated_3_0069 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "G0370020",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 26 年之法定截止期限：民國 89 年（西元 2000 年）前之作為義務。" }
theorem fault_Outdated_3_0069_ok :
    fault_Outdated_3_0069.ok law_G0370020 none none = true := by
  decide +kernel

def fault_Outdated_3_0070 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0370020",
    srcArt := "16",
    srcLoc := some { artIdx := 15, artNo := "16" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省政府」（現為：1998年精省虛級化，臺灣省政府（2018）及福建省政府（2019）均已去任務化）。" }
theorem fault_Outdated_3_0070_ok :
    fault_Outdated_3_0070.ok law_G0370020 none none = true := by
  decide +kernel

def fault_Outdated_3_0071 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0370020",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[歷史／過渡／更名銜接條款] 條文仍出現已於 2018 年裁撤／改制之「省政府」（現為：1998年精省虛級化，臺灣省政府（2018）及福建省政府（2019）均已去任務化）。" }
theorem fault_Outdated_3_0071_ok :
    fault_Outdated_3_0071.ok law_G0370020 none none = true := by
  decide +kernel

def fault_Outdated_3_0072 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0370020",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[歷史／過渡／更名銜接條款] 條文仍出現已於 2018 年裁撤／改制之「省政府」（現為：1998年精省虛級化，臺灣省政府（2018）及福建省政府（2019）均已去任務化）。" }
theorem fault_Outdated_3_0072_ok :
    fault_Outdated_3_0072.ok law_G0370020 none none = true := by
  decide +kernel

def fault_Outdated_3_0073 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0370020",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[歷史／過渡／更名銜接條款] 條文仍出現已於 2018 年裁撤／改制之「省政府」（現為：1998年精省虛級化，臺灣省政府（2018）及福建省政府（2019）均已去任務化）。" }
theorem fault_Outdated_3_0073_ok :
    fault_Outdated_3_0073.ok law_G0370020 none none = true := by
  decide +kernel

def fault_Outdated_3_0074 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0370020",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[歷史／過渡／更名銜接條款] 條文仍出現已於 2018 年裁撤／改制之「省政府」（現為：1998年精省虛級化，臺灣省政府（2018）及福建省政府（2019）均已去任務化）。" }
theorem fault_Outdated_3_0074_ok :
    fault_Outdated_3_0074.ok law_G0370020 none none = true := by
  decide +kernel

def fault_Outdated_3_0075 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0370020",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省政府」（現為：1998年精省虛級化，臺灣省政府（2018）及福建省政府（2019）均已去任務化）。" }
theorem fault_Outdated_3_0075_ok :
    fault_Outdated_3_0075.ok law_G0370020 none none = true := by
  decide +kernel

def fault_Outdated_3_0076 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0370020",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「臺灣省諮議會」（現為：去任務化，人員與業務移交立法院等（2018年7月1日））。" }
theorem fault_Outdated_3_0076_ok :
    fault_Outdated_3_0076.ok law_G0370020 none none = true := by
  decide +kernel

def fault_Outdated_3_0077 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0370020",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省政府」（現為：1998年精省虛級化，臺灣省政府（2018）及福建省政府（2019）均已去任務化）。" }
theorem fault_Outdated_3_0077_ok :
    fault_Outdated_3_0077.ok law_G0370020 none none = true := by
  decide +kernel

def fault_Outdated_3_0078 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0380025",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2022 年裁撤／改制之「科技部」（現為：國家科學及技術委員會（2022年7月27日改制））。" }
theorem fault_Outdated_3_0078_ok :
    fault_Outdated_3_0078.ok law_G0380025 none none = true := by
  decide +kernel

def fault_Outdated_3_0079 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0380025",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部公路總局」（現為：交通部公路局（2023年9月15日改制））。" }
theorem fault_Outdated_3_0079_ok :
    fault_Outdated_3_0079.ok law_G0380025 none none = true := by
  decide +kernel

def fault_Outdated_3_0080 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0380027",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省（市）政府」（現為：直轄市及縣（市）政府（1998年精省、2018–2019年兩省政府均已去任務化））。" }
theorem fault_Outdated_3_0080_ok :
    fault_Outdated_3_0080.ok law_G0380027 none none = true := by
  decide +kernel

def fault_Outdated_3_0081 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0380054",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院金融監督管理委員會」（現為：金融監督管理委員會（2012年7月1日改制））。" }
theorem fault_Outdated_3_0081_ok :
    fault_Outdated_3_0081.ok law_G0380054 none none = true := by
  decide +kernel

def fault_Outdated_3_0082 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0380133",
    srcArt := "15",
    srcLoc := some { artIdx := 14, artNo := "15" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省（市）政府」（現為：直轄市及縣（市）政府（1998年精省、2018–2019年兩省政府均已去任務化））。" }
theorem fault_Outdated_3_0082_ok :
    fault_Outdated_3_0082.ok law_G0380133 none none = true := by
  decide +kernel

def fault_Outdated_3_0083 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0380179",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院金融監督管理委員會」（現為：金融監督管理委員會（2012年7月1日改制））。" }
theorem fault_Outdated_3_0083_ok :
    fault_Outdated_3_0083.ok law_G0380179 none none = true := by
  decide +kernel

def fault_Outdated_3_0084 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0380179",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院金融監督管理委員會」（現為：金融監督管理委員會（2012年7月1日改制））。" }
theorem fault_Outdated_3_0084_ok :
    fault_Outdated_3_0084.ok law_G0380179 none none = true := by
  decide +kernel

def fault_Outdated_3_0085 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0380202",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院金融監督管理委員會」（現為：金融監督管理委員會（2012年7月1日改制））。" }
theorem fault_Outdated_3_0085_ok :
    fault_Outdated_3_0085.ok law_G0380202 none none = true := by
  decide +kernel

def fault_Outdated_3_0086 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0390077",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院金融監督管理委員會」（現為：金融監督管理委員會（2012年7月1日改制））。" }
theorem fault_Outdated_3_0086_ok :
    fault_Outdated_3_0086.ok law_G0390077 none none = true := by
  decide +kernel

def fault_Outdated_3_0087 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0400015",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2004 年裁撤／改制之「財政部證券暨期貨管理委員會」（現為：金融監督管理委員會證券期貨局（2004年7月1日改隸））。" }
theorem fault_Outdated_3_0087_ok :
    fault_Outdated_3_0087.ok law_G0400015 none none = true := by
  decide +kernel

def fault_Outdated_3_0088 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0400028",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2004 年裁撤／改制之「財政部證券暨期貨管理委員會」（現為：金融監督管理委員會證券期貨局（2004年7月1日改隸））。" }
theorem fault_Outdated_3_0088_ok :
    fault_Outdated_3_0088.ok law_G0400028 none none = true := by
  decide +kernel

def fault_Outdated_3_0089 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0400074",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院金融監督管理委員會」（現為：金融監督管理委員會（2012年7月1日改制））。" }
theorem fault_Outdated_3_0089_ok :
    fault_Outdated_3_0089.ok law_G0400074 none none = true := by
  decide +kernel

def fault_Outdated_3_0090 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "G0400081",
    srcArt := "5-2",
    srcLoc := some { artIdx := 8, artNo := "5-2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 18 年之法定截止期限：民國 97 年（西元 2008 年）前之作為義務。" }
theorem fault_Outdated_3_0090_ok :
    fault_Outdated_3_0090.ok law_G0400081 none none = true := by
  decide +kernel

def fault_Outdated_3_0091 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0400095",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院金融監督管理委員會」（現為：金融監督管理委員會（2012年7月1日改制））。" }
theorem fault_Outdated_3_0091_ok :
    fault_Outdated_3_0091.ok law_G0400095 none none = true := by
  decide +kernel

def fault_Outdated_3_0092 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0400096",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院金融監督管理委員會」（現為：金融監督管理委員會（2012年7月1日改制））。" }
theorem fault_Outdated_3_0092_ok :
    fault_Outdated_3_0092.ok law_G0400096 none none = true := by
  decide +kernel

def fault_Outdated_3_0093 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0400099",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院金融監督管理委員會」（現為：金融監督管理委員會（2012年7月1日改制））。" }
theorem fault_Outdated_3_0093_ok :
    fault_Outdated_3_0093.ok law_G0400099 none none = true := by
  decide +kernel

def fault_Outdated_3_0094 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0400124",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院金融監督管理委員會」（現為：金融監督管理委員會（2012年7月1日改制））。" }
theorem fault_Outdated_3_0094_ok :
    fault_Outdated_3_0094.ok law_G0400124 none none = true := by
  decide +kernel

def fault_Outdated_3_0095 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "G0400147",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院金融監督管理委員會」（現為：金融監督管理委員會（2012年7月1日改制））。" }
theorem fault_Outdated_3_0095_ok :
    fault_Outdated_3_0095.ok law_G0400147 none none = true := by
  decide +kernel

def fault_Outdated_3_0096 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "G0440001",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍使用1940年代舊幣制用語「國幣」（紙幣／硬幣舊稱）。" }
theorem fault_Outdated_3_0096_ok :
    fault_Outdated_3_0096.ok law_G0440001 none none = true := by
  decide +kernel

def fault_Outdated_3_0097 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "G0440001",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍使用1940年代舊幣制用語「國幣」（紙幣／硬幣舊稱）。" }
theorem fault_Outdated_3_0097_ok :
    fault_Outdated_3_0097.ok law_G0440001 none none = true := by
  decide +kernel

def fault_Outdated_3_0098 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "H0000158",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2025 年裁撤／改制之「教育部體育署」（現為：運動部（2025年9月9日升格改制））。" }
theorem fault_Outdated_3_0098_ok :
    fault_Outdated_3_0098.ok law_H0000158 none none = true := by
  decide +kernel

def fault_Outdated_3_0099 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "H0000179",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 6 年之法定截止期限：民國 109 年（西元 2020 年）前之作為義務。" }
theorem fault_Outdated_3_0099_ok :
    fault_Outdated_3_0099.ok law_H0000179 none none = true := by
  decide +kernel

def fault_Outdated_3_0100 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "H0000179",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 6 年之法定截止期限：民國 109 年（西元 2020 年）前之作為義務。" }
theorem fault_Outdated_3_0100_ok :
    fault_Outdated_3_0100.ok law_H0000179 none none = true := by
  decide +kernel

def fault_Outdated_3_0101 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "H0010041",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2025 年裁撤／改制之「教育部體育署」（現為：運動部（2025年9月9日升格改制））。" }
theorem fault_Outdated_3_0101_ok :
    fault_Outdated_3_0101.ok law_H0010041 none none = true := by
  decide +kernel

def fault_Outdated_3_0102 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "H0020049",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院主計處」（現為：行政院主計總處（2012年2月6日改制））。" }
theorem fault_Outdated_3_0102_ok :
    fault_Outdated_3_0102.ok law_H0020049 none none = true := by
  decide +kernel

def fault_Outdated_3_0103 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "H0030052",
    srcArt := "19",
    srcLoc := some { artIdx := 18, artNo := "19" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院大陸委員會」（現為：大陸委員會（2018年7月2日改制更名））。" }
theorem fault_Outdated_3_0103_ok :
    fault_Outdated_3_0103.ok law_H0030052 none none = true := by
  decide +kernel

def fault_Outdated_3_0104 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "H0070022",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2022 年裁撤／改制之「科技部」（現為：國家科學及技術委員會（2022年7月27日改制））。" }
theorem fault_Outdated_3_0104_ok :
    fault_Outdated_3_0104.ok law_H0070022 none none = true := by
  decide +kernel

def fault_Outdated_3_0105 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "H0070022",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2022 年裁撤／改制之「科技部」（現為：國家科學及技術委員會（2022年7月27日改制））。" }
theorem fault_Outdated_3_0105_ok :
    fault_Outdated_3_0105.ok law_H0070022 none none = true := by
  decide +kernel

def fault_Outdated_3_0106 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "H0070024",
    srcArt := "19",
    srcLoc := some { artIdx := 18, artNo := "19" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院大陸委員會」（現為：大陸委員會（2018年7月2日改制更名））。" }
theorem fault_Outdated_3_0106_ok :
    fault_Outdated_3_0106.ok law_H0070024 none none = true := by
  decide +kernel

def fault_Outdated_3_0107 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "H0120005",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院體育委員會」（現為：2013年併入教育部體育署；2025年9月9日升格改制運動部）。" }
theorem fault_Outdated_3_0107_ok :
    fault_Outdated_3_0107.ok law_H0120005 none none = true := by
  decide +kernel

def fault_Outdated_3_0108 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "H0120005",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院體育委員會」（現為：2013年併入教育部體育署；2025年9月9日升格改制運動部）。" }
theorem fault_Outdated_3_0108_ok :
    fault_Outdated_3_0108.ok law_H0120005 none none = true := by
  decide +kernel

def fault_Outdated_3_0109 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "H0120005",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_3_0109_ok :
    fault_Outdated_3_0109.ok law_H0120005 none none = true := by
  decide +kernel

def fault_Outdated_3_0110 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "H0120005",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_3_0110_ok :
    fault_Outdated_3_0110.ok law_H0120005 none none = true := by
  decide +kernel

def fault_Outdated_3_0111 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "H0120005",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[歷史／過渡／更名銜接條款] 條文仍出現已於 2013 年裁撤／改制之「行政院體育委員會」（現為：2013年併入教育部體育署；2025年9月9日升格改制運動部）。" }
theorem fault_Outdated_3_0111_ok :
    fault_Outdated_3_0111.ok law_H0120005 none none = true := by
  decide +kernel

def fault_Outdated_3_0112 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "H0120005",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院體育委員會」（現為：2013年併入教育部體育署；2025年9月9日升格改制運動部）。" }
theorem fault_Outdated_3_0112_ok :
    fault_Outdated_3_0112.ok law_H0120005 none none = true := by
  decide +kernel

def fault_Outdated_3_0113 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "H0120005",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院體育委員會」（現為：2013年併入教育部體育署；2025年9月9日升格改制運動部）。" }
theorem fault_Outdated_3_0113_ok :
    fault_Outdated_3_0113.ok law_H0120005 none none = true := by
  decide +kernel

def fault_Outdated_3_0114 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "H0120026",
    srcArt := "16",
    srcLoc := some { artIdx := 15, artNo := "16" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2025 年裁撤／改制之「教育部體育署」（現為：運動部（2025年9月9日升格改制））。" }
theorem fault_Outdated_3_0114_ok :
    fault_Outdated_3_0114.ok law_H0120026 none none = true := by
  decide +kernel

def fault_Outdated_3_0115 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "H0120092",
    srcArt := "14",
    srcLoc := some { artIdx := 13, artNo := "14" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部中央氣象局」（現為：交通部中央氣象署（2023年9月15日升格改制））。" }
theorem fault_Outdated_3_0115_ok :
    fault_Outdated_3_0115.ok law_H0120092 none none = true := by
  decide +kernel

def fault_Outdated_3_0116 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "H0150027",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2015 年裁撤／改制之「內政部入出國及移民署」（現為：內政部移民署（2015年1月2日更名改制））。" }
theorem fault_Outdated_3_0116_ok :
    fault_Outdated_3_0116.ok law_H0150027 none none = true := by
  decide +kernel

def fault_Outdated_3_0117 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "H0150052",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2022 年裁撤／改制之「科技部」（現為：國家科學及技術委員會（2022年7月27日改制））。" }
theorem fault_Outdated_3_0117_ok :
    fault_Outdated_3_0117.ok law_H0150052 none none = true := by
  decide +kernel

def fault_Outdated_3_0118 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "H0160007",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「經濟部國際貿易局」（現為：經濟部國際貿易署（2023年9月26日改制））。" }
theorem fault_Outdated_3_0118_ok :
    fault_Outdated_3_0118.ok law_H0160007 none none = true := by
  decide +kernel

def fault_Outdated_3_0119 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "H0160070",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍使用1940年代舊幣制用語「國幣」（紙幣／硬幣舊稱）。" }
theorem fault_Outdated_3_0119_ok :
    fault_Outdated_3_0119.ok law_H0160070 none none = true := by
  decide +kernel

def fault_Outdated_3_0120 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "H0160079",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「經濟部國際貿易局」（現為：經濟部國際貿易署（2023年9月26日改制））。" }
theorem fault_Outdated_3_0120_ok :
    fault_Outdated_3_0120.ok law_H0160079 none none = true := by
  decide +kernel

def fault_Outdated_3_0121 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "H0160080",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「經濟部國際貿易局」（現為：經濟部國際貿易署（2023年9月26日改制））。" }
theorem fault_Outdated_3_0121_ok :
    fault_Outdated_3_0121.ok law_H0160080 none none = true := by
  decide +kernel

def fault_Outdated_3_0122 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "H0170011",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院文化建設委員會」（現為：文化部（2012年5月20日改制））。" }
theorem fault_Outdated_3_0122_ok :
    fault_Outdated_3_0122.ok law_H0170011 none none = true := by
  decide +kernel

def fault_Outdated_3_0123 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "H0170025",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院文化建設委員會」（現為：文化部（2012年5月20日改制））。" }
theorem fault_Outdated_3_0123_ok :
    fault_Outdated_3_0123.ok law_H0170025 none none = true := by
  decide +kernel

def fault_Outdated_3_0124 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "H0170068",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院文化建設委員會」（現為：文化部（2012年5月20日改制））。" }
theorem fault_Outdated_3_0124_ok :
    fault_Outdated_3_0124.ok law_H0170068 none none = true := by
  decide +kernel

def fault_Outdated_3_0125 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "I0010004",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 1980 年裁撤／改制之「司法行政部」（現為：法務部（1980年7月1日審檢分隸改制更名為法務部））。" }
theorem fault_Outdated_3_0125_ok :
    fault_Outdated_3_0125.ok law_I0010004 none none = true := by
  decide +kernel

def fault_Outdated_3_0126 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "I0010004",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 1980 年裁撤／改制之「司法行政部」（現為：法務部（1980年7月1日審檢分隸改制更名為法務部））。" }
theorem fault_Outdated_3_0126_ok :
    fault_Outdated_3_0126.ok law_I0010004 none none = true := by
  decide +kernel

def fault_Outdated_3_0127 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "I0010004",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 1980 年裁撤／改制之「司法行政部」（現為：法務部（1980年7月1日審檢分隸改制更名為法務部））。" }
theorem fault_Outdated_3_0127_ok :
    fault_Outdated_3_0127.ok law_I0010004 none none = true := by
  decide +kernel

def fault_Outdated_3_0128 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "I0010004",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 1980 年裁撤／改制之「司法行政部」（現為：法務部（1980年7月1日審檢分隸改制更名為法務部））。" }
theorem fault_Outdated_3_0128_ok :
    fault_Outdated_3_0128.ok law_I0010004 none none = true := by
  decide +kernel

def fault_Outdated_3_0129 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "I0010004",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 1980 年裁撤／改制之「司法行政部」（現為：法務部（1980年7月1日審檢分隸改制更名為法務部））。" }
theorem fault_Outdated_3_0129_ok :
    fault_Outdated_3_0129.ok law_I0010004 none none = true := by
  decide +kernel

def fault_Outdated_3_0130 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "I0010004",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「最高法院檢察署」（現為：最高檢察署（2018年5月25日法院組織法修正更名））。" }
theorem fault_Outdated_3_0130_ok :
    fault_Outdated_3_0130.ok law_I0010004 none none = true := by
  decide +kernel

def fault_Outdated_3_0131 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "I0010051",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院國軍退除役官兵輔導委員會」（現為：國軍退除役官兵輔導委員會（2013年11月1日更名改制））。" }
theorem fault_Outdated_3_0131_ok :
    fault_Outdated_3_0131.ok law_I0010051 none none = true := by
  decide +kernel

def fault_Outdated_3_0132 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "I0010051",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院衛生署」（現為：衛生福利部（2013年7月23日升格改制））。" }
theorem fault_Outdated_3_0132_ok :
    fault_Outdated_3_0132.ok law_I0010051 none none = true := by
  decide +kernel

def fault_Outdated_3_0133 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "I0010092",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「最高法院檢察署」（現為：最高檢察署（2018年5月25日法院組織法修正更名））。" }
theorem fault_Outdated_3_0133_ok :
    fault_Outdated_3_0133.ok law_I0010092 none none = true := by
  decide +kernel

def fault_Outdated_3_0134 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "I0030021",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「高等法院檢察署」（現為：高等檢察署（2018年5月25日法院組織法修正更名））。" }
theorem fault_Outdated_3_0134_ok :
    fault_Outdated_3_0134.ok law_I0030021 none none = true := by
  decide +kernel

def fault_Outdated_3_0135 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "I0030021",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「地方法院檢察署」（現為：地方檢察署（2018年5月25日法院組織法修正更名））。" }
theorem fault_Outdated_3_0135_ok :
    fault_Outdated_3_0135.ok law_I0030021 none none = true := by
  decide +kernel

def fault_Outdated_3_0136 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "I0030021",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「地方法院檢察署」（現為：地方檢察署（2018年5月25日法院組織法修正更名））。" }
theorem fault_Outdated_3_0136_ok :
    fault_Outdated_3_0136.ok law_I0030021 none none = true := by
  decide +kernel

def fault_Outdated_3_0137 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "I0030021",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「地方法院檢察署」（現為：地方檢察署（2018年5月25日法院組織法修正更名））。" }
theorem fault_Outdated_3_0137_ok :
    fault_Outdated_3_0137.ok law_I0030021 none none = true := by
  decide +kernel

def fault_Outdated_3_0138 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "I0030021",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「高等法院檢察署」（現為：高等檢察署（2018年5月25日法院組織法修正更名））。" }
theorem fault_Outdated_3_0138_ok :
    fault_Outdated_3_0138.ok law_I0030021 none none = true := by
  decide +kernel

def fault_Outdated_3_0139 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "I0040048",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「地方法院檢察署」（現為：地方檢察署（2018年5月25日法院組織法修正更名））。" }
theorem fault_Outdated_3_0139_ok :
    fault_Outdated_3_0139.ok law_I0040048 none none = true := by
  decide +kernel

def fault_Outdated_3_0140 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "I0040055",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院衛生署」（現為：衛生福利部（2013年7月23日升格改制））。" }
theorem fault_Outdated_3_0140_ok :
    fault_Outdated_3_0140.ok law_I0040055 none none = true := by
  decide +kernel

def fault_Outdated_3_0141 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "I0070002",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省政府」（現為：1998年精省虛級化，臺灣省政府（2018）及福建省政府（2019）均已去任務化）。" }
theorem fault_Outdated_3_0141_ok :
    fault_Outdated_3_0141.ok law_I0070002 none none = true := by
  decide +kernel

def fault_Outdated_3_0142 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "I0070004",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省（市）政府」（現為：直轄市及縣（市）政府（1998年精省、2018–2019年兩省政府均已去任務化））。" }
theorem fault_Outdated_3_0142_ok :
    fault_Outdated_3_0142.ok law_I0070004 none none = true := by
  decide +kernel

def fault_Outdated_3_0143 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "I0070009",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2022 年裁撤／改制之「科技部」（現為：國家科學及技術委員會（2022年7月27日改制））。" }
theorem fault_Outdated_3_0143_ok :
    fault_Outdated_3_0143.ok law_I0070009 none none = true := by
  decide +kernel

def fault_Outdated_3_0144 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0000044",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院原子能委員會」（現為：核能安全委員會（2023年9月27日改制））。" }
theorem fault_Outdated_3_0144_ok :
    fault_Outdated_3_0144.ok law_J0000044 none none = true := by
  decide +kernel

def fault_Outdated_3_0145 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0000073",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「臺灣省政府」（現為：去任務化，業務與預算歸零移交中央各部會（2018年7月1日））。" }
theorem fault_Outdated_3_0145_ok :
    fault_Outdated_3_0145.ok law_J0000073 none none = true := by
  decide +kernel

def fault_Outdated_3_0146 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "J0010053",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍使用1940年代舊幣制用語「國幣」（紙幣／硬幣舊稱）。" }
theorem fault_Outdated_3_0146_ok :
    fault_Outdated_3_0146.ok law_J0010053 none none = true := by
  decide +kernel

def fault_Outdated_3_0147 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0020024",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2014 年裁撤／改制之「行政院經濟建設委員會」（現為：國家發展委員會（2014年1月22日與研考會合併改制））。" }
theorem fault_Outdated_3_0147_ok :
    fault_Outdated_3_0147.ok law_J0020024 none none = true := by
  decide +kernel

def fault_Outdated_3_0148 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0020024",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_3_0148_ok :
    fault_Outdated_3_0148.ok law_J0020024 none none = true := by
  decide +kernel

def fault_Outdated_3_0149 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0020024",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院公平交易委員會」（現為：公平交易委員會（2012年2月6日改制為獨立機關並去行政院銜））。" }
theorem fault_Outdated_3_0149_ok :
    fault_Outdated_3_0149.ok law_J0020024 none none = true := by
  decide +kernel

def fault_Outdated_3_0150 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0020024",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院消費者保護委員會」（現為：行政院消費者保護處（2012年1月1日改制併入行政院院本部））。" }
theorem fault_Outdated_3_0150_ok :
    fault_Outdated_3_0150.ok law_J0020024 none none = true := by
  decide +kernel

def fault_Outdated_3_0151 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0030104",
    srcArt := "48",
    srcLoc := some { artIdx := 47, artNo := "48" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2015 年裁撤／改制之「內政部入出國及移民署」（現為：內政部移民署（2015年1月2日更名改制））。" }
theorem fault_Outdated_3_0151_ok :
    fault_Outdated_3_0151.ok law_J0030104 none none = true := by
  decide +kernel

def fault_Outdated_3_0152 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0040034",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[歷史／過渡／更名銜接條款] 條文仍出現已於 2023 年裁撤／改制之「內政部營建署」（現為：內政部國土管理署／國家公園署（2023年9月20日分拆改制））。" }
theorem fault_Outdated_3_0152_ok :
    fault_Outdated_3_0152.ok law_J0040034 none none = true := by
  decide +kernel

def fault_Outdated_3_0153 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0040034",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「內政部營建署」（現為：內政部國土管理署／國家公園署（2023年9月20日分拆改制））。" }
theorem fault_Outdated_3_0153_ok :
    fault_Outdated_3_0153.ok law_J0040034 none none = true := by
  decide +kernel

def fault_Outdated_3_0154 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0070015",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_3_0154_ok :
    fault_Outdated_3_0154.ok law_J0070015 none none = true := by
  decide +kernel

def fault_Outdated_3_0155 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0080050",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2014 年裁撤／改制之「行政院勞工委員會」（現為：勞動部（2014年2月17日升格改制））。" }
theorem fault_Outdated_3_0155_ok :
    fault_Outdated_3_0155.ok law_J0080050 none none = true := by
  decide +kernel

def fault_Outdated_3_0156 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0110026",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「臺灣省政府」（現為：去任務化，業務與預算歸零移交中央各部會（2018年7月1日））。" }
theorem fault_Outdated_3_0156_ok :
    fault_Outdated_3_0156.ok law_J0110026 none none = true := by
  decide +kernel

def fault_Outdated_3_0157 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0110045",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_3_0157_ok :
    fault_Outdated_3_0157.ok law_J0110045 none none = true := by
  decide +kernel

def fault_Outdated_3_0158 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0110058",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2014 年裁撤／改制之「行政院勞工委員會」（現為：勞動部（2014年2月17日升格改制））。" }
theorem fault_Outdated_3_0158_ok :
    fault_Outdated_3_0158.ok law_J0110058 none none = true := by
  decide +kernel

def fault_Outdated_3_0159 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0110097",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_3_0159_ok :
    fault_Outdated_3_0159.ok law_J0110097 none none = true := by
  decide +kernel

def fault_Outdated_3_0160 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0110102",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_3_0160_ok :
    fault_Outdated_3_0160.ok law_J0110102 none none = true := by
  decide +kernel

def fault_Outdated_3_0161 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0120013",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院主計處」（現為：行政院主計總處（2012年2月6日改制））。" }
theorem fault_Outdated_3_0161_ok :
    fault_Outdated_3_0161.ok law_J0120013 none none = true := by
  decide +kernel

def fault_Outdated_3_0162 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "J0130082",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 8 年之法定截止期限：民國 107 年（西元 2018 年）前之作為義務。" }
theorem fault_Outdated_3_0162_ok :
    fault_Outdated_3_0162.ok law_J0130082 none none = true := by
  decide +kernel

def fault_Outdated_3_0163 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0160005",
    srcArt := "30",
    srcLoc := some { artIdx := 29, artNo := "30" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2014 年裁撤／改制之「行政院勞工委員會」（現為：勞動部（2014年2月17日升格改制））。" }
theorem fault_Outdated_3_0163_ok :
    fault_Outdated_3_0163.ok law_J0160005 none none = true := by
  decide +kernel

def fault_Outdated_3_0164 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0160012",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院原子能委員會」（現為：核能安全委員會（2023年9月27日改制））。" }
theorem fault_Outdated_3_0164_ok :
    fault_Outdated_3_0164.ok law_J0160012 none none = true := by
  decide +kernel

def fault_Outdated_3_0165 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0160012",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院原子能委員會」（現為：核能安全委員會（2023年9月27日改制））。" }
theorem fault_Outdated_3_0165_ok :
    fault_Outdated_3_0165.ok law_J0160012 none none = true := by
  decide +kernel

def fault_Outdated_3_0166 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0160012",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院原子能委員會」（現為：核能安全委員會（2023年9月27日改制））。" }
theorem fault_Outdated_3_0166_ok :
    fault_Outdated_3_0166.ok law_J0160012 none none = true := by
  decide +kernel

def fault_Outdated_3_0167 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0160012",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院原子能委員會」（現為：核能安全委員會（2023年9月27日改制））。" }
theorem fault_Outdated_3_0167_ok :
    fault_Outdated_3_0167.ok law_J0160012 none none = true := by
  decide +kernel

def fault_Outdated_3_0168 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0160012",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院原子能委員會」（現為：核能安全委員會（2023年9月27日改制））。" }
theorem fault_Outdated_3_0168_ok :
    fault_Outdated_3_0168.ok law_J0160012 none none = true := by
  decide +kernel

def fault_Outdated_3_0169 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "J0160086",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍使用1940年代舊幣制用語「國幣」（紙幣／硬幣舊稱）。" }
theorem fault_Outdated_3_0169_ok :
    fault_Outdated_3_0169.ok law_J0160086 none none = true := by
  decide +kernel

def fault_Outdated_3_0170 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0160087",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院原子能委員會」（現為：核能安全委員會（2023年9月27日改制））。" }
theorem fault_Outdated_3_0170_ok :
    fault_Outdated_3_0170.ok law_J0160087 none none = true := by
  decide +kernel

def fault_Outdated_3_0171 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "J0170010",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院消費者保護委員會」（現為：行政院消費者保護處（2012年1月1日改制併入行政院院本部））。" }
theorem fault_Outdated_3_0171_ok :
    fault_Outdated_3_0171.ok law_J0170010 none none = true := by
  decide +kernel

def fault_Outdated_3_0172 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0000054",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部觀光局」（現為：交通部觀光署（2023年9月15日升格改制））。" }
theorem fault_Outdated_3_0172_ok :
    fault_Outdated_3_0172.ok law_K0000054 none none = true := by
  decide +kernel

def fault_Outdated_3_0173 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0000054",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部觀光局」（現為：交通部觀光署（2023年9月15日升格改制））。" }
theorem fault_Outdated_3_0173_ok :
    fault_Outdated_3_0173.ok law_K0000054 none none = true := by
  decide +kernel

def fault_Outdated_3_0174 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0010045",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2015 年裁撤／改制之「內政部入出國及移民署」（現為：內政部移民署（2015年1月2日更名改制））。" }
theorem fault_Outdated_3_0174_ok :
    fault_Outdated_3_0174.ok law_K0010045 none none = true := by
  decide +kernel

def fault_Outdated_3_0175 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "K0010159",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍使用1940年代舊幣制用語「國幣」（紙幣／硬幣舊稱）。" }
theorem fault_Outdated_3_0175_ok :
    fault_Outdated_3_0175.ok law_K0010159 none none = true := by
  decide +kernel

def fault_Outdated_3_0176 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "K0020067",
    srcArt := "16",
    srcLoc := some { artIdx := 15, artNo := "16" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍使用1940年代舊幣制用語「國幣」（紙幣／硬幣舊稱）。" }
theorem fault_Outdated_3_0176_ok :
    fault_Outdated_3_0176.ok law_K0020067 none none = true := by
  decide +kernel

def fault_Outdated_3_0177 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0020068",
    srcArt := "6",
    srcLoc := some { artIdx := 6, artNo := "6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部觀光局」（現為：交通部觀光署（2023年9月15日升格改制））。" }
theorem fault_Outdated_3_0177_ok :
    fault_Outdated_3_0177.ok law_K0020068 none none = true := by
  decide +kernel

def fault_Outdated_3_0178 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "K0040003",
    srcArt := "103-1",
    srcLoc := some { artIdx := 139, artNo := "103-1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 7 年之法定截止期限：民國 108 年（西元 2019 年）前之作為義務。" }
theorem fault_Outdated_3_0178_ok :
    fault_Outdated_3_0178.ok law_K0040003 none none = true := by
  decide +kernel

def fault_Outdated_3_0179 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0040003",
    srcArt := "139-1",
    srcLoc := some { artIdx := 181, artNo := "139-1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部公路總局」（現為：交通部公路局（2023年9月15日改制））。" }
theorem fault_Outdated_3_0179_ok :
    fault_Outdated_3_0179.ok law_K0040003 none none = true := by
  decide +kernel

def fault_Outdated_3_0180 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "K0040004",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 26 年之法定截止期限：民國 89 年（西元 2000 年）前之作為義務。" }
theorem fault_Outdated_3_0180_ok :
    fault_Outdated_3_0180.ok law_K0040004 none none = true := by
  decide +kernel

def fault_Outdated_3_0181 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "K0040004",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 23 年之法定截止期限：民國 92 年（西元 2003 年）前之作為義務。" }
theorem fault_Outdated_3_0181_ok :
    fault_Outdated_3_0181.ok law_K0040004 none none = true := by
  decide +kernel

def fault_Outdated_3_0182 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "K0040004",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 23 年之法定截止期限：民國 92 年（西元 2003 年）前之作為義務。" }
theorem fault_Outdated_3_0182_ok :
    fault_Outdated_3_0182.ok law_K0040004 none none = true := by
  decide +kernel

def fault_Outdated_3_0183 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0040006",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省（市）政府」（現為：直轄市及縣（市）政府（1998年精省、2018–2019年兩省政府均已去任務化））。" }
theorem fault_Outdated_3_0183_ok :
    fault_Outdated_3_0183.ok law_K0040006 none none = true := by
  decide +kernel

def fault_Outdated_3_0184 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0040013",
    srcArt := "30",
    srcLoc := some { artIdx := 33, artNo := "30" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_3_0184_ok :
    fault_Outdated_3_0184.ok law_K0040013 none none = true := by
  decide +kernel

def fault_Outdated_3_0185 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0040016",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院新聞局」（現為：2012年5月20日裁撤（業務移交文化部、外交部、NCC及行政院新聞傳播處））。" }
theorem fault_Outdated_3_0185_ok :
    fault_Outdated_3_0185.ok law_K0040016 none none = true := by
  decide +kernel

def fault_Outdated_3_0186 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0040016",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院新聞局」（現為：2012年5月20日裁撤（業務移交文化部、外交部、NCC及行政院新聞傳播處））。" }
theorem fault_Outdated_3_0186_ok :
    fault_Outdated_3_0186.ok law_K0040016 none none = true := by
  decide +kernel

def fault_Outdated_3_0187 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0040019",
    srcArt := "3",
    srcLoc := some { artIdx := 3, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部公路總局」（現為：交通部公路局（2023年9月15日改制））。" }
theorem fault_Outdated_3_0187_ok :
    fault_Outdated_3_0187.ok law_K0040019 none none = true := by
  decide +kernel

def fault_Outdated_3_0188 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0040020",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部公路總局」（現為：交通部公路局（2023年9月15日改制））。" }
theorem fault_Outdated_3_0188_ok :
    fault_Outdated_3_0188.ok law_K0040020 none none = true := by
  decide +kernel

def fault_Outdated_3_0189 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0040031",
    srcArt := "50-1",
    srcLoc := some { artIdx := 50, artNo := "50-1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部公路總局」（現為：交通部公路局（2023年9月15日改制））。" }
theorem fault_Outdated_3_0189_ok :
    fault_Outdated_3_0189.ok law_K0040031 none none = true := by
  decide +kernel

def fault_Outdated_3_0190 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0040045",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部公路總局」（現為：交通部公路局（2023年9月15日改制））。" }
theorem fault_Outdated_3_0190_ok :
    fault_Outdated_3_0190.ok law_K0040045 none none = true := by
  decide +kernel

def fault_Outdated_3_0191 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0040045",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部公路總局」（現為：交通部公路局（2023年9月15日改制））。" }
theorem fault_Outdated_3_0191_ok :
    fault_Outdated_3_0191.ok law_K0040045 none none = true := by
  decide +kernel

def fault_Outdated_3_0192 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0040067",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部公路總局」（現為：交通部公路局（2023年9月15日改制））。" }
theorem fault_Outdated_3_0192_ok :
    fault_Outdated_3_0192.ok law_K0040067 none none = true := by
  decide +kernel

def fault_Outdated_3_0193 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0040067",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部公路總局」（現為：交通部公路局（2023年9月15日改制））。" }
theorem fault_Outdated_3_0193_ok :
    fault_Outdated_3_0193.ok law_K0040067 none none = true := by
  decide +kernel

def fault_Outdated_3_0194 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0040068",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_3_0194_ok :
    fault_Outdated_3_0194.ok law_K0040068 none none = true := by
  decide +kernel

def fault_Outdated_3_0195 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0040072",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部公路總局」（現為：交通部公路局（2023年9月15日改制））。" }
theorem fault_Outdated_3_0195_ok :
    fault_Outdated_3_0195.ok law_K0040072 none none = true := by
  decide +kernel

def fault_Outdated_3_0196 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0050018",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院金融監督管理委員會」（現為：金融監督管理委員會（2012年7月1日改制））。" }
theorem fault_Outdated_3_0196_ok :
    fault_Outdated_3_0196.ok law_K0050018 none none = true := by
  decide +kernel

def fault_Outdated_3_0197 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0050018",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院金融監督管理委員會」（現為：金融監督管理委員會（2012年7月1日改制））。" }
theorem fault_Outdated_3_0197_ok :
    fault_Outdated_3_0197.ok law_K0050018 none none = true := by
  decide +kernel

def fault_Outdated_3_0198 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0050018",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院金融監督管理委員會」（現為：金融監督管理委員會（2012年7月1日改制））。" }
theorem fault_Outdated_3_0198_ok :
    fault_Outdated_3_0198.ok law_K0050018 none none = true := by
  decide +kernel

def fault_Outdated_3_0199 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0050018",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院金融監督管理委員會」（現為：金融監督管理委員會（2012年7月1日改制））。" }
theorem fault_Outdated_3_0199_ok :
    fault_Outdated_3_0199.ok law_K0050018 none none = true := by
  decide +kernel

def fault_Outdated_3_0200 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "K0060038",
    srcArt := "16-1",
    srcLoc := some { artIdx := 19, artNo := "16-1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 14 年之法定截止期限：民國 101 年（西元 2012 年）前之作為義務。" }
theorem fault_Outdated_3_0200_ok :
    fault_Outdated_3_0200.ok law_K0060038 none none = true := by
  decide +kernel

def fault_Outdated_3_0201 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0060056",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院主計處」（現為：行政院主計總處（2012年2月6日改制））。" }
theorem fault_Outdated_3_0201_ok :
    fault_Outdated_3_0201.ok law_K0060056 none none = true := by
  decide +kernel

def fault_Outdated_3_0202 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0070050",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_3_0202_ok :
    fault_Outdated_3_0202.ok law_K0070050 none none = true := by
  decide +kernel

def fault_Outdated_3_0203 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0070050",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_3_0203_ok :
    fault_Outdated_3_0203.ok law_K0070050 none none = true := by
  decide +kernel

def fault_Outdated_3_0204 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0070066",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_3_0204_ok :
    fault_Outdated_3_0204.ok law_K0070066 none none = true := by
  decide +kernel

def fault_Outdated_3_0205 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0070066",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_3_0205_ok :
    fault_Outdated_3_0205.ok law_K0070066 none none = true := by
  decide +kernel

def fault_Outdated_3_0206 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0070066",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_3_0206_ok :
    fault_Outdated_3_0206.ok law_K0070066 none none = true := by
  decide +kernel

def fault_Outdated_3_0207 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0070066",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_3_0207_ok :
    fault_Outdated_3_0207.ok law_K0070066 none none = true := by
  decide +kernel

def fault_Outdated_3_0208 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "K0080005",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 1985年以前制定未修之「戰時」舊時代特別法／戰時管制條文。" }
theorem fault_Outdated_3_0208_ok :
    fault_Outdated_3_0208.ok law_K0080005 none none = true := by
  decide +kernel

def fault_Outdated_3_0209 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "K0080005",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 1985年以前制定未修之「戰時」舊時代特別法／戰時管制條文。" }
theorem fault_Outdated_3_0209_ok :
    fault_Outdated_3_0209.ok law_K0080005 none none = true := by
  decide +kernel

def fault_Outdated_3_0210 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "K0080005",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 1985年以前制定未修之「戰時」舊時代特別法／戰時管制條文。" }
theorem fault_Outdated_3_0210_ok :
    fault_Outdated_3_0210.ok law_K0080005 none none = true := by
  decide +kernel

def fault_Outdated_3_0211 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "K0080005",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 1985年以前制定未修之「戰時」舊時代特別法／戰時管制條文。" }
theorem fault_Outdated_3_0211_ok :
    fault_Outdated_3_0211.ok law_K0080005 none none = true := by
  decide +kernel

def fault_Outdated_3_0212 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "K0080005",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 1985年以前制定未修之「戰時」舊時代特別法／戰時管制條文。" }
theorem fault_Outdated_3_0212_ok :
    fault_Outdated_3_0212.ok law_K0080005 none none = true := by
  decide +kernel

def fault_Outdated_3_0213 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "K0080005",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 1985年以前制定未修之「戰時」舊時代特別法／戰時管制條文。" }
theorem fault_Outdated_3_0213_ok :
    fault_Outdated_3_0213.ok law_K0080005 none none = true := by
  decide +kernel

def fault_Outdated_3_0214 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "K0090041",
    srcArt := "121",
    srcLoc := some { artIdx := 146, artNo := "121" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 22 年之法定截止期限：民國 93 年（西元 2004 年）前之作為義務。" }
theorem fault_Outdated_3_0214_ok :
    fault_Outdated_3_0214.ok law_K0090041 none none = true := by
  decide +kernel

def fault_Outdated_3_0215 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "K0090041",
    srcArt := "142",
    srcLoc := some { artIdx := 171, artNo := "142" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 19 年之法定截止期限：民國 96 年（西元 2007 年）前之作為義務。" }
theorem fault_Outdated_3_0215_ok :
    fault_Outdated_3_0215.ok law_K0090041 none none = true := by
  decide +kernel

def fault_Outdated_3_0216 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "K0090041",
    srcArt := "142",
    srcLoc := some { artIdx := 171, artNo := "142" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 18 年之法定截止期限：民國 97 年（西元 2008 年）前之作為義務。" }
theorem fault_Outdated_3_0216_ok :
    fault_Outdated_3_0216.ok law_K0090041 none none = true := by
  decide +kernel

def fault_Outdated_3_0217 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "K0090041",
    srcArt := "143",
    srcLoc := some { artIdx := 172, artNo := "143" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 18 年之法定截止期限：民國 97 年（西元 2008 年）前之作為義務。" }
theorem fault_Outdated_3_0217_ok :
    fault_Outdated_3_0217.ok law_K0090041 none none = true := by
  decide +kernel

def fault_Outdated_3_0218 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "K0090041",
    srcArt := "144",
    srcLoc := some { artIdx := 173, artNo := "144" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 16 年之法定截止期限：民國 99 年（西元 2010 年）前之作為義務。" }
theorem fault_Outdated_3_0218_ok :
    fault_Outdated_3_0218.ok law_K0090041 none none = true := by
  decide +kernel

def fault_Outdated_3_0219 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "K0090041",
    srcArt := "270",
    srcLoc := some { artIdx := 321, artNo := "270" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 19 年之法定截止期限：民國 96 年（西元 2007 年）前之作為義務。" }
theorem fault_Outdated_3_0219_ok :
    fault_Outdated_3_0219.ok law_K0090041 none none = true := by
  decide +kernel

def fault_Outdated_3_0220 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "K0090041",
    srcArt := "270",
    srcLoc := some { artIdx := 321, artNo := "270" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 18 年之法定截止期限：民國 97 年（西元 2008 年）前之作為義務。" }
theorem fault_Outdated_3_0220_ok :
    fault_Outdated_3_0220.ok law_K0090041 none none = true := by
  decide +kernel

def fault_Outdated_3_0221 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "K0090041",
    srcArt := "285-27",
    srcLoc := some { artIdx := 363, artNo := "285-27" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 18 年之法定截止期限：民國 97 年（西元 2008 年）前之作為義務。" }
theorem fault_Outdated_3_0221_ok :
    fault_Outdated_3_0221.ok law_K0090041 none none = true := by
  decide +kernel

def fault_Outdated_3_0222 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "K0090041",
    srcArt := "285-28",
    srcLoc := some { artIdx := 364, artNo := "285-28" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 16 年之法定截止期限：民國 99 年（西元 2010 年）前之作為義務。" }
theorem fault_Outdated_3_0222_ok :
    fault_Outdated_3_0222.ok law_K0090041 none none = true := by
  decide +kernel

def fault_Outdated_3_0223 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0100005",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部中央氣象局」（現為：交通部中央氣象署（2023年9月15日升格改制））。" }
theorem fault_Outdated_3_0223_ok :
    fault_Outdated_3_0223.ok law_K0100005 none none = true := by
  decide +kernel

def fault_Outdated_3_0224 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0100006",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部中央氣象局」（現為：交通部中央氣象署（2023年9月15日升格改制））。" }
theorem fault_Outdated_3_0224_ok :
    fault_Outdated_3_0224.ok law_K0100006 none none = true := by
  decide +kernel

def fault_Outdated_3_0225 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0100008",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部中央氣象局」（現為：交通部中央氣象署（2023年9月15日升格改制））。" }
theorem fault_Outdated_3_0225_ok :
    fault_Outdated_3_0225.ok law_K0100008 none none = true := by
  decide +kernel

def fault_Outdated_3_0226 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0100009",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部中央氣象局」（現為：交通部中央氣象署（2023年9月15日升格改制））。" }
theorem fault_Outdated_3_0226_ok :
    fault_Outdated_3_0226.ok law_K0100009 none none = true := by
  decide +kernel

def fault_Outdated_3_0227 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "K0110029",
    srcArt := "14",
    srcLoc := some { artIdx := 13, artNo := "14" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院衛生署」（現為：衛生福利部（2013年7月23日升格改制））。" }
theorem fault_Outdated_3_0227_ok :
    fault_Outdated_3_0227.ok law_K0110029 none none = true := by
  decide +kernel

def fault_Outdated_3_0228 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "L0000032",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院衛生署」（現為：衛生福利部（2013年7月23日升格改制））。" }
theorem fault_Outdated_3_0228_ok :
    fault_Outdated_3_0228.ok law_L0000032 none none = true := by
  decide +kernel

def fault_Outdated_3_0229 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "L0000032",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院衛生署」（現為：衛生福利部（2013年7月23日升格改制））。" }
theorem fault_Outdated_3_0229_ok :
    fault_Outdated_3_0229.ok law_L0000032 none none = true := by
  decide +kernel

def fault_Outdated_3_0230 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "L0010062",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院衛生署」（現為：衛生福利部（2013年7月23日升格改制））。" }
theorem fault_Outdated_3_0230_ok :
    fault_Outdated_3_0230.ok law_L0010062 none none = true := by
  decide +kernel

def fault_Outdated_3_0231 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "L0020031",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院衛生署」（現為：衛生福利部（2013年7月23日升格改制））。" }
theorem fault_Outdated_3_0231_ok :
    fault_Outdated_3_0231.ok law_L0020031 none none = true := by
  decide +kernel

def fault_Outdated_3_0232 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "L0020069",
    srcArt := "6",
    srcLoc := some { artIdx := 6, artNo := "6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院衛生署」（現為：衛生福利部（2013年7月23日升格改制））。" }
theorem fault_Outdated_3_0232_ok :
    fault_Outdated_3_0232.ok law_L0020069 none none = true := by
  decide +kernel

def fault_Outdated_3_0233 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "L0020069",
    srcArt := "6",
    srcLoc := some { artIdx := 6, artNo := "6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_3_0233_ok :
    fault_Outdated_3_0233.ok law_L0020069 none none = true := by
  decide +kernel

def fault_Outdated_3_0234 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "L0020072",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院衛生署」（現為：衛生福利部（2013年7月23日升格改制））。" }
theorem fault_Outdated_3_0234_ok :
    fault_Outdated_3_0234.ok law_L0020072 none none = true := by
  decide +kernel

def fault_Outdated_3_0235 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "L0020077",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院衛生署」（現為：衛生福利部（2013年7月23日升格改制））。" }
theorem fault_Outdated_3_0235_ok :
    fault_Outdated_3_0235.ok law_L0020077 none none = true := by
  decide +kernel

def fault_Outdated_3_0236 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "L0020172",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院衛生署」（現為：衛生福利部（2013年7月23日升格改制））。" }
theorem fault_Outdated_3_0236_ok :
    fault_Outdated_3_0236.ok law_L0020172 none none = true := by
  decide +kernel

def fault_Outdated_3_0237 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "L0020195",
    srcArt := "15",
    srcLoc := some { artIdx := 14, artNo := "15" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 8 年之法定截止期限：民國 107 年（西元 2018 年）前之作為義務。" }
theorem fault_Outdated_3_0237_ok :
    fault_Outdated_3_0237.ok law_L0020195 none none = true := by
  decide +kernel

def fault_Outdated_3_0238 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "L0030005",
    srcArt := "15",
    srcLoc := some { artIdx := 14, artNo := "15" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院原子能委員會」（現為：核能安全委員會（2023年9月27日改制））。" }
theorem fault_Outdated_3_0238_ok :
    fault_Outdated_3_0238.ok law_L0030005 none none = true := by
  decide +kernel

def fault_Outdated_3_0239 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "L0030035",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院衛生署」（現為：衛生福利部（2013年7月23日升格改制））。" }
theorem fault_Outdated_3_0239_ok :
    fault_Outdated_3_0239.ok law_L0030035 none none = true := by
  decide +kernel

def fault_Outdated_3_0240 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "L0030039",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院衛生署」（現為：衛生福利部（2013年7月23日升格改制））。" }
theorem fault_Outdated_3_0240_ok :
    fault_Outdated_3_0240.ok law_L0030039 none none = true := by
  decide +kernel

def fault_Outdated_3_0241 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "L0030039",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院衛生署」（現為：衛生福利部（2013年7月23日升格改制））。" }
theorem fault_Outdated_3_0241_ok :
    fault_Outdated_3_0241.ok law_L0030039 none none = true := by
  decide +kernel

def fault_Outdated_3_0242 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "L0030040",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院衛生署」（現為：衛生福利部（2013年7月23日升格改制））。" }
theorem fault_Outdated_3_0242_ok :
    fault_Outdated_3_0242.ok law_L0030040 none none = true := by
  decide +kernel

def fault_Outdated_3_0243 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "L0030040",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院衛生署」（現為：衛生福利部（2013年7月23日升格改制））。" }
theorem fault_Outdated_3_0243_ok :
    fault_Outdated_3_0243.ok law_L0030040 none none = true := by
  decide +kernel

def fault_Outdated_3_0244 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "L0030041",
    srcArt := "13",
    srcLoc := some { artIdx := 12, artNo := "13" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院衛生署」（現為：衛生福利部（2013年7月23日升格改制））。" }
theorem fault_Outdated_3_0244_ok :
    fault_Outdated_3_0244.ok law_L0030041 none none = true := by
  decide +kernel

def fault_Outdated_3_0245 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "L0030041",
    srcArt := "14",
    srcLoc := some { artIdx := 13, artNo := "14" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院衛生署」（現為：衛生福利部（2013年7月23日升格改制））。" }
theorem fault_Outdated_3_0245_ok :
    fault_Outdated_3_0245.ok law_L0030041 none none = true := by
  decide +kernel

def fault_Outdated_3_0246 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "L0030041",
    srcArt := "17",
    srcLoc := some { artIdx := 16, artNo := "17" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院衛生署」（現為：衛生福利部（2013年7月23日升格改制））。" }
theorem fault_Outdated_3_0246_ok :
    fault_Outdated_3_0246.ok law_L0030041 none none = true := by
  decide +kernel

def fault_Outdated_3_0247 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "L0030041",
    srcArt := "17",
    srcLoc := some { artIdx := 16, artNo := "17" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 24 年之法定截止期限：民國 91 年（西元 2002 年）前之作為義務。" }
theorem fault_Outdated_3_0247_ok :
    fault_Outdated_3_0247.ok law_L0030041 none none = true := by
  decide +kernel

def fault_Outdated_3_0248 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "L0040026",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_3_0248_ok :
    fault_Outdated_3_0248.ok law_L0040026 none none = true := by
  decide +kernel

def fault_Outdated_3_0249 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0020005",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_3_0249_ok :
    fault_Outdated_3_0249.ok law_M0020005 none none = true := by
  decide +kernel

def fault_Outdated_3_0250 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0020006",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_3_0250_ok :
    fault_Outdated_3_0250.ok law_M0020006 none none = true := by
  decide +kernel

end TwLaw.Generated.Faults
