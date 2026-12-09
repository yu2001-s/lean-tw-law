import TwLaw.Kernel.Basic
import TwLaw.Kernel.Index
import TwLaw.Kernel.Fault
import TwLaw.Generated.Laws.PrefixA_0
import TwLaw.Generated.Laws.PrefixA_1
import TwLaw.Generated.Laws.PrefixA_2
import TwLaw.Generated.Laws.PrefixA_3
import TwLaw.Generated.Laws.PrefixB_1
import TwLaw.Generated.Laws.PrefixC_0
import TwLaw.Generated.Laws.PrefixD_0
import TwLaw.Generated.Laws.PrefixD_1
import TwLaw.Generated.Laws.PrefixD_2
import TwLaw.Generated.Laws.PrefixD_3
import TwLaw.Generated.Laws.PrefixD_4
import TwLaw.Generated.Laws.PrefixD_5
import TwLaw.Generated.Laws.PrefixD_6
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
import TwLaw.Generated.Laws.PrefixL_0
import TwLaw.Generated.Laws.PrefixL_2
import TwLaw.Generated.Laws.PrefixM_0
import TwLaw.Generated.Laws.PrefixN_0
import TwLaw.Generated.Laws.PrefixQ
import TwLaw.Generated.Laws.PrefixR
import TwLaw.Generated.Laws.PrefixS_0
import TwLaw.Generated.Laws.PrefixS_1
import TwLaw.Generated.Laws.PrefixU

/-! Kernel-proved fault certificates: RefToRepealed_0 (250 faults). -/

namespace TwLaw.Generated.Faults
open TwLaw.Generated.Laws

