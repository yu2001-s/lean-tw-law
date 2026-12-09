import TwLaw.Kernel.Basic
import TwLaw.Kernel.Index
import TwLaw.Kernel.Fault
import TwLaw.Generated.Laws.PrefixM_0
import TwLaw.Generated.Laws.PrefixM_1
import TwLaw.Generated.Laws.PrefixM_2
import TwLaw.Generated.Laws.PrefixN_1
import TwLaw.Generated.Laws.PrefixO_0
import TwLaw.Generated.Laws.PrefixO_1
import TwLaw.Generated.Laws.PrefixP
import TwLaw.Generated.Laws.PrefixQ
import TwLaw.Generated.Laws.PrefixR
import TwLaw.Generated.Laws.PrefixS_0
import TwLaw.Generated.Laws.PrefixS_1
import TwLaw.Generated.Laws.PrefixT

/-! Kernel-proved fault certificates: Outdated_4 (152 faults). -/

namespace TwLaw.Generated.Faults
open TwLaw.Generated.Laws

def fault_Outdated_4_0001 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0020008",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_4_0001_ok :
    fault_Outdated_4_0001.ok law_M0020008 none none = true := by
  decide +kernel

def fault_Outdated_4_0002 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0020010",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_4_0002_ok :
    fault_Outdated_4_0002.ok law_M0020010 none none = true := by
  decide +kernel

def fault_Outdated_4_0003 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0020036",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_4_0003_ok :
    fault_Outdated_4_0003.ok law_M0020036 none none = true := by
  decide +kernel

def fault_Outdated_4_0004 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0030010",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_4_0004_ok :
    fault_Outdated_4_0004.ok law_M0030010 none none = true := by
  decide +kernel

def fault_Outdated_4_0005 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0030043",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_4_0005_ok :
    fault_Outdated_4_0005.ok law_M0030043 none none = true := by
  decide +kernel

def fault_Outdated_4_0006 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0030088",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_4_0006_ok :
    fault_Outdated_4_0006.ok law_M0030088 none none = true := by
  decide +kernel

def fault_Outdated_4_0007 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0030102",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_4_0007_ok :
    fault_Outdated_4_0007.ok law_M0030102 none none = true := by
  decide +kernel

def fault_Outdated_4_0008 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0040031",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_4_0008_ok :
    fault_Outdated_4_0008.ok law_M0040031 none none = true := by
  decide +kernel

def fault_Outdated_4_0009 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0050005",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_4_0009_ok :
    fault_Outdated_4_0009.ok law_M0050005 none none = true := by
  decide +kernel

def fault_Outdated_4_0010 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0050012",
    srcArt := "15",
    srcLoc := some { artIdx := 15, artNo := "15" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_4_0010_ok :
    fault_Outdated_4_0010.ok law_M0050012 none none = true := by
  decide +kernel

def fault_Outdated_4_0011 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "M0050028",
    srcArt := "64",
    srcLoc := some { artIdx := 63, artNo := "64" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 11 年之法定截止期限：民國 104 年（西元 2015 年）前之作為義務。" }
theorem fault_Outdated_4_0011_ok :
    fault_Outdated_4_0011.ok law_M0050028 none none = true := by
  decide +kernel

def fault_Outdated_4_0012 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0050035",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院海岸巡防署」（現為：海洋委員會海巡署（2018年4月28日改隸海洋委員會））。" }
theorem fault_Outdated_4_0012_ok :
    fault_Outdated_4_0012.ok law_M0050035 none none = true := by
  decide +kernel

def fault_Outdated_4_0013 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0050035",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院海岸巡防署」（現為：海洋委員會海巡署（2018年4月28日改隸海洋委員會））。" }
theorem fault_Outdated_4_0013_ok :
    fault_Outdated_4_0013.ok law_M0050035 none none = true := by
  decide +kernel

def fault_Outdated_4_0014 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0050045",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_4_0014_ok :
    fault_Outdated_4_0014.ok law_M0050045 none none = true := by
  decide +kernel

def fault_Outdated_4_0015 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0050065",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_4_0015_ok :
    fault_Outdated_4_0015.ok law_M0050065 none none = true := by
  decide +kernel

def fault_Outdated_4_0016 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0050068",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_4_0016_ok :
    fault_Outdated_4_0016.ok law_M0050068 none none = true := by
  decide +kernel

def fault_Outdated_4_0017 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0060015",
    srcArt := "13",
    srcLoc := some { artIdx := 12, artNo := "13" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[歷史／過渡／更名銜接條款] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_4_0017_ok :
    fault_Outdated_4_0017.ok law_M0060015 none none = true := by
  decide +kernel

def fault_Outdated_4_0018 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0060067",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_4_0018_ok :
    fault_Outdated_4_0018.ok law_M0060067 none none = true := by
  decide +kernel

def fault_Outdated_4_0019 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0070009",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_4_0019_ok :
    fault_Outdated_4_0019.ok law_M0070009 none none = true := by
  decide +kernel

def fault_Outdated_4_0020 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0070060",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_4_0020_ok :
    fault_Outdated_4_0020.ok law_M0070060 none none = true := by
  decide +kernel

def fault_Outdated_4_0021 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0070060",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_4_0021_ok :
    fault_Outdated_4_0021.ok law_M0070060 none none = true := by
  decide +kernel

def fault_Outdated_4_0022 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0070060",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2014 年裁撤／改制之「行政院經濟建設委員會」（現為：國家發展委員會（2014年1月22日與研考會合併改制））。" }
theorem fault_Outdated_4_0022_ok :
    fault_Outdated_4_0022.ok law_M0070060 none none = true := by
  decide +kernel