def fault_RefToRepealed_0_0001 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "A0000015",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0000005",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0001_ok :
    fault_RefToRepealed_0_0001.ok law_A0000015 (some law_A0000005) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0002 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "A0010044",
    srcArt := "33-2",
    srcLoc := some { artIdx := 40, artNo := "33-2" },
    targetLaw := some "S0080001",
    targetArt := some "4",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0002_ok :
    fault_RefToRepealed_0_0002.ok law_A0010044 (some law_S0080001) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0003 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "A0010091",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := some "S0080001",
    targetArt := some "4",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0003_ok :
    fault_RefToRepealed_0_0003.ok law_A0010091 (some law_S0080001) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0004 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "A0010091",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := some "S0080002",
    targetArt := some "7",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0004_ok :
    fault_RefToRepealed_0_0004.ok law_A0010091 (some law_S0080002) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0005 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "A0010091",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := some "S0080001",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0005_ok :
    fault_RefToRepealed_0_0005.ok law_A0010091 (some law_S0080001) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0006 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "A0010091",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := some "S0080003",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0006_ok :
    fault_RefToRepealed_0_0006.ok law_A0010091 (some law_S0080003) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0007 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "A0030121",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := some "F0070011",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0007_ok :
    fault_RefToRepealed_0_0007.ok law_A0030121 (some law_F0070011) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0008 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "A0030121",
    srcArt := "9-1",
    srcLoc := some { artIdx := 9, artNo := "9-1" },
    targetLaw := some "F0070011",
    targetArt := some "14-1",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0008_ok :
    fault_RefToRepealed_0_0008.ok law_A0030121 (some law_F0070011) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0009 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "C0010006",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "C0000010",
    targetArt := some "2",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0009_ok :
    fault_RefToRepealed_0_0009.ok law_C0010006 (some law_C0000010) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0010 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "C0010006",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "C0000010",
    targetArt := some "3",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0010_ok :
    fault_RefToRepealed_0_0010.ok law_C0010006 (some law_C0000010) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0011 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "C0010006",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "C0000010",
    targetArt := some "4",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0011_ok :
    fault_RefToRepealed_0_0011.ok law_C0010006 (some law_C0000010) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0012 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "C0010006",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "C0000010",
    targetArt := some "5",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0012_ok :
    fault_RefToRepealed_0_0012.ok law_C0010006 (some law_C0000010) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0013 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "C0010006",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "C0000010",
    targetArt := some "6",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0013_ok :
    fault_RefToRepealed_0_0013.ok law_C0010006 (some law_C0000010) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0014 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "C0010006",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "C0000010",
    targetArt := some "7",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0014_ok :
    fault_RefToRepealed_0_0014.ok law_C0010006 (some law_C0000010) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0015 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "C0010007",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "C0000010",
    targetArt := some "2",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0015_ok :
    fault_RefToRepealed_0_0015.ok law_C0010007 (some law_C0000010) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0016 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "C0010007",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "C0000005",
    targetArt := some "2",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0016_ok :
    fault_RefToRepealed_0_0016.ok law_C0010007 (some law_C0000005) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0017 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "C0010007",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "C0000010",
    targetArt := some "2",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0017_ok :
    fault_RefToRepealed_0_0017.ok law_C0010007 (some law_C0000010) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0018 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "C0010007",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "C0000010",
    targetArt := some "3",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0018_ok :
    fault_RefToRepealed_0_0018.ok law_C0010007 (some law_C0000010) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0019 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "C0010007",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "C0000010",
    targetArt := some "4",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0019_ok :
    fault_RefToRepealed_0_0019.ok law_C0010007 (some law_C0000010) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0020 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "C0010007",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "C0000010",
    targetArt := some "5",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0020_ok :
    fault_RefToRepealed_0_0020.ok law_C0010007 (some law_C0000010) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0021 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "C0010007",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "C0000010",
    targetArt := some "6",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0021_ok :
    fault_RefToRepealed_0_0021.ok law_C0010007 (some law_C0000010) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0022 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "C0010007",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "C0000010",
    targetArt := some "7",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0022_ok :
    fault_RefToRepealed_0_0022.ok law_C0010007 (some law_C0000010) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0023 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "C0010007",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "C0000005",
    targetArt := some "2",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0023_ok :
    fault_RefToRepealed_0_0023.ok law_C0010007 (some law_C0000005) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0024 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "C0010007",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "C0000005",
    targetArt := some "3",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0024_ok :
    fault_RefToRepealed_0_0024.ok law_C0010007 (some law_C0000005) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0025 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "C0010007",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "C0000005",
    targetArt := some "4",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0025_ok :
    fault_RefToRepealed_0_0025.ok law_C0010007 (some law_C0000005) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0026 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "C0010007",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "C0000005",
    targetArt := some "5",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0026_ok :
    fault_RefToRepealed_0_0026.ok law_C0010007 (some law_C0000005) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0027 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "C0010007",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "C0000005",
    targetArt := some "6",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0027_ok :
    fault_RefToRepealed_0_0027.ok law_C0010007 (some law_C0000005) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0028 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "C0010017",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "C0000010",
    targetArt := some "2",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0028_ok :
    fault_RefToRepealed_0_0028.ok law_C0010017 (some law_C0000010) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0029 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "C0010017",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "C0000005",
    targetArt := some "2",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0029_ok :
    fault_RefToRepealed_0_0029.ok law_C0010017 (some law_C0000005) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0030 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "C0010017",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "C0000010",
    targetArt := some "2",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0030_ok :
    fault_RefToRepealed_0_0030.ok law_C0010017 (some law_C0000010) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0031 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "C0010017",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "C0000010",
    targetArt := some "3",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0031_ok :
    fault_RefToRepealed_0_0031.ok law_C0010017 (some law_C0000010) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0032 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "C0010017",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "C0000010",
    targetArt := some "4",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0032_ok :
    fault_RefToRepealed_0_0032.ok law_C0010017 (some law_C0000010) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0033 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "C0010017",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "C0000010",
    targetArt := some "5",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0033_ok :
    fault_RefToRepealed_0_0033.ok law_C0010017 (some law_C0000010) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0034 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "C0010017",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "C0000010",
    targetArt := some "6",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0034_ok :
    fault_RefToRepealed_0_0034.ok law_C0010017 (some law_C0000010) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0035 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "C0010017",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "C0000010",
    targetArt := some "7",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0035_ok :
    fault_RefToRepealed_0_0035.ok law_C0010017 (some law_C0000010) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0036 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "C0010017",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "C0000005",
    targetArt := some "2",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0036_ok :
    fault_RefToRepealed_0_0036.ok law_C0010017 (some law_C0000005) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0037 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "C0010017",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "C0000005",
    targetArt := some "3",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0037_ok :
    fault_RefToRepealed_0_0037.ok law_C0010017 (some law_C0000005) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0038 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "C0010017",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "C0000005",
    targetArt := some "4",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0038_ok :
    fault_RefToRepealed_0_0038.ok law_C0010017 (some law_C0000005) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0039 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "C0010017",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "C0000005",
    targetArt := some "5",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0039_ok :
    fault_RefToRepealed_0_0039.ok law_C0010017 (some law_C0000005) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0040 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "C0010017",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "C0000005",
    targetArt := some "6",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0040_ok :
    fault_RefToRepealed_0_0040.ok law_C0010017 (some law_C0000005) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0041 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "C0010018",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "C0000005",
    targetArt := some "2",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0041_ok :
    fault_RefToRepealed_0_0041.ok law_C0010018 (some law_C0000005) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0042 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "C0010018",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "C0000005",
    targetArt := some "3",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0042_ok :
    fault_RefToRepealed_0_0042.ok law_C0010018 (some law_C0000005) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0043 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "C0010018",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "C0000005",
    targetArt := some "4",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0043_ok :
    fault_RefToRepealed_0_0043.ok law_C0010018 (some law_C0000005) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0044 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "C0010018",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "C0000005",
    targetArt := some "5",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0044_ok :
    fault_RefToRepealed_0_0044.ok law_C0010018 (some law_C0000005) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0045 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "C0010018",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "C0000005",
    targetArt := some "6",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0045_ok :
    fault_RefToRepealed_0_0045.ok law_C0010018 (some law_C0000005) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0046 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "C0010018",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "C0000004",
    targetArt := some "5",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0046_ok :
    fault_RefToRepealed_0_0046.ok law_C0010018 (some law_C0000004) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0047 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "C0010018",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "A0030024",
    targetArt := some "18",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0047_ok :
    fault_RefToRepealed_0_0047.ok law_C0010018 (some law_A0030024) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0048 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "C0010018",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "C0000005",
    targetArt := some "4",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0048_ok :
    fault_RefToRepealed_0_0048.ok law_C0010018 (some law_C0000005) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0049 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "C0010018",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "C0000005",
    targetArt := some "5",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0049_ok :
    fault_RefToRepealed_0_0049.ok law_C0010018 (some law_C0000005) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0050 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "C0010023",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "D0050002",
    targetArt := some "17",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0050_ok :
    fault_RefToRepealed_0_0050.ok law_C0010023 (some law_D0050002) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0051 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "D0000128",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "D0000123",
    targetArt := some "7-2",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0051_ok :
    fault_RefToRepealed_0_0051.ok law_D0000128 (some law_D0000123) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0052 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "D0070073",
    srcArt := "36",
    srcLoc := some { artIdx := 35, artNo := "36" },
    targetLaw := some "D0070074",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0052_ok :
    fault_RefToRepealed_0_0052.ok law_D0070073 (some law_D0070074) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0053 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "D0070110",
    srcArt := "66",
    srcLoc := some { artIdx := 65, artNo := "66" },
    targetLaw := some "D0070120",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0053_ok :
    fault_RefToRepealed_0_0053.ok law_D0070110 (some law_D0070120) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0054 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "F0120006",
    srcArt := "38",
    srcLoc := some { artIdx := 37, artNo := "38" },
    targetLaw := some "F0070004",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0054_ok :
    fault_RefToRepealed_0_0054.ok law_F0120006 (some law_F0070004) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0055 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "F0140013",
    srcArt := "16",
    srcLoc := some { artIdx := 15, artNo := "16" },
    targetLaw := some "D0070081",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0055_ok :
    fault_RefToRepealed_0_0055.ok law_F0140013 (some law_D0070081) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0056 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "F0140013",
    srcArt := "23",
    srcLoc := some { artIdx := 24, artNo := "23" },
    targetLaw := some "D0070081",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0056_ok :
    fault_RefToRepealed_0_0056.ok law_F0140013 (some law_D0070081) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0057 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "G0350037",
    srcArt := "20",
    srcLoc := some { artIdx := 19, artNo := "20" },
    targetLaw := some "S0080001",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0057_ok :
    fault_RefToRepealed_0_0057.ok law_G0350037 (some law_S0080001) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0058 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "G0370001",
    srcArt := "52",
    srcLoc := some { artIdx := 51, artNo := "52" },
    targetLaw := some "D0070081",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0058_ok :
    fault_RefToRepealed_0_0058.ok law_G0370001 (some law_D0070081) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0059 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "G0380254",
    srcArt := "26",
    srcLoc := some { artIdx := 25, artNo := "26" },
    targetLaw := some "G0380207",
    targetArt := some "30",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0059_ok :
    fault_RefToRepealed_0_0059.ok law_G0380254 (some law_G0380207) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0060 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "G0380254",
    srcArt := "26",
    srcLoc := some { artIdx := 25, artNo := "26" },
    targetLaw := some "G0380207",
    targetArt := some "4",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0060_ok :
    fault_RefToRepealed_0_0060.ok law_G0380254 (some law_G0380207) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0061 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "H0070031",
    srcArt := "21",
    srcLoc := some { artIdx := 20, artNo := "21" },
    targetLaw := some "S0020003",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0061_ok :
    fault_RefToRepealed_0_0061.ok law_H0070031 (some law_S0020003) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0062 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "H0070031",
    srcArt := "63",
    srcLoc := some { artIdx := 62, artNo := "63" },
    targetLaw := some "H0070007",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0062_ok :
    fault_RefToRepealed_0_0062.ok law_H0070031 (some law_H0070007) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0063 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "H0070062",
    srcArt := "16",
    srcLoc := some { artIdx := 15, artNo := "16" },
    targetLaw := some "H0150004",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0063_ok :
    fault_RefToRepealed_0_0063.ok law_H0070062 (some law_H0150004) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0064 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "H0070071",
    srcArt := "21",
    srcLoc := some { artIdx := 20, artNo := "21" },
    targetLaw := some "S0020003",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0064_ok :
    fault_RefToRepealed_0_0064.ok law_H0070071 (some law_S0020003) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0065 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "H0070071",
    srcArt := "28",
    srcLoc := some { artIdx := 27, artNo := "28" },
    targetLaw := some "S0020003",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0065_ok :
    fault_RefToRepealed_0_0065.ok law_H0070071 (some law_S0020003) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0066 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "H0150017",
    srcArt := "21",
    srcLoc := some { artIdx := 23, artNo := "21" },
    targetLaw := some "S0020029",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0066_ok :
    fault_RefToRepealed_0_0066.ok law_H0150017 (some law_S0020029) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0067 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "I0020006",
    srcArt := "116",
    srcLoc := some { artIdx := 116, artNo := "116" },
    targetLaw := some "I0020011",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0067_ok :
    fault_RefToRepealed_0_0067.ok law_I0020006 (some law_I0020011) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0068 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "I0030002",
    srcArt := "85",
    srcLoc := some { artIdx := 98, artNo := "85" },
    targetLaw := some "D0080077",
    targetArt := some "54",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0068_ok :
    fault_RefToRepealed_0_0068.ok law_I0030002 (some law_D0080077) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0069 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "J0020001",
    srcArt := "82",
    srcLoc := some { artIdx := 81, artNo := "82" },
    targetLaw := some "J0020005",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0069_ok :
    fault_RefToRepealed_0_0069.ok law_J0020001 (some law_J0020005) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0070 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "J0070009",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "S0020029",
    targetArt := some "5",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0070_ok :
    fault_RefToRepealed_0_0070.ok law_J0070009 (some law_S0020029) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0071 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "J0070009",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "S0020029",
    targetArt := some "5",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0071_ok :
    fault_RefToRepealed_0_0071.ok law_J0070009 (some law_S0020029) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0072 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "J0070009",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "S0020029",
    targetArt := some "5",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0072_ok :
    fault_RefToRepealed_0_0072.ok law_J0070009 (some law_S0020029) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0073 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "J0150011",
    srcArt := "15",
    srcLoc := some { artIdx := 14, artNo := "15" },
    targetLaw := some "S0020016",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0073_ok :
    fault_RefToRepealed_0_0073.ok law_J0150011 (some law_S0020016) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0074 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0000061",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := some "S0020016",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0074_ok :
    fault_RefToRepealed_0_0074.ok law_K0000061 (some law_S0020016) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0075 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0000064",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "K0000063",
    targetArt := some "15",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0075_ok :
    fault_RefToRepealed_0_0075.ok law_K0000064 (some law_K0000063) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0076 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0000065",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "K0000063",
    targetArt := some "15",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0076_ok :
    fault_RefToRepealed_0_0076.ok law_K0000065 (some law_K0000063) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0077 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0000066",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "K0000063",
    targetArt := some "15",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0077_ok :
    fault_RefToRepealed_0_0077.ok law_K0000066 (some law_K0000063) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0078 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0000067",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "K0000063",
    targetArt := some "15",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0078_ok :
    fault_RefToRepealed_0_0078.ok law_K0000067 (some law_K0000063) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0079 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0000068",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "K0000063",
    targetArt := some "15",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0079_ok :
    fault_RefToRepealed_0_0079.ok law_K0000068 (some law_K0000063) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0080 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0000069",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "K0000063",
    targetArt := some "15",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0080_ok :
    fault_RefToRepealed_0_0080.ok law_K0000069 (some law_K0000063) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0081 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0000071",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "K0000070",
    targetArt := some "15",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0081_ok :
    fault_RefToRepealed_0_0081.ok law_K0000071 (some law_K0000070) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0082 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0000072",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "K0000070",
    targetArt := some "15",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0082_ok :
    fault_RefToRepealed_0_0082.ok law_K0000072 (some law_K0000070) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0083 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0000073",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "K0000070",
    targetArt := some "15",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0083_ok :
    fault_RefToRepealed_0_0083.ok law_K0000073 (some law_K0000070) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0084 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0000075",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "K0000074",
    targetArt := some "15",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0084_ok :
    fault_RefToRepealed_0_0084.ok law_K0000075 (some law_K0000074) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0085 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0000076",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "K0000074",
    targetArt := some "15",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0085_ok :
    fault_RefToRepealed_0_0085.ok law_K0000076 (some law_K0000074) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0086 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0000077",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "K0000074",
    targetArt := some "15",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0086_ok :
    fault_RefToRepealed_0_0086.ok law_K0000077 (some law_K0000074) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0087 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0000078",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "K0000074",
    targetArt := some "15",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0087_ok :
    fault_RefToRepealed_0_0087.ok law_K0000078 (some law_K0000074) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0088 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0000080",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "K0000079",
    targetArt := some "14",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0088_ok :
    fault_RefToRepealed_0_0088.ok law_K0000080 (some law_K0000079) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0089 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0000081",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "K0000079",
    targetArt := some "14",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0089_ok :
    fault_RefToRepealed_0_0089.ok law_K0000081 (some law_K0000079) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0090 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0000082",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "K0000074",
    targetArt := some "15",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0090_ok :
    fault_RefToRepealed_0_0090.ok law_K0000082 (some law_K0000074) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0091 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0000106",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := some "S0020003",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0091_ok :
    fault_RefToRepealed_0_0091.ok law_K0000106 (some law_S0020003) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0092 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0000107",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := some "S0020003",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0092_ok :
    fault_RefToRepealed_0_0092.ok law_K0000107 (some law_S0020003) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0093 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0000145",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := some "S0080001",
    targetArt := some "16",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0093_ok :
    fault_RefToRepealed_0_0093.ok law_K0000145 (some law_S0080001) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0094 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0000145",
    srcArt := "19",
    srcLoc := some { artIdx := 18, artNo := "19" },
    targetLaw := some "S0090001",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0094_ok :
    fault_RefToRepealed_0_0094.ok law_K0000145 (some law_S0090001) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0095 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0040012",
    srcArt := "37",
    srcLoc := some { artIdx := 53, artNo := "37" },
    targetLaw := some "D0080051",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0095_ok :
    fault_RefToRepealed_0_0095.ok law_K0040012 (some law_D0080051) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0096 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0060111",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "J0030008",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0096_ok :
    fault_RefToRepealed_0_0096.ok law_K0060111 (some law_J0030008) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0097 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "L0020150",
    srcArt := "57",
    srcLoc := some { artIdx := 56, artNo := "57" },
    targetLaw := some "L0020005",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0097_ok :
    fault_RefToRepealed_0_0097.ok law_L0020150 (some law_L0020005) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0098 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "L0020150",
    srcArt := "58",
    srcLoc := some { artIdx := 57, artNo := "58" },
    targetLaw := some "L0020004",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0098_ok :
    fault_RefToRepealed_0_0098.ok law_L0020150 (some law_L0020004) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0099 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "L0050001",
    srcArt := "74-1",
    srcLoc := some { artIdx := 77, artNo := "74-1" },
    targetLaw := some "L0050039",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0099_ok :
    fault_RefToRepealed_0_0099.ok law_L0050001 (some law_L0050039) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0100 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "L0070024",
    srcArt := "39",
    srcLoc := some { artIdx := 38, artNo := "39" },
    targetLaw := some "L0020043",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0100_ok :
    fault_RefToRepealed_0_0100.ok law_L0070024 (some law_L0020043) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0101 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "M0000004",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "S0020016",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0101_ok :
    fault_RefToRepealed_0_0101.ok law_M0000004 (some law_S0020016) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0102 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "M0020001",
    srcArt := "22",
    srcLoc := some { artIdx := 24, artNo := "22" },
    targetLaw := some "J0040016",
    targetArt := some "27",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0102_ok :
    fault_RefToRepealed_0_0102.ok law_M0020001 (some law_J0040016) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0103 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "M0030039",
    srcArt := "34",
    srcLoc := some { artIdx := 33, artNo := "34" },
    targetLaw := some "M0030022",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0103_ok :
    fault_RefToRepealed_0_0103.ok law_M0030039 (some law_M0030022) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0104 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "N0050021",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "N0050013",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0104_ok :
    fault_RefToRepealed_0_0104.ok law_N0050021 (some law_N0050013) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0105 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "Q0010003",
    srcArt := "21",
    srcLoc := some { artIdx := 22, artNo := "21" },
    targetLaw := some "R0040008",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0105_ok :
    fault_RefToRepealed_0_0105.ok law_Q0010003 (some law_R0040008) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0106 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "S0020007",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "S0020016",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0106_ok :
    fault_RefToRepealed_0_0106.ok law_S0020007 (some law_S0020016) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0107 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "S0070001",
    srcArt := "24",
    srcLoc := some { artIdx := 24, artNo := "24" },
    targetLaw := some "H0150013",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0107_ok :
    fault_RefToRepealed_0_0107.ok law_S0070001 (some law_H0150013) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0108 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "S0080016",
    srcArt := "17",
    srcLoc := some { artIdx := 16, artNo := "17" },
    targetLaw := some "S0080004",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0108_ok :
    fault_RefToRepealed_0_0108.ok law_S0080016 (some law_S0080004) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0109 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "A0020047",
    srcArt := "25",
    srcLoc := some { artIdx := 24, artNo := "25" },
    targetLaw := some "A0030027",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0109_ok :
    fault_RefToRepealed_0_0109.ok law_A0020047 (some law_A0030027) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0110 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "A0020154",
    srcArt := "15",
    srcLoc := some { artIdx := 14, artNo := "15" },
    targetLaw := some "S0080001",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0110_ok :
    fault_RefToRepealed_0_0110.ok law_A0020154 (some law_S0080001) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0111 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "A0020154",
    srcArt := "15",
    srcLoc := some { artIdx := 14, artNo := "15" },
    targetLaw := some "S0080004",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0111_ok :
    fault_RefToRepealed_0_0111.ok law_A0020154 (some law_S0080004) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0112 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "A0020154",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "H0150004",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0112_ok :
    fault_RefToRepealed_0_0112.ok law_A0020154 (some law_H0150004) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0113 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "A0020206",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "D0020033",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0113_ok :
    fault_RefToRepealed_0_0113.ok law_A0020206 (some law_D0020033) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0114 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "A0030010",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "S0090001",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0114_ok :
    fault_RefToRepealed_0_0114.ok law_A0030010 (some law_S0090001) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0115 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "A0030031",
    srcArt := "14",
    srcLoc := some { artIdx := 13, artNo := "14" },
    targetLaw := some "A0030027",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0115_ok :
    fault_RefToRepealed_0_0115.ok law_A0030031 (some law_A0030027) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0116 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "A0030132",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "F0070011",
    targetArt := some "14-1",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0116_ok :
    fault_RefToRepealed_0_0116.ok law_A0030132 (some law_F0070011) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0117 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "A0030132",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "F0070011",
    targetArt := some "14-1",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0117_ok :
    fault_RefToRepealed_0_0117.ok law_A0030132 (some law_F0070011) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0118 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "A0030132",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "F0070011",
    targetArt := some "14-1",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0118_ok :
    fault_RefToRepealed_0_0118.ok law_A0030132 (some law_F0070011) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0119 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "A0030267",
    srcArt := "20",
    srcLoc := some { artIdx := 19, artNo := "20" },
    targetLaw := some "A0030230",
    targetArt := some "13",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0119_ok :
    fault_RefToRepealed_0_0119.ok law_A0030267 (some law_A0030230) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0120 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "A0030267",
    srcArt := "20",
    srcLoc := some { artIdx := 19, artNo := "20" },
    targetLaw := some "A0030230",
    targetArt := some "14",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0120_ok :
    fault_RefToRepealed_0_0120.ok law_A0030267 (some law_A0030230) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0121 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "A0030267",
    srcArt := "20",
    srcLoc := some { artIdx := 19, artNo := "20" },
    targetLaw := some "A0030230",
    targetArt := some "15",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0121_ok :
    fault_RefToRepealed_0_0121.ok law_A0030267 (some law_A0030230) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0122 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "A0030267",
    srcArt := "20",
    srcLoc := some { artIdx := 19, artNo := "20" },
    targetLaw := some "A0030230",
    targetArt := some "16",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0122_ok :
    fault_RefToRepealed_0_0122.ok law_A0030267 (some law_A0030230) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0123 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "A0030267",
    srcArt := "20",
    srcLoc := some { artIdx := 19, artNo := "20" },
    targetLaw := some "A0030230",
    targetArt := some "17",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0123_ok :
    fault_RefToRepealed_0_0123.ok law_A0030267 (some law_A0030230) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0124 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "A0030267",
    srcArt := "20",
    srcLoc := some { artIdx := 19, artNo := "20" },
    targetLaw := some "A0030230",
    targetArt := some "18",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0124_ok :
    fault_RefToRepealed_0_0124.ok law_A0030267 (some law_A0030230) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0125 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "A0030267",
    srcArt := "20",
    srcLoc := some { artIdx := 19, artNo := "20" },
    targetLaw := some "A0030230",
    targetArt := some "19",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0125_ok :
    fault_RefToRepealed_0_0125.ok law_A0030267 (some law_A0030230) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0126 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "A0030270",
    srcArt := "21",
    srcLoc := some { artIdx := 20, artNo := "21" },
    targetLaw := some "D0080018",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0126_ok :
    fault_RefToRepealed_0_0126.ok law_A0030270 (some law_D0080018) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0127 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "A0030277",
    srcArt := "23",
    srcLoc := some { artIdx := 22, artNo := "23" },
    targetLaw := some "A0020152",
    targetArt := some "25",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0127_ok :
    fault_RefToRepealed_0_0127.ok law_A0030277 (some law_A0020152) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0128 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "D0000067",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "F0070011",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0128_ok :
    fault_RefToRepealed_0_0128.ok law_D0000067 (some law_F0070011) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0129 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "D0020059",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := some "D0020034",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0129_ok :
    fault_RefToRepealed_0_0129.ok law_D0020059 (some law_D0020034) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0130 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "D0050109",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := some "H0080001",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0130_ok :
    fault_RefToRepealed_0_0130.ok law_D0050109 (some law_H0080001) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0131 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "D0050167",
    srcArt := "43-1",
    srcLoc := some { artIdx := 47, artNo := "43-1" },
    targetLaw := some "F0110004",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0131_ok :
    fault_RefToRepealed_0_0131.ok law_D0050167 (some law_F0110004) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0132 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "D0050211",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0030343",
    targetArt := some "4",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0132_ok :
    fault_RefToRepealed_0_0132.ok law_D0050211 (some law_A0030343) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0133 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "D0050212",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0030343",
    targetArt := some "4",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0133_ok :
    fault_RefToRepealed_0_0133.ok law_D0050212 (some law_A0030343) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0134 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "D0060010",
    srcArt := "33",
    srcLoc := some { artIdx := 32, artNo := "33" },
    targetLaw := some "J0040010",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0134_ok :
    fault_RefToRepealed_0_0134.ok law_D0060010 (some law_J0040010) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0135 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "D0060013",
    srcArt := "31",
    srcLoc := some { artIdx := 50, artNo := "31" },
    targetLaw := some "J0040016",
    targetArt := some "53",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0135_ok :
    fault_RefToRepealed_0_0135.ok law_D0060013 (some law_J0040016) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0136 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "D0060013",
    srcArt := "31",
    srcLoc := some { artIdx := 50, artNo := "31" },
    targetLaw := some "J0040016",
    targetArt := some "70-2",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0136_ok :
    fault_RefToRepealed_0_0136.ok law_D0060013 (some law_J0040016) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0137 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "D0060037",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "F0070011",
    targetArt := some "14-1",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0137_ok :
    fault_RefToRepealed_0_0137.ok law_D0060037 (some law_F0070011) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0138 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "D0060037",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "F0070011",
    targetArt := some "14-1",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0138_ok :
    fault_RefToRepealed_0_0138.ok law_D0060037 (some law_F0070011) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0139 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "D0060037",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := some "F0070011",
    targetArt := some "14-1",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0139_ok :
    fault_RefToRepealed_0_0139.ok law_D0060037 (some law_F0070011) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0140 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "D0060060",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "G0320010",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0140_ok :
    fault_RefToRepealed_0_0140.ok law_D0060060 (some law_G0320010) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0141 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "D0060116",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "F0070011",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0141_ok :
    fault_RefToRepealed_0_0141.ok law_D0060116 (some law_F0070011) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0142 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "D0070012",
    srcArt := "22",
    srcLoc := some { artIdx := 21, artNo := "22" },
    targetLaw := some "J0040016",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0142_ok :
    fault_RefToRepealed_0_0142.ok law_D0070012 (some law_J0040016) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0143 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "D0070022",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "J0040016",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0143_ok :
    fault_RefToRepealed_0_0143.ok law_D0070022 (some law_J0040016) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0144 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "D0070115",
    srcArt := "291",
    srcLoc := some { artIdx := 354, artNo := "291" },
    targetLaw := some "D0070011",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0144_ok :
    fault_RefToRepealed_0_0144.ok law_D0070115 (some law_D0070011) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0145 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "D0070115",
    srcArt := "292",
    srcLoc := some { artIdx := 355, artNo := "292" },
    targetLaw := some "D0070011",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0145_ok :
    fault_RefToRepealed_0_0145.ok law_D0070115 (some law_D0070011) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0146 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "D0070125",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "R0040020",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0146_ok :
    fault_RefToRepealed_0_0146.ok law_D0070125 (some law_R0040020) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0147 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "D0070184",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0030237",
    targetArt := some "20",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0147_ok :
    fault_RefToRepealed_0_0147.ok law_D0070184 (some law_A0030237) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0148 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "D0070184",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "A0030237",
    targetArt := some "20",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0148_ok :
    fault_RefToRepealed_0_0148.ok law_D0070184 (some law_A0030237) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0149 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "D0070184",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "A0030237",
    targetArt := some "20",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0149_ok :
    fault_RefToRepealed_0_0149.ok law_D0070184 (some law_A0030237) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0150 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "D0070301",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0030343",
    targetArt := some "3",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0150_ok :
    fault_RefToRepealed_0_0150.ok law_D0070301 (some law_A0030343) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0151 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "D0070301",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0030343",
    targetArt := some "4",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0151_ok :
    fault_RefToRepealed_0_0151.ok law_D0070301 (some law_A0030343) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0152 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "D0080096",
    srcArt := "34",
    srcLoc := some { artIdx := 33, artNo := "34" },
    targetLaw := some "A0030027",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0152_ok :
    fault_RefToRepealed_0_0152.ok law_D0080096 (some law_A0030027) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0153 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "D0080104",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "S0090001",
    targetArt := some "8",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0153_ok :
    fault_RefToRepealed_0_0153.ok law_D0080104 (some law_S0090001) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0154 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "D0080104",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "H0150006",
    targetArt := some "9",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0154_ok :
    fault_RefToRepealed_0_0154.ok law_D0080104 (some law_H0150006) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0155 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "D0130044",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "L0050039",
    targetArt := some "9",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0155_ok :
    fault_RefToRepealed_0_0155.ok law_D0130044 (some law_L0050039) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0156 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "D0140025",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "L0050039",
    targetArt := some "9",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0156_ok :
    fault_RefToRepealed_0_0156.ok law_D0140025 (some law_L0050039) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0157 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "F0030016",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "F0050009",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0157_ok :
    fault_RefToRepealed_0_0157.ok law_F0030016 (some law_F0050009) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0158 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "F0030034",
    srcArt := "14",
    srcLoc := some { artIdx := 13, artNo := "14" },
    targetLaw := some "H0150004",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0158_ok :
    fault_RefToRepealed_0_0158.ok law_F0030034 (some law_H0150004) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0159 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "F0030034",
    srcArt := "14",
    srcLoc := some { artIdx := 13, artNo := "14" },
    targetLaw := some "H0150006",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0159_ok :
    fault_RefToRepealed_0_0159.ok law_F0030034 (some law_H0150006) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0160 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "F0030034",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "F0040003",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0160_ok :
    fault_RefToRepealed_0_0160.ok law_F0030034 (some law_F0040003) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0161 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "F0030034",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "F0040005",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0161_ok :
    fault_RefToRepealed_0_0161.ok law_F0030034 (some law_F0040005) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0162 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "F0030034",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "F0040005",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0162_ok :
    fault_RefToRepealed_0_0162.ok law_F0030034 (some law_F0040005) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0163 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "F0080018",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "F0040030",
    targetArt := some "7",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0163_ok :
    fault_RefToRepealed_0_0163.ok law_F0080018 (some law_F0040030) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0164 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "G0320004",
    srcArt := "16",
    srcLoc := some { artIdx := 15, artNo := "16" },
    targetLaw := some "G0320010",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0164_ok :
    fault_RefToRepealed_0_0164.ok law_G0320004 (some law_G0320010) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0165 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "G0320035",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "L0050039",
    targetArt := some "9",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0165_ok :
    fault_RefToRepealed_0_0165.ok law_G0320035 (some law_L0050039) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0166 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "G0320037",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0030343",
    targetArt := some "4",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0166_ok :
    fault_RefToRepealed_0_0166.ok law_G0320037 (some law_A0030343) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0167 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "G0330028",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "S0080041",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0167_ok :
    fault_RefToRepealed_0_0167.ok law_G0330028 (some law_S0080041) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0168 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "G0330028",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "S0080001",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0168_ok :
    fault_RefToRepealed_0_0168.ok law_G0330028 (some law_S0080001) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0169 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "G0330028",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "S0080003",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0169_ok :
    fault_RefToRepealed_0_0169.ok law_G0330028 (some law_S0080003) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0170 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "G0340058",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := some "J0040016",
    targetArt := some "37",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0170_ok :
    fault_RefToRepealed_0_0170.ok law_G0340058 (some law_J0040016) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0171 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "G0340097",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := some "D0070081",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0171_ok :
    fault_RefToRepealed_0_0171.ok law_G0340097 (some law_D0070081) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0172 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "G0340120",
    srcArt := "13",
    srcLoc := some { artIdx := 12, artNo := "13" },
    targetLaw := some "J0040016",
    targetArt := some "6",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0172_ok :
    fault_RefToRepealed_0_0172.ok law_G0340120 (some law_J0040016) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0173 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "G0340120",
    srcArt := "13",
    srcLoc := some { artIdx := 12, artNo := "13" },
    targetLaw := some "J0040016",
    targetArt := some "7",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0173_ok :
    fault_RefToRepealed_0_0173.ok law_G0340120 (some law_J0040016) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0174 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "G0370017",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0030110",
    targetArt := some "36",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0174_ok :
    fault_RefToRepealed_0_0174.ok law_G0370017 (some law_A0030110) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0175 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "G0370017",
    srcArt := "13",
    srcLoc := some { artIdx := 12, artNo := "13" },
    targetLaw := some "A0030110",
    targetArt := some "36",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0175_ok :
    fault_RefToRepealed_0_0175.ok law_G0370017 (some law_A0030110) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0176 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "G0370017",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "A0030110",
    targetArt := some "37",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0176_ok :
    fault_RefToRepealed_0_0176.ok law_G0370017 (some law_A0030110) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0177 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "G0370020",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0040012",
    targetArt := some "8",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0177_ok :
    fault_RefToRepealed_0_0177.ok law_G0370020 (some law_A0040012) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0178 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "G0370020",
    srcArt := "18",
    srcLoc := some { artIdx := 17, artNo := "18" },
    targetLaw := some "G0370003",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0178_ok :
    fault_RefToRepealed_0_0178.ok law_G0370020 (some law_G0370003) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0179 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "G0380212",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := some "G0380123",
    targetArt := some "20",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0179_ok :
    fault_RefToRepealed_0_0179.ok law_G0380212 (some law_G0380123) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0180 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "G0400028",
    srcArt := "24",
    srcLoc := some { artIdx := 23, artNo := "24" },
    targetLaw := some "G0390013",
    targetArt := some "11",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0180_ok :
    fault_RefToRepealed_0_0180.ok law_G0400028 (some law_G0390013) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0181 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "G0400028",
    srcArt := "25",
    srcLoc := some { artIdx := 24, artNo := "25" },
    targetLaw := some "G0390004",
    targetArt := some "3",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0181_ok :
    fault_RefToRepealed_0_0181.ok law_G0400028 (some law_G0390004) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0182 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "G0400028",
    srcArt := "25",
    srcLoc := some { artIdx := 24, artNo := "25" },
    targetLaw := some "G0390004",
    targetArt := some "9",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0182_ok :
    fault_RefToRepealed_0_0182.ok law_G0400028 (some law_G0390004) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0183 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "G0400028",
    srcArt := "25",
    srcLoc := some { artIdx := 24, artNo := "25" },
    targetLaw := some "G0390004",
    targetArt := some "10",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0183_ok :
    fault_RefToRepealed_0_0183.ok law_G0400028 (some law_G0390004) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0184 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "G0400028",
    srcArt := "25",
    srcLoc := some { artIdx := 24, artNo := "25" },
    targetLaw := some "G0390004",
    targetArt := some "11",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0184_ok :
    fault_RefToRepealed_0_0184.ok law_G0400028 (some law_G0390004) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0185 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "G0400028",
    srcArt := "25",
    srcLoc := some { artIdx := 24, artNo := "25" },
    targetLaw := some "G0390004",
    targetArt := some "12",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0185_ok :
    fault_RefToRepealed_0_0185.ok law_G0400028 (some law_G0390004) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0186 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "G0400028",
    srcArt := "25",
    srcLoc := some { artIdx := 24, artNo := "25" },
    targetLaw := some "G0390004",
    targetArt := some "14",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0186_ok :
    fault_RefToRepealed_0_0186.ok law_G0400028 (some law_G0390004) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0187 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "G0400028",
    srcArt := "25",
    srcLoc := some { artIdx := 24, artNo := "25" },
    targetLaw := some "G0390004",
    targetArt := some "21",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0187_ok :
    fault_RefToRepealed_0_0187.ok law_G0400028 (some law_G0390004) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0188 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "G0400028",
    srcArt := "25",
    srcLoc := some { artIdx := 24, artNo := "25" },
    targetLaw := some "G0390013",
    targetArt := some "2",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0188_ok :
    fault_RefToRepealed_0_0188.ok law_G0400028 (some law_G0390013) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0189 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "G0400028",
    srcArt := "25",
    srcLoc := some { artIdx := 24, artNo := "25" },
    targetLaw := some "G0390013",
    targetArt := some "3",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0189_ok :
    fault_RefToRepealed_0_0189.ok law_G0400028 (some law_G0390013) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0190 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "G0400099",
    srcArt := "15",
    srcLoc := some { artIdx := 14, artNo := "15" },
    targetLaw := some "J0040010",
    targetArt := some "13",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0190_ok :
    fault_RefToRepealed_0_0190.ok law_G0400099 (some law_J0040010) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0191 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "G0400107",
    srcArt := "20",
    srcLoc := some { artIdx := 26, artNo := "20" },
    targetLaw := some "G0400102",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0191_ok :
    fault_RefToRepealed_0_0191.ok law_G0400107 (some law_G0400102) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0192 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "H0010068",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "L0050039",
    targetArt := some "9",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0192_ok :
    fault_RefToRepealed_0_0192.ok law_H0010068 (some law_L0050039) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0193 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "H0010069",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0030343",
    targetArt := some "4",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0193_ok :
    fault_RefToRepealed_0_0193.ok law_H0010069 (some law_A0030343) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0194 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "H0020043",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "H0040012",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0194_ok :
    fault_RefToRepealed_0_0194.ok law_H0020043 (some law_H0040012) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0195 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "H0060084",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "H0060008",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0195_ok :
    fault_RefToRepealed_0_0195.ok law_H0060084 (some law_H0060008) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0196 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "H0070037",
    srcArt := "29",
    srcLoc := some { artIdx := 28, artNo := "29" },
    targetLaw := some "H0070007",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0196_ok :
    fault_RefToRepealed_0_0196.ok law_H0070037 (some law_H0070007) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0197 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "H0070051",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "H0040006",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0197_ok :
    fault_RefToRepealed_0_0197.ok law_H0070051 (some law_H0040006) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0198 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "H0150027",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "H0150004",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0198_ok :
    fault_RefToRepealed_0_0198.ok law_H0150027 (some law_H0150004) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0199 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "H0150045",
    srcArt := "19",
    srcLoc := some { artIdx := 18, artNo := "19" },
    targetLaw := some "S0020003",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0199_ok :
    fault_RefToRepealed_0_0199.ok law_H0150045 (some law_S0020003) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0200 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "H0150051",
    srcArt := "29",
    srcLoc := some { artIdx := 29, artNo := "29" },
    targetLaw := some "H0150004",
    targetArt := some "3",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0200_ok :
    fault_RefToRepealed_0_0200.ok law_H0150051 (some law_H0150004) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0201 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "H0150051",
    srcArt := "34",
    srcLoc := some { artIdx := 34, artNo := "34" },
    targetLaw := some "H0150004",
    targetArt := some "21-1",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0201_ok :
    fault_RefToRepealed_0_0201.ok law_H0150051 (some law_H0150004) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0202 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "H0150051",
    srcArt := "9",
    srcLoc := some { artIdx := 9, artNo := "9" },
    targetLaw := some "H0150004",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0202_ok :
    fault_RefToRepealed_0_0202.ok law_H0150051 (some law_H0150004) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0203 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "H0170025",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0030110",
    targetArt := some "29-1",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0203_ok :
    fault_RefToRepealed_0_0203.ok law_H0170025 (some law_A0030110) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0204 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "H0170027",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0030110",
    targetArt := some "29-1",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0204_ok :
    fault_RefToRepealed_0_0204.ok law_H0170027 (some law_A0030110) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0205 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "H0170027",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := some "D0070120",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0205_ok :
    fault_RefToRepealed_0_0205.ok law_H0170027 (some law_D0070120) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0206 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "H0170028",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0030110",
    targetArt := some "29-1",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0206_ok :
    fault_RefToRepealed_0_0206.ok law_H0170028 (some law_A0030110) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0207 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "H0170156",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "L0050039",
    targetArt := some "9",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0207_ok :
    fault_RefToRepealed_0_0207.ok law_H0170156 (some law_L0050039) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0208 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "H0170541",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0030343",
    targetArt := some "4",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0208_ok :
    fault_RefToRepealed_0_0208.ok law_H0170541 (some law_A0030343) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0209 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "I0010022",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "I0000016",
    targetArt := some "14",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0209_ok :
    fault_RefToRepealed_0_0209.ok law_I0010022 (some law_I0000016) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0210 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "I0010022",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "I0000016",
    targetArt := some "14",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0210_ok :
    fault_RefToRepealed_0_0210.ok law_I0010022 (some law_I0000016) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0211 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "I0020016",
    srcArt := "27",
    srcLoc := some { artIdx := 26, artNo := "27" },
    targetLaw := some "B0010003",
    targetArt := some "4",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0211_ok :
    fault_RefToRepealed_0_0211.ok law_I0020016 (some law_B0010003) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0212 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "I0020016",
    srcArt := "27",
    srcLoc := some { artIdx := 26, artNo := "27" },
    targetLaw := some "B0010003",
    targetArt := some "5",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0212_ok :
    fault_RefToRepealed_0_0212.ok law_I0020016 (some law_B0010003) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0213 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "I0020016",
    srcArt := "27",
    srcLoc := some { artIdx := 26, artNo := "27" },
    targetLaw := some "B0010003",
    targetArt := some "6",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0213_ok :
    fault_RefToRepealed_0_0213.ok law_I0020016 (some law_B0010003) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0214 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "I0020016",
    srcArt := "27",
    srcLoc := some { artIdx := 26, artNo := "27" },
    targetLaw := some "B0010003",
    targetArt := some "7",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0214_ok :
    fault_RefToRepealed_0_0214.ok law_I0020016 (some law_B0010003) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0215 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "I0020016",
    srcArt := "52",
    srcLoc := some { artIdx := 51, artNo := "52" },
    targetLaw := some "B0010003",
    targetArt := some "4",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0215_ok :
    fault_RefToRepealed_0_0215.ok law_I0020016 (some law_B0010003) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0216 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "I0020016",
    srcArt := "52",
    srcLoc := some { artIdx := 51, artNo := "52" },
    targetLaw := some "B0010003",
    targetArt := some "5",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0216_ok :
    fault_RefToRepealed_0_0216.ok law_I0020016 (some law_B0010003) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0217 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "I0020016",
    srcArt := "52",
    srcLoc := some { artIdx := 51, artNo := "52" },
    targetLaw := some "B0010003",
    targetArt := some "6",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0217_ok :
    fault_RefToRepealed_0_0217.ok law_I0020016 (some law_B0010003) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0218 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "I0020016",
    srcArt := "52",
    srcLoc := some { artIdx := 51, artNo := "52" },
    targetLaw := some "B0010003",
    targetArt := some "7",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0218_ok :
    fault_RefToRepealed_0_0218.ok law_I0020016 (some law_B0010003) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0219 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "I0040004",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "I0040010",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0219_ok :
    fault_RefToRepealed_0_0219.ok law_I0040004 (some law_I0040010) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0220 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "I0040022",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "I0040019",
    targetArt := some "44",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0220_ok :
    fault_RefToRepealed_0_0220.ok law_I0040022 (some law_I0040019) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0221 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "I0040026",
    srcArt := "14",
    srcLoc := some { artIdx := 14, artNo := "14" },
    targetLaw := some "I0030004",
    targetArt := some "5",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0221_ok :
    fault_RefToRepealed_0_0221.ok law_I0040026 (some law_I0030004) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0222 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "I0040026",
    srcArt := "17",
    srcLoc := some { artIdx := 17, artNo := "17" },
    targetLaw := some "I0030004",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0222_ok :
    fault_RefToRepealed_0_0222.ok law_I0040026 (some law_I0030004) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0223 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "I0040026",
    srcArt := "18",
    srcLoc := some { artIdx := 20, artNo := "18" },
    targetLaw := some "I0030004",
    targetArt := some "5",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0223_ok :
    fault_RefToRepealed_0_0223.ok law_I0040026 (some law_I0030004) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0224 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "I0040026",
    srcArt := "18",
    srcLoc := some { artIdx := 20, artNo := "18" },
    targetLaw := some "I0030004",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0224_ok :
    fault_RefToRepealed_0_0224.ok law_I0040026 (some law_I0030004) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0225 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "I0040045",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "H0050010",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0225_ok :
    fault_RefToRepealed_0_0225.ok law_I0040045 (some law_H0050010) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0226 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "I0040046",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "H0040013",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0226_ok :
    fault_RefToRepealed_0_0226.ok law_I0040046 (some law_H0040013) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0227 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "I0050018",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "U0010011",
    targetArt := some "5",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0227_ok :
    fault_RefToRepealed_0_0227.ok law_I0050018 (some law_U0010011) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0228 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "J0000073",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0040012",
    targetArt := some "5",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0228_ok :
    fault_RefToRepealed_0_0228.ok law_J0000073 (some law_A0040012) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0229 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "J0030156",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0030343",
    targetArt := some "4",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0229_ok :
    fault_RefToRepealed_0_0229.ok law_J0030156 (some law_A0030343) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0230 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "J0030156",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "A0030343",
    targetArt := some "3",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0230_ok :
    fault_RefToRepealed_0_0230.ok law_J0030156 (some law_A0030343) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0231 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "J0040034",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "J0040016",
    targetArt := some "6",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0231_ok :
    fault_RefToRepealed_0_0231.ok law_J0040034 (some law_J0040016) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0232 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "J0040034",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := some "J0040016",
    targetArt := some "10",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0232_ok :
    fault_RefToRepealed_0_0232.ok law_J0040034 (some law_J0040016) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0233 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "J0040034",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := some "J0040016",
    targetArt := some "15",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0233_ok :
    fault_RefToRepealed_0_0233.ok law_J0040034 (some law_J0040016) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0234 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "J0040034",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := some "J0040016",
    targetArt := some "37",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0234_ok :
    fault_RefToRepealed_0_0234.ok law_J0040034 (some law_J0040016) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0235 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "J0120032",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := some "J0040010",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0235_ok :
    fault_RefToRepealed_0_0235.ok law_J0120032 (some law_J0040010) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0236 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "J0120045",
    srcArt := "19",
    srcLoc := some { artIdx := 19, artNo := "19" },
    targetLaw := some "S0090001",
    targetArt := some "9",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0236_ok :
    fault_RefToRepealed_0_0236.ok law_J0120045 (some law_S0090001) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0237 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "J0120045",
    srcArt := "19",
    srcLoc := some { artIdx := 19, artNo := "19" },
    targetLaw := some "S0080001",
    targetArt := some "6",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0237_ok :
    fault_RefToRepealed_0_0237.ok law_J0120045 (some law_S0080001) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0238 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "J0120045",
    srcArt := "19",
    srcLoc := some { artIdx := 19, artNo := "19" },
    targetLaw := some "S0080001",
    targetArt := some "13-1",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0238_ok :
    fault_RefToRepealed_0_0238.ok law_J0120045 (some law_S0080001) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0239 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "J0120052",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "J0040010",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0239_ok :
    fault_RefToRepealed_0_0239.ok law_J0120052 (some law_J0040010) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0240 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "J0130058",
    srcArt := "20",
    srcLoc := some { artIdx := 20, artNo := "20" },
    targetLaw := some "J0130025",
    targetArt := some "6",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0240_ok :
    fault_RefToRepealed_0_0240.ok law_J0130058 (some law_J0130025) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0241 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "J0140018",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "L0050039",
    targetArt := some "9",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0241_ok :
    fault_RefToRepealed_0_0241.ok law_J0140018 (some law_L0050039) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0242 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "J0140019",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "L0050039",
    targetArt := some "9",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0242_ok :
    fault_RefToRepealed_0_0242.ok law_J0140019 (some law_L0050039) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0243 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "J0140020",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "L0050039",
    targetArt := some "9",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0243_ok :
    fault_RefToRepealed_0_0243.ok law_J0140020 (some law_L0050039) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0244 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0000008",
    srcArt := "15",
    srcLoc := some { artIdx := 14, artNo := "15" },
    targetLaw := some "F0070004",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0244_ok :
    fault_RefToRepealed_0_0244.ok law_K0000008 (some law_F0070004) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0245 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0000029",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "K0000006",
    targetArt := some "16",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0245_ok :
    fault_RefToRepealed_0_0245.ok law_K0000029 (some law_K0000006) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0246 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0010091",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := some "A0030027",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0246_ok :
    fault_RefToRepealed_0_0246.ok law_K0010091 (some law_A0030027) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0247 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0010092",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := some "A0030027",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0247_ok :
    fault_RefToRepealed_0_0247.ok law_K0010092 (some law_A0030027) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0248 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0010093",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := some "A0030027",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0248_ok :
    fault_RefToRepealed_0_0248.ok law_K0010093 (some law_A0030027) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0249 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0010094",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := some "A0030027",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0249_ok :
    fault_RefToRepealed_0_0249.ok law_K0010094 (some law_A0030027) none = true := by
  decide +kernel

def fault_RefToRepealed_0_0250 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0010095",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := some "A0030027",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_0_0250_ok :
    fault_RefToRepealed_0_0250.ok law_K0010095 (some law_A0030027) none = true := by
  decide +kernel

end TwLaw.Generated.Faults