def fault_Outdated_4_0023 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0070060",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_4_0023_ok :
    fault_Outdated_4_0023.ok law_M0070060 none none = true := by
  decide +kernel

def fault_Outdated_4_0024 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0070060",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2004 年裁撤／改制之「財政部金融局」（現為：金融監督管理委員會銀行局（2004年7月1日改隸））。" }
theorem fault_Outdated_4_0024_ok :
    fault_Outdated_4_0024.ok law_M0070060 none none = true := by
  decide +kernel

def fault_Outdated_4_0025 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0070060",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_4_0025_ok :
    fault_Outdated_4_0025.ok law_M0070060 none none = true := by
  decide +kernel

def fault_Outdated_4_0026 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0070061",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_4_0026_ok :
    fault_Outdated_4_0026.ok law_M0070061 none none = true := by
  decide +kernel

def fault_Outdated_4_0027 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0070067",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_4_0027_ok :
    fault_Outdated_4_0027.ok law_M0070067 none none = true := by
  decide +kernel

def fault_Outdated_4_0028 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0070069",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_4_0028_ok :
    fault_Outdated_4_0028.ok law_M0070069 none none = true := by
  decide +kernel

def fault_Outdated_4_0029 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0070071",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_4_0029_ok :
    fault_Outdated_4_0029.ok law_M0070071 none none = true := by
  decide +kernel

def fault_Outdated_4_0030 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "M0090003",
    srcArt := "62",
    srcLoc := some { artIdx := 61, artNo := "62" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 11 年之法定截止期限：民國 104 年（西元 2015 年）前之作為義務。" }
theorem fault_Outdated_4_0030_ok :
    fault_Outdated_4_0030.ok law_M0090003 none none = true := by
  decide +kernel

def fault_Outdated_4_0031 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0090020",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_4_0031_ok :
    fault_Outdated_4_0031.ok law_M0090020 none none = true := by
  decide +kernel

def fault_Outdated_4_0032 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0090021",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_4_0032_ok :
    fault_Outdated_4_0032.ok law_M0090021 none none = true := by
  decide +kernel

def fault_Outdated_4_0033 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0090022",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_4_0033_ok :
    fault_Outdated_4_0033.ok law_M0090022 none none = true := by
  decide +kernel

def fault_Outdated_4_0034 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0090033",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_4_0034_ok :
    fault_Outdated_4_0034.ok law_M0090033 none none = true := by
  decide +kernel

def fault_Outdated_4_0035 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0090034",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_4_0035_ok :
    fault_Outdated_4_0035.ok law_M0090034 none none = true := by
  decide +kernel

def fault_Outdated_4_0036 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0100004",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_4_0036_ok :
    fault_Outdated_4_0036.ok law_M0100004 none none = true := by
  decide +kernel

def fault_Outdated_4_0037 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0100017",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_4_0037_ok :
    fault_Outdated_4_0037.ok law_M0100017 none none = true := by
  decide +kernel

def fault_Outdated_4_0038 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0100017",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_4_0038_ok :
    fault_Outdated_4_0038.ok law_M0100017 none none = true := by
  decide +kernel

def fault_Outdated_4_0039 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0100022",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_4_0039_ok :
    fault_Outdated_4_0039.ok law_M0100022 none none = true := by
  decide +kernel

def fault_Outdated_4_0040 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0100022",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_4_0040_ok :
    fault_Outdated_4_0040.ok law_M0100022 none none = true := by
  decide +kernel

def fault_Outdated_4_0041 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0100023",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_4_0041_ok :
    fault_Outdated_4_0041.ok law_M0100023 none none = true := by
  decide +kernel

def fault_Outdated_4_0042 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0100024",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[歷史／過渡／更名銜接條款] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_4_0042_ok :
    fault_Outdated_4_0042.ok law_M0100024 none none = true := by
  decide +kernel

def fault_Outdated_4_0043 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0100025",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_4_0043_ok :
    fault_Outdated_4_0043.ok law_M0100025 none none = true := by
  decide +kernel

def fault_Outdated_4_0044 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0100029",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_4_0044_ok :
    fault_Outdated_4_0044.ok law_M0100029 none none = true := by
  decide +kernel

def fault_Outdated_4_0045 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0110025",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_4_0045_ok :
    fault_Outdated_4_0045.ok law_M0110025 none none = true := by
  decide +kernel

def fault_Outdated_4_0046 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0110027",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_4_0046_ok :
    fault_Outdated_4_0046.ok law_M0110027 none none = true := by
  decide +kernel

def fault_Outdated_4_0047 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0120007",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2014 年裁撤／改制之「行政院原住民族委員會」（現為：原住民族委員會（2014年3月26日去行政院銜改制））。" }
theorem fault_Outdated_4_0047_ok :
    fault_Outdated_4_0047.ok law_M0120007 none none = true := by
  decide +kernel

def fault_Outdated_4_0048 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0130028",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_4_0048_ok :
    fault_Outdated_4_0048.ok law_M0130028 none none = true := by
  decide +kernel

def fault_Outdated_4_0049 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0130041",
    srcArt := "31",
    srcLoc := some { artIdx := 31, artNo := "31" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省政府」（現為：1998年精省虛級化，臺灣省政府（2018）及福建省政府（2019）均已去任務化）。" }
theorem fault_Outdated_4_0049_ok :
    fault_Outdated_4_0049.ok law_M0130041 none none = true := by
  decide +kernel

def fault_Outdated_4_0050 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0140031",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_4_0050_ok :
    fault_Outdated_4_0050.ok law_M0140031 none none = true := by
  decide +kernel

def fault_Outdated_4_0051 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "M0140049",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院農業委員會」（現為：農業部（2023年8月1日升格改制））。" }
theorem fault_Outdated_4_0051_ok :
    fault_Outdated_4_0051.ok law_M0140049 none none = true := by
  decide +kernel

def fault_Outdated_4_0052 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "N0080006",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2014 年裁撤／改制之「行政院勞工委員會」（現為：勞動部（2014年2月17日升格改制））。" }
theorem fault_Outdated_4_0052_ok :
    fault_Outdated_4_0052.ok law_N0080006 none none = true := by
  decide +kernel

def fault_Outdated_4_0053 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "N0080006",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2014 年裁撤／改制之「行政院經濟建設委員會」（現為：國家發展委員會（2014年1月22日與研考會合併改制））。" }
theorem fault_Outdated_4_0053_ok :
    fault_Outdated_4_0053.ok law_N0080006 none none = true := by
  decide +kernel

def fault_Outdated_4_0054 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "N0080006",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院主計處」（現為：行政院主計總處（2012年2月6日改制））。" }
theorem fault_Outdated_4_0054_ok :
    fault_Outdated_4_0054.ok law_N0080006 none none = true := by
  decide +kernel

def fault_Outdated_4_0055 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "N0080006",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2014 年裁撤／改制之「行政院勞工委員會」（現為：勞動部（2014年2月17日升格改制））。" }
theorem fault_Outdated_4_0055_ok :
    fault_Outdated_4_0055.ok law_N0080006 none none = true := by
  decide +kernel

def fault_Outdated_4_0056 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "N0080006",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2014 年裁撤／改制之「行政院勞工委員會」（現為：勞動部（2014年2月17日升格改制））。" }
theorem fault_Outdated_4_0056_ok :
    fault_Outdated_4_0056.ok law_N0080006 none none = true := by
  decide +kernel

def fault_Outdated_4_0057 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0000007",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_4_0057_ok :
    fault_Outdated_4_0057.ok law_O0000007 none none = true := by
  decide +kernel

def fault_Outdated_4_0058 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0000007",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_4_0058_ok :
    fault_Outdated_4_0058.ok law_O0000007 none none = true := by
  decide +kernel

def fault_Outdated_4_0059 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0000007",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_4_0059_ok :
    fault_Outdated_4_0059.ok law_O0000007 none none = true := by
  decide +kernel

def fault_Outdated_4_0060 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0000007",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_4_0060_ok :
    fault_Outdated_4_0060.ok law_O0000007 none none = true := by
  decide +kernel

def fault_Outdated_4_0061 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0000007",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_4_0061_ok :
    fault_Outdated_4_0061.ok law_O0000007 none none = true := by
  decide +kernel

def fault_Outdated_4_0062 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0000007",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_4_0062_ok :
    fault_Outdated_4_0062.ok law_O0000007 none none = true := by
  decide +kernel

def fault_Outdated_4_0063 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0010012",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_4_0063_ok :
    fault_Outdated_4_0063.ok law_O0010012 none none = true := by
  decide +kernel

def fault_Outdated_4_0064 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "O0020022",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 12 年之法定截止期限：民國 103 年（西元 2014 年）前之作為義務。" }
theorem fault_Outdated_4_0064_ok :
    fault_Outdated_4_0064.ok law_O0020022 none none = true := by
  decide +kernel

def fault_Outdated_4_0065 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "O0020026",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 10 年之法定截止期限：民國 105 年（西元 2016 年）前之作為義務。" }
theorem fault_Outdated_4_0065_ok :
    fault_Outdated_4_0065.ok law_O0020026 none none = true := by
  decide +kernel

def fault_Outdated_4_0066 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "O0020073",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 19 年之法定截止期限：民國 96 年（西元 2007 年）前之作為義務。" }
theorem fault_Outdated_4_0066_ok :
    fault_Outdated_4_0066.ok law_O0020073 none none = true := by
  decide +kernel

def fault_Outdated_4_0067 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "O0020076",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 18 年之法定截止期限：民國 97 年（西元 2008 年）前之作為義務。" }
theorem fault_Outdated_4_0067_ok :
    fault_Outdated_4_0067.ok law_O0020076 none none = true := by
  decide +kernel

def fault_Outdated_4_0068 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "O0020076",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 18 年之法定截止期限：民國 97 年（西元 2008 年）前之作為義務。" }
theorem fault_Outdated_4_0068_ok :
    fault_Outdated_4_0068.ok law_O0020076 none none = true := by
  decide +kernel

def fault_Outdated_4_0069 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "O0020109",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 6 年之法定截止期限：民國 109 年（西元 2020 年）前之作為義務。" }
theorem fault_Outdated_4_0069_ok :
    fault_Outdated_4_0069.ok law_O0020109 none none = true := by
  decide +kernel

def fault_Outdated_4_0070 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "O0040054",
    srcArt := "49-5",
    srcLoc := some { artIdx := 55, artNo := "49-5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 7 年之法定截止期限：民國 108 年（西元 2019 年）前之作為義務。" }
theorem fault_Outdated_4_0070_ok :
    fault_Outdated_4_0070.ok law_O0040054 none none = true := by
  decide +kernel

def fault_Outdated_4_0071 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "O0040054",
    srcArt := "49-5",
    srcLoc := some { artIdx := 55, artNo := "49-5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 6 年之法定截止期限：民國 109 年（西元 2020 年）前之作為義務。" }
theorem fault_Outdated_4_0071_ok :
    fault_Outdated_4_0071.ok law_O0040054 none none = true := by
  decide +kernel

def fault_Outdated_4_0072 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "O0050024",
    srcArt := "30",
    srcLoc := some { artIdx := 34, artNo := "30" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 11 年之法定截止期限：民國 104 年（西元 2015 年）前之作為義務。" }
theorem fault_Outdated_4_0072_ok :
    fault_Outdated_4_0072.ok law_O0050024 none none = true := by
  decide +kernel

def fault_Outdated_4_0073 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "O0050036",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 23 年之法定截止期限：民國 92 年（西元 2003 年）前之作為義務。" }
theorem fault_Outdated_4_0073_ok :
    fault_Outdated_4_0073.ok law_O0050036 none none = true := by
  decide +kernel

def fault_Outdated_4_0074 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0060028",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院大陸委員會」（現為：大陸委員會（2018年7月2日改制更名））。" }
theorem fault_Outdated_4_0074_ok :
    fault_Outdated_4_0074.ok law_O0060028 none none = true := by
  decide +kernel

def fault_Outdated_4_0075 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "O0080002",
    srcArt := "36",
    srcLoc := some { artIdx := 35, artNo := "36" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「行政院環境保護署」（現為：環境部（2023年8月22日升格改制））。" }
theorem fault_Outdated_4_0075_ok :
    fault_Outdated_4_0075.ok law_O0080002 none none = true := by
  decide +kernel

def fault_Outdated_4_0076 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "O0110011",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 8 年之法定截止期限：民國 107 年（西元 2018 年）前之作為義務。" }
theorem fault_Outdated_4_0076_ok :
    fault_Outdated_4_0076.ok law_O0110011 none none = true := by
  decide +kernel

def fault_Outdated_4_0077 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "P0000004",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院新聞局」（現為：2012年5月20日裁撤（業務移交文化部、外交部、NCC及行政院新聞傳播處））。" }
theorem fault_Outdated_4_0077_ok :
    fault_Outdated_4_0077.ok law_P0000004 none none = true := by
  decide +kernel

def fault_Outdated_4_0078 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "P0010006",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院新聞局」（現為：2012年5月20日裁撤（業務移交文化部、外交部、NCC及行政院新聞傳播處））。" }
theorem fault_Outdated_4_0078_ok :
    fault_Outdated_4_0078.ok law_P0010006 none none = true := by
  decide +kernel

def fault_Outdated_4_0079 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "P0020003",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院大陸委員會」（現為：大陸委員會（2018年7月2日改制更名））。" }
theorem fault_Outdated_4_0079_ok :
    fault_Outdated_4_0079.ok law_P0020003 none none = true := by
  decide +kernel

def fault_Outdated_4_0080 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "P0030006",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院新聞局」（現為：2012年5月20日裁撤（業務移交文化部、外交部、NCC及行政院新聞傳播處））。" }
theorem fault_Outdated_4_0080_ok :
    fault_Outdated_4_0080.ok law_P0030006 none none = true := by
  decide +kernel

def fault_Outdated_4_0081 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "P0030010",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院新聞局」（現為：2012年5月20日裁撤（業務移交文化部、外交部、NCC及行政院新聞傳播處））。" }
theorem fault_Outdated_4_0081_ok :
    fault_Outdated_4_0081.ok law_P0030010 none none = true := by
  decide +kernel

def fault_Outdated_4_0082 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "P0040009",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院新聞局」（現為：2012年5月20日裁撤（業務移交文化部、外交部、NCC及行政院新聞傳播處））。" }
theorem fault_Outdated_4_0082_ok :
    fault_Outdated_4_0082.ok law_P0040009 none none = true := by
  decide +kernel

def fault_Outdated_4_0083 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "P0040009",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院新聞局」（現為：2012年5月20日裁撤（業務移交文化部、外交部、NCC及行政院新聞傳播處））。" }
theorem fault_Outdated_4_0083_ok :
    fault_Outdated_4_0083.ok law_P0040009 none none = true := by
  decide +kernel

def fault_Outdated_4_0084 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "P0040009",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院新聞局」（現為：2012年5月20日裁撤（業務移交文化部、外交部、NCC及行政院新聞傳播處））。" }
theorem fault_Outdated_4_0084_ok :
    fault_Outdated_4_0084.ok law_P0040009 none none = true := by
  decide +kernel

def fault_Outdated_4_0085 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "P0040009",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院新聞局」（現為：2012年5月20日裁撤（業務移交文化部、外交部、NCC及行政院新聞傳播處））。" }
theorem fault_Outdated_4_0085_ok :
    fault_Outdated_4_0085.ok law_P0040009 none none = true := by
  decide +kernel

def fault_Outdated_4_0086 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "P0040009",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[歷史／過渡／更名銜接條款] 條文仍出現已於 2012 年裁撤／改制之「行政院新聞局」（現為：2012年5月20日裁撤（業務移交文化部、外交部、NCC及行政院新聞傳播處））。" }
theorem fault_Outdated_4_0086_ok :
    fault_Outdated_4_0086.ok law_P0040009 none none = true := by
  decide +kernel

def fault_Outdated_4_0087 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "P0040009",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院新聞局」（現為：2012年5月20日裁撤（業務移交文化部、外交部、NCC及行政院新聞傳播處））。" }
theorem fault_Outdated_4_0087_ok :
    fault_Outdated_4_0087.ok law_P0040009 none none = true := by
  decide +kernel

def fault_Outdated_4_0088 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "P0050031",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院新聞局」（現為：2012年5月20日裁撤（業務移交文化部、外交部、NCC及行政院新聞傳播處））。" }
theorem fault_Outdated_4_0088_ok :
    fault_Outdated_4_0088.ok law_P0050031 none none = true := by
  decide +kernel

def fault_Outdated_4_0089 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "P0050033",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院新聞局」（現為：2012年5月20日裁撤（業務移交文化部、外交部、NCC及行政院新聞傳播處））。" }
theorem fault_Outdated_4_0089_ok :
    fault_Outdated_4_0089.ok law_P0050033 none none = true := by
  decide +kernel

def fault_Outdated_4_0090 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "P0050034",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院新聞局」（現為：2012年5月20日裁撤（業務移交文化部、外交部、NCC及行政院新聞傳播處））。" }
theorem fault_Outdated_4_0090_ok :
    fault_Outdated_4_0090.ok law_P0050034 none none = true := by
  decide +kernel

def fault_Outdated_4_0091 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "P0050035",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院新聞局」（現為：2012年5月20日裁撤（業務移交文化部、外交部、NCC及行政院新聞傳播處））。" }
theorem fault_Outdated_4_0091_ok :
    fault_Outdated_4_0091.ok law_P0050035 none none = true := by
  decide +kernel

def fault_Outdated_4_0092 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "P0050036",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院新聞局」（現為：2012年5月20日裁撤（業務移交文化部、外交部、NCC及行政院新聞傳播處））。" }
theorem fault_Outdated_4_0092_ok :
    fault_Outdated_4_0092.ok law_P0050036 none none = true := by
  decide +kernel

def fault_Outdated_4_0093 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "Q0000002",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院大陸委員會」（現為：大陸委員會（2018年7月2日改制更名））。" }
theorem fault_Outdated_4_0093_ok :
    fault_Outdated_4_0093.ok law_Q0000002 none none = true := by
  decide +kernel

def fault_Outdated_4_0094 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "Q0000003",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院大陸委員會」（現為：大陸委員會（2018年7月2日改制更名））。" }
theorem fault_Outdated_4_0094_ok :
    fault_Outdated_4_0094.ok law_Q0000003 none none = true := by
  decide +kernel

def fault_Outdated_4_0095 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "Q0000003",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院大陸委員會」（現為：大陸委員會（2018年7月2日改制更名））。" }
theorem fault_Outdated_4_0095_ok :
    fault_Outdated_4_0095.ok law_Q0000003 none none = true := by
  decide +kernel

def fault_Outdated_4_0096 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "Q0000004",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院大陸委員會」（現為：大陸委員會（2018年7月2日改制更名））。" }
theorem fault_Outdated_4_0096_ok :
    fault_Outdated_4_0096.ok law_Q0000004 none none = true := by
  decide +kernel

def fault_Outdated_4_0097 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "Q0000007",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院大陸委員會」（現為：大陸委員會（2018年7月2日改制更名））。" }
theorem fault_Outdated_4_0097_ok :
    fault_Outdated_4_0097.ok law_Q0000007 none none = true := by
  decide +kernel

def fault_Outdated_4_0098 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "Q0010002",
    srcArt := "46",
    srcLoc := some { artIdx := 45, artNo := "46" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院大陸委員會」（現為：大陸委員會（2018年7月2日改制更名））。" }
theorem fault_Outdated_4_0098_ok :
    fault_Outdated_4_0098.ok law_Q0010002 none none = true := by
  decide +kernel

def fault_Outdated_4_0099 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "Q0010007",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院大陸委員會」（現為：大陸委員會（2018年7月2日改制更名））。" }
theorem fault_Outdated_4_0099_ok :
    fault_Outdated_4_0099.ok law_Q0010007 none none = true := by
  decide +kernel

def fault_Outdated_4_0100 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "Q0010009",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院大陸委員會」（現為：大陸委員會（2018年7月2日改制更名））。" }
theorem fault_Outdated_4_0100_ok :
    fault_Outdated_4_0100.ok law_Q0010009 none none = true := by
  decide +kernel

def fault_Outdated_4_0101 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "Q0030001",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院新聞局」（現為：2012年5月20日裁撤（業務移交文化部、外交部、NCC及行政院新聞傳播處））。" }
theorem fault_Outdated_4_0101_ok :
    fault_Outdated_4_0101.ok law_Q0030001 none none = true := by
  decide +kernel

def fault_Outdated_4_0102 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "Q0040004",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院金融監督管理委員會」（現為：金融監督管理委員會（2012年7月1日改制））。" }
theorem fault_Outdated_4_0102_ok :
    fault_Outdated_4_0102.ok law_Q0040004 none none = true := by
  decide +kernel

def fault_Outdated_4_0103 : Fault :=
  { kind := .archaicRelic,
    srcLaw := "Q0040018",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[現行實質條文] 仍使用1940年代舊幣制用語「國幣」（紙幣／硬幣舊稱）。" }
theorem fault_Outdated_4_0103_ok :
    fault_Outdated_4_0103.ok law_Q0040018 none none = true := by
  decide +kernel

def fault_Outdated_4_0104 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "Q0060002",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「交通部觀光局」（現為：交通部觀光署（2023年9月15日升格改制））。" }
theorem fault_Outdated_4_0104_ok :
    fault_Outdated_4_0104.ok law_Q0060002 none none = true := by
  decide +kernel

def fault_Outdated_4_0105 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "Q0060006",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院國軍退除役官兵輔導委員會」（現為：國軍退除役官兵輔導委員會（2013年11月1日更名改制））。" }
theorem fault_Outdated_4_0105_ok :
    fault_Outdated_4_0105.ok law_Q0060006 none none = true := by
  decide +kernel

def fault_Outdated_4_0106 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "Q0060007",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「國防部後備司令部」（現為：國防部全民防衛動員署後備指揮部（2013年改制後備指揮部））。" }
theorem fault_Outdated_4_0106_ok :
    fault_Outdated_4_0106.ok law_Q0060007 none none = true := by
  decide +kernel

def fault_Outdated_4_0107 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "Q0060008",
    srcArt := "10",
    srcLoc := some { artIdx := 10, artNo := "10" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院大陸委員會」（現為：大陸委員會（2018年7月2日改制更名））。" }
theorem fault_Outdated_4_0107_ok :
    fault_Outdated_4_0107.ok law_Q0060008 none none = true := by
  decide +kernel

def fault_Outdated_4_0108 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "Q0060009",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院大陸委員會」（現為：大陸委員會（2018年7月2日改制更名））。" }
theorem fault_Outdated_4_0108_ok :
    fault_Outdated_4_0108.ok law_Q0060009 none none = true := by
  decide +kernel

def fault_Outdated_4_0109 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "Q0060009",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院大陸委員會」（現為：大陸委員會（2018年7月2日改制更名））。" }
theorem fault_Outdated_4_0109_ok :
    fault_Outdated_4_0109.ok law_Q0060009 none none = true := by
  decide +kernel

def fault_Outdated_4_0110 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "Q0060009",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院大陸委員會」（現為：大陸委員會（2018年7月2日改制更名））。" }
theorem fault_Outdated_4_0110_ok :
    fault_Outdated_4_0110.ok law_Q0060009 none none = true := by
  decide +kernel

def fault_Outdated_4_0111 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "R0030002",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省政府」（現為：1998年精省虛級化，臺灣省政府（2018）及福建省政府（2019）均已去任務化）。" }
theorem fault_Outdated_4_0111_ok :
    fault_Outdated_4_0111.ok law_R0030002 none none = true := by
  decide +kernel

def fault_Outdated_4_0112 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "R0030002",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省諮議會」（現為：2018年去任務化）。" }
theorem fault_Outdated_4_0112_ok :
    fault_Outdated_4_0112.ok law_R0030002 none none = true := by
  decide +kernel

def fault_Outdated_4_0113 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "S0000016",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院人事行政局」（現為：行政院人事行政總處（2012年2月6日改制））。" }
theorem fault_Outdated_4_0113_ok :
    fault_Outdated_4_0113.ok law_S0000016 none none = true := by
  decide +kernel

def fault_Outdated_4_0114 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "S0020006",
    srcArt := "14",
    srcLoc := some { artIdx := 13, artNo := "14" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院海岸巡防署」（現為：海洋委員會海巡署（2018年4月28日改隸海洋委員會））。" }
theorem fault_Outdated_4_0114_ok :
    fault_Outdated_4_0114.ok law_S0020006 none none = true := by
  decide +kernel

def fault_Outdated_4_0115 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "S0020006",
    srcArt := "17-2",
    srcLoc := some { artIdx := 18, artNo := "17-2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院海岸巡防署」（現為：海洋委員會海巡署（2018年4月28日改隸海洋委員會））。" }
theorem fault_Outdated_4_0115_ok :
    fault_Outdated_4_0115.ok law_S0020006 none none = true := by
  decide +kernel

def fault_Outdated_4_0116 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "S0020022",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省（市）政府」（現為：直轄市及縣（市）政府（1998年精省、2018–2019年兩省政府均已去任務化））。" }
theorem fault_Outdated_4_0116_ok :
    fault_Outdated_4_0116.ok law_S0020022 none none = true := by
  decide +kernel

def fault_Outdated_4_0117 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "S0020022",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省（市）政府」（現為：直轄市及縣（市）政府（1998年精省、2018–2019年兩省政府均已去任務化））。" }
theorem fault_Outdated_4_0117_ok :
    fault_Outdated_4_0117.ok law_S0020022 none none = true := by
  decide +kernel

def fault_Outdated_4_0118 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "S0020026",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省政府」（現為：1998年精省虛級化，臺灣省政府（2018）及福建省政府（2019）均已去任務化）。" }
theorem fault_Outdated_4_0118_ok :
    fault_Outdated_4_0118.ok law_S0020026 none none = true := by
  decide +kernel

def fault_Outdated_4_0119 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "S0020026",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省諮議會」（現為：2018年去任務化）。" }
theorem fault_Outdated_4_0119_ok :
    fault_Outdated_4_0119.ok law_S0020026 none none = true := by
  decide +kernel

def fault_Outdated_4_0120 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "S0020037",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省政府」（現為：1998年精省虛級化，臺灣省政府（2018）及福建省政府（2019）均已去任務化）。" }
theorem fault_Outdated_4_0120_ok :
    fault_Outdated_4_0120.ok law_S0020037 none none = true := by
  decide +kernel

def fault_Outdated_4_0121 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "S0020037",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省諮議會」（現為：2018年去任務化）。" }
theorem fault_Outdated_4_0121_ok :
    fault_Outdated_4_0121.ok law_S0020037 none none = true := by
  decide +kernel

def fault_Outdated_4_0122 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "S0020044",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省政府」（現為：1998年精省虛級化，臺灣省政府（2018）及福建省政府（2019）均已去任務化）。" }
theorem fault_Outdated_4_0122_ok :
    fault_Outdated_4_0122.ok law_S0020044 none none = true := by
  decide +kernel

def fault_Outdated_4_0123 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "S0020044",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省諮議會」（現為：2018年去任務化）。" }
theorem fault_Outdated_4_0123_ok :
    fault_Outdated_4_0123.ok law_S0020044 none none = true := by
  decide +kernel

def fault_Outdated_4_0124 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "S0030018",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省政府」（現為：1998年精省虛級化，臺灣省政府（2018）及福建省政府（2019）均已去任務化）。" }
theorem fault_Outdated_4_0124_ok :
    fault_Outdated_4_0124.ok law_S0030018 none none = true := by
  decide +kernel

def fault_Outdated_4_0125 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "S0030018",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省政府」（現為：1998年精省虛級化，臺灣省政府（2018）及福建省政府（2019）均已去任務化）。" }
theorem fault_Outdated_4_0125_ok :
    fault_Outdated_4_0125.ok law_S0030018 none none = true := by
  decide +kernel

def fault_Outdated_4_0126 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "S0030018",
    srcArt := "13",
    srcLoc := some { artIdx := 12, artNo := "13" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省政府」（現為：1998年精省虛級化，臺灣省政府（2018）及福建省政府（2019）均已去任務化）。" }
theorem fault_Outdated_4_0126_ok :
    fault_Outdated_4_0126.ok law_S0030018 none none = true := by
  decide +kernel

def fault_Outdated_4_0127 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "S0030018",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省政府」（現為：1998年精省虛級化，臺灣省政府（2018）及福建省政府（2019）均已去任務化）。" }
theorem fault_Outdated_4_0127_ok :
    fault_Outdated_4_0127.ok law_S0030018 none none = true := by
  decide +kernel

def fault_Outdated_4_0128 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "S0030019",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省政府」（現為：1998年精省虛級化，臺灣省政府（2018）及福建省政府（2019）均已去任務化）。" }
theorem fault_Outdated_4_0128_ok :
    fault_Outdated_4_0128.ok law_S0030019 none none = true := by
  decide +kernel

def fault_Outdated_4_0129 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "S0030019",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省政府」（現為：1998年精省虛級化，臺灣省政府（2018）及福建省政府（2019）均已去任務化）。" }
theorem fault_Outdated_4_0129_ok :
    fault_Outdated_4_0129.ok law_S0030019 none none = true := by
  decide +kernel

def fault_Outdated_4_0130 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "S0030019",
    srcArt := "13",
    srcLoc := some { artIdx := 12, artNo := "13" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省政府」（現為：1998年精省虛級化，臺灣省政府（2018）及福建省政府（2019）均已去任務化）。" }
theorem fault_Outdated_4_0130_ok :
    fault_Outdated_4_0130.ok law_S0030019 none none = true := by
  decide +kernel

def fault_Outdated_4_0131 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "S0030019",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省政府」（現為：1998年精省虛級化，臺灣省政府（2018）及福建省政府（2019）均已去任務化）。" }
theorem fault_Outdated_4_0131_ok :
    fault_Outdated_4_0131.ok law_S0030019 none none = true := by
  decide +kernel

def fault_Outdated_4_0132 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "S0080018",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院金融監督管理委員會」（現為：金融監督管理委員會（2012年7月1日改制））。" }
theorem fault_Outdated_4_0132_ok :
    fault_Outdated_4_0132.ok law_S0080018 none none = true := by
  decide +kernel

def fault_Outdated_4_0133 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "S0080018",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2012 年裁撤／改制之「行政院金融監督管理委員會」（現為：金融監督管理委員會（2012年7月1日改制））。" }
theorem fault_Outdated_4_0133_ok :
    fault_Outdated_4_0133.ok law_S0080018 none none = true := by
  decide +kernel

def fault_Outdated_4_0134 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "S0080019",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2015 年裁撤／改制之「內政部入出國及移民署」（現為：內政部移民署（2015年1月2日更名改制））。" }
theorem fault_Outdated_4_0134_ok :
    fault_Outdated_4_0134.ok law_S0080019 none none = true := by
  decide +kernel

def fault_Outdated_4_0135 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "S0080023",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「經濟部能源局」（現為：經濟部能源署（2023年9月26日改制））。" }
theorem fault_Outdated_4_0135_ok :
    fault_Outdated_4_0135.ok law_S0080023 none none = true := by
  decide +kernel

def fault_Outdated_4_0136 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "S0080023",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「經濟部能源局」（現為：經濟部能源署（2023年9月26日改制））。" }
theorem fault_Outdated_4_0136_ok :
    fault_Outdated_4_0136.ok law_S0080023 none none = true := by
  decide +kernel

def fault_Outdated_4_0137 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "S0080023",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2023 年裁撤／改制之「經濟部能源局」（現為：經濟部能源署（2023年9月26日改制））。" }
theorem fault_Outdated_4_0137_ok :
    fault_Outdated_4_0137.ok law_S0080023 none none = true := by
  decide +kernel

def fault_Outdated_4_0138 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "S0080027",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2013 年裁撤／改制之「行政院衛生署」（現為：衛生福利部（2013年7月23日升格改制））。" }
theorem fault_Outdated_4_0138_ok :
    fault_Outdated_4_0138.ok law_S0080027 none none = true := by
  decide +kernel

def fault_Outdated_4_0139 : Fault :=
  { kind := .expiredDeadline,
    srcLaw := "S0080037",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "現行條文仍保留已屆期 8 年之法定截止期限：民國 107 年（西元 2018 年）前之作為義務。" }
theorem fault_Outdated_4_0139_ok :
    fault_Outdated_4_0139.ok law_S0080037 none none = true := by
  decide +kernel

def fault_Outdated_4_0140 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "S0110018",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省政府」（現為：1998年精省虛級化，臺灣省政府（2018）及福建省政府（2019）均已去任務化）。" }
theorem fault_Outdated_4_0140_ok :
    fault_Outdated_4_0140.ok law_S0110018 none none = true := by
  decide +kernel

def fault_Outdated_4_0141 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "S0110018",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省諮議會」（現為：2018年去任務化）。" }
theorem fault_Outdated_4_0141_ok :
    fault_Outdated_4_0141.ok law_S0110018 none none = true := by
  decide +kernel

def fault_Outdated_4_0142 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "S0110042",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「行政院海岸巡防署」（現為：海洋委員會海巡署（2018年4月28日改隸海洋委員會））。" }
theorem fault_Outdated_4_0142_ok :
    fault_Outdated_4_0142.ok law_S0110042 none none = true := by
  decide +kernel

def fault_Outdated_4_0143 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "S0120002",
    srcArt := "21",
    srcLoc := some { artIdx := 20, artNo := "21" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省政府」（現為：1998年精省虛級化，臺灣省政府（2018）及福建省政府（2019）均已去任務化）。" }
theorem fault_Outdated_4_0143_ok :
    fault_Outdated_4_0143.ok law_S0120002 none none = true := by
  decide +kernel

def fault_Outdated_4_0144 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "S0120002",
    srcArt := "21",
    srcLoc := some { artIdx := 20, artNo := "21" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省諮議會」（現為：2018年去任務化）。" }
theorem fault_Outdated_4_0144_ok :
    fault_Outdated_4_0144.ok law_S0120002 none none = true := by
  decide +kernel

def fault_Outdated_4_0145 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "T0010012",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2022 年裁撤／改制之「科技部」（現為：國家科學及技術委員會（2022年7月27日改制））。" }
theorem fault_Outdated_4_0145_ok :
    fault_Outdated_4_0145.ok law_T0010012 none none = true := by
  decide +kernel

def fault_Outdated_4_0146 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "T0010012",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省政府」（現為：1998年精省虛級化，臺灣省政府（2018）及福建省政府（2019）均已去任務化）。" }
theorem fault_Outdated_4_0146_ok :
    fault_Outdated_4_0146.ok law_T0010012 none none = true := by
  decide +kernel

def fault_Outdated_4_0147 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "T0010012",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省諮議會」（現為：2018年去任務化）。" }
theorem fault_Outdated_4_0147_ok :
    fault_Outdated_4_0147.ok law_T0010012 none none = true := by
  decide +kernel

def fault_Outdated_4_0148 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "T0010012",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省政府」（現為：1998年精省虛級化，臺灣省政府（2018）及福建省政府（2019）均已去任務化）。" }
theorem fault_Outdated_4_0148_ok :
    fault_Outdated_4_0148.ok law_T0010012 none none = true := by
  decide +kernel

def fault_Outdated_4_0149 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "T0010012",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2018 年裁撤／改制之「省諮議會」（現為：2018年去任務化）。" }
theorem fault_Outdated_4_0149_ok :
    fault_Outdated_4_0149.ok law_T0010012 none none = true := by
  decide +kernel

def fault_Outdated_4_0150 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "T0020031",
    srcArt := "18",
    srcLoc := some { artIdx := 17, artNo := "18" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2022 年裁撤／改制之「科技部」（現為：國家科學及技術委員會（2022年7月27日改制））。" }
theorem fault_Outdated_4_0150_ok :
    fault_Outdated_4_0150.ok law_T0020031 none none = true := by
  decide +kernel

def fault_Outdated_4_0151 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "T0020031",
    srcArt := "20",
    srcLoc := some { artIdx := 19, artNo := "20" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2022 年裁撤／改制之「科技部」（現為：國家科學及技術委員會（2022年7月27日改制））。" }
theorem fault_Outdated_4_0151_ok :
    fault_Outdated_4_0151.ok law_T0020031 none none = true := by
  decide +kernel

def fault_Outdated_4_0152 : Fault :=
  { kind := .outdatedAgency,
    srcLaw := "T0020031",
    srcArt := "27",
    srcLoc := some { artIdx := 26, artNo := "27" },
    targetLaw := none,
    targetArt := none,
    evidence := .recorded "[賦予現行職權／義務] 條文仍出現已於 2022 年裁撤／改制之「科技部」（現為：國家科學及技術委員會（2022年7月27日改制））。" }
theorem fault_Outdated_4_0152_ok :
    fault_Outdated_4_0152.ok law_T0020031 none none = true := by
  decide +kernel

end TwLaw.Generated.Faults
