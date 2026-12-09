import TwLaw.Kernel.Basic
import TwLaw.Kernel.Index
import TwLaw.Kernel.Fault
import TwLaw.Generated.Laws.PrefixA_3
import TwLaw.Generated.Laws.PrefixG_2
import TwLaw.Generated.Laws.PrefixJ_1
import TwLaw.Generated.Laws.PrefixJ_3
import TwLaw.Generated.Laws.PrefixJ_4
import TwLaw.Generated.Laws.PrefixK_0
import TwLaw.Generated.Laws.PrefixK_1
import TwLaw.Generated.Laws.PrefixK_2
import TwLaw.Generated.Laws.PrefixK_3
import TwLaw.Generated.Laws.PrefixK_4
import TwLaw.Generated.Laws.PrefixL_0
import TwLaw.Generated.Laws.PrefixL_1
import TwLaw.Generated.Laws.PrefixL_2
import TwLaw.Generated.Laws.PrefixM_0
import TwLaw.Generated.Laws.PrefixM_1
import TwLaw.Generated.Laws.PrefixN_0
import TwLaw.Generated.Laws.PrefixO_0
import TwLaw.Generated.Laws.PrefixP
import TwLaw.Generated.Laws.PrefixS_1

/-! Kernel-proved fault certificates: DanglingSub_3 (100 faults). -/

namespace TwLaw.Generated.Faults
open TwLaw.Generated.Laws

def fault_DanglingSub_3_0001 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "18",
    srcLoc := some { artIdx := 17, artNo := "18" },
    targetLaw := some "J0030152",
    targetArt := some "18",
    evidence := .outOfRangeSub { artIdx := 17, artNo := "18" } "21" }
theorem fault_DanglingSub_3_0001_ok :
    fault_DanglingSub_3_0001.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_3_0002 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "18",
    srcLoc := some { artIdx := 17, artNo := "18" },
    targetLaw := some "J0030152",
    targetArt := some "18",
    evidence := .outOfRangeSub { artIdx := 17, artNo := "18" } "22" }
theorem fault_DanglingSub_3_0002_ok :
    fault_DanglingSub_3_0002.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_3_0003 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "18",
    srcLoc := some { artIdx := 17, artNo := "18" },
    targetLaw := some "J0030152",
    targetArt := some "18",
    evidence := .outOfRangeSub { artIdx := 17, artNo := "18" } "23" }
theorem fault_DanglingSub_3_0003_ok :
    fault_DanglingSub_3_0003.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_3_0004 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "18",
    srcLoc := some { artIdx := 17, artNo := "18" },
    targetLaw := some "J0030152",
    targetArt := some "18",
    evidence := .outOfRangeSub { artIdx := 17, artNo := "18" } "24" }
theorem fault_DanglingSub_3_0004_ok :
    fault_DanglingSub_3_0004.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_3_0005 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "18",
    srcLoc := some { artIdx := 17, artNo := "18" },
    targetLaw := some "J0030152",
    targetArt := some "18",
    evidence := .outOfRangeSub { artIdx := 17, artNo := "18" } "25" }
theorem fault_DanglingSub_3_0005_ok :
    fault_DanglingSub_3_0005.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_3_0006 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "18",
    srcLoc := some { artIdx := 17, artNo := "18" },
    targetLaw := some "J0030152",
    targetArt := some "18",
    evidence := .outOfRangeSub { artIdx := 17, artNo := "18" } "26" }
theorem fault_DanglingSub_3_0006_ok :
    fault_DanglingSub_3_0006.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_3_0007 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "18",
    srcLoc := some { artIdx := 17, artNo := "18" },
    targetLaw := some "J0030152",
    targetArt := some "18",
    evidence := .outOfRangeSub { artIdx := 17, artNo := "18" } "27" }
theorem fault_DanglingSub_3_0007_ok :
    fault_DanglingSub_3_0007.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_3_0008 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "20",
    srcLoc := some { artIdx := 19, artNo := "20" },
    targetLaw := some "J0030152",
    targetArt := some "20",
    evidence := .outOfRangeSub { artIdx := 19, artNo := "20" } "2" }
theorem fault_DanglingSub_3_0008_ok :
    fault_DanglingSub_3_0008.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_3_0009 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "20",
    srcLoc := some { artIdx := 19, artNo := "20" },
    targetLaw := some "J0030152",
    targetArt := some "20",
    evidence := .outOfRangeSub { artIdx := 19, artNo := "20" } "3" }
theorem fault_DanglingSub_3_0009_ok :
    fault_DanglingSub_3_0009.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_3_0010 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "20",
    srcLoc := some { artIdx := 19, artNo := "20" },
    targetLaw := some "J0030152",
    targetArt := some "20",
    evidence := .outOfRangeSub { artIdx := 19, artNo := "20" } "4" }
theorem fault_DanglingSub_3_0010_ok :
    fault_DanglingSub_3_0010.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_3_0011 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "20",
    srcLoc := some { artIdx := 19, artNo := "20" },
    targetLaw := some "J0030152",
    targetArt := some "20",
    evidence := .outOfRangeSub { artIdx := 19, artNo := "20" } "5" }
theorem fault_DanglingSub_3_0011_ok :
    fault_DanglingSub_3_0011.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_3_0012 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "20",
    srcLoc := some { artIdx := 19, artNo := "20" },
    targetLaw := some "J0030152",
    targetArt := some "20",
    evidence := .outOfRangeSub { artIdx := 19, artNo := "20" } "6" }
theorem fault_DanglingSub_3_0012_ok :
    fault_DanglingSub_3_0012.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_3_0013 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "20",
    srcLoc := some { artIdx := 19, artNo := "20" },
    targetLaw := some "J0030152",
    targetArt := some "20",
    evidence := .outOfRangeSub { artIdx := 19, artNo := "20" } "7" }
theorem fault_DanglingSub_3_0013_ok :
    fault_DanglingSub_3_0013.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_3_0014 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "20",
    srcLoc := some { artIdx := 19, artNo := "20" },
    targetLaw := some "J0030152",
    targetArt := some "20",
    evidence := .outOfRangeSub { artIdx := 19, artNo := "20" } "8" }
theorem fault_DanglingSub_3_0014_ok :
    fault_DanglingSub_3_0014.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_3_0015 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "20",
    srcLoc := some { artIdx := 19, artNo := "20" },
    targetLaw := some "J0030152",
    targetArt := some "20",
    evidence := .outOfRangeSub { artIdx := 19, artNo := "20" } "9" }
theorem fault_DanglingSub_3_0015_ok :
    fault_DanglingSub_3_0015.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_3_0016 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "20",
    srcLoc := some { artIdx := 19, artNo := "20" },
    targetLaw := some "J0030152",
    targetArt := some "20",
    evidence := .outOfRangeSub { artIdx := 19, artNo := "20" } "10" }
theorem fault_DanglingSub_3_0016_ok :
    fault_DanglingSub_3_0016.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_3_0017 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "20",
    srcLoc := some { artIdx := 19, artNo := "20" },
    targetLaw := some "J0030152",
    targetArt := some "20",
    evidence := .outOfRangeSub { artIdx := 19, artNo := "20" } "11" }
theorem fault_DanglingSub_3_0017_ok :
    fault_DanglingSub_3_0017.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_3_0018 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "20",
    srcLoc := some { artIdx := 19, artNo := "20" },
    targetLaw := some "J0030152",
    targetArt := some "20",
    evidence := .outOfRangeSub { artIdx := 19, artNo := "20" } "12" }
theorem fault_DanglingSub_3_0018_ok :
    fault_DanglingSub_3_0018.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_3_0019 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "20",
    srcLoc := some { artIdx := 19, artNo := "20" },
    targetLaw := some "J0030152",
    targetArt := some "20",
    evidence := .outOfRangeSub { artIdx := 19, artNo := "20" } "13" }
theorem fault_DanglingSub_3_0019_ok :
    fault_DanglingSub_3_0019.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_3_0020 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "20",
    srcLoc := some { artIdx := 19, artNo := "20" },
    targetLaw := some "J0030152",
    targetArt := some "20",
    evidence := .outOfRangeSub { artIdx := 19, artNo := "20" } "14" }
theorem fault_DanglingSub_3_0020_ok :
    fault_DanglingSub_3_0020.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_3_0021 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "20",
    srcLoc := some { artIdx := 19, artNo := "20" },
    targetLaw := some "J0030152",
    targetArt := some "20",
    evidence := .outOfRangeSub { artIdx := 19, artNo := "20" } "15" }
theorem fault_DanglingSub_3_0021_ok :
    fault_DanglingSub_3_0021.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_3_0022 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "20",
    srcLoc := some { artIdx := 19, artNo := "20" },
    targetLaw := some "J0030152",
    targetArt := some "20",
    evidence := .outOfRangeSub { artIdx := 19, artNo := "20" } "16" }
theorem fault_DanglingSub_3_0022_ok :
    fault_DanglingSub_3_0022.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_3_0023 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "20",
    srcLoc := some { artIdx := 19, artNo := "20" },
    targetLaw := some "J0030152",
    targetArt := some "20",
    evidence := .outOfRangeSub { artIdx := 19, artNo := "20" } "17" }
theorem fault_DanglingSub_3_0023_ok :
    fault_DanglingSub_3_0023.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_3_0024 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "20",
    srcLoc := some { artIdx := 19, artNo := "20" },
    targetLaw := some "J0030152",
    targetArt := some "20",
    evidence := .outOfRangeSub { artIdx := 19, artNo := "20" } "18" }
theorem fault_DanglingSub_3_0024_ok :
    fault_DanglingSub_3_0024.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_3_0025 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "20",
    srcLoc := some { artIdx := 19, artNo := "20" },
    targetLaw := some "J0030152",
    targetArt := some "20",
    evidence := .outOfRangeSub { artIdx := 19, artNo := "20" } "19" }
theorem fault_DanglingSub_3_0025_ok :
    fault_DanglingSub_3_0025.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_3_0026 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "20",
    srcLoc := some { artIdx := 19, artNo := "20" },
    targetLaw := some "J0030152",
    targetArt := some "20",
    evidence := .outOfRangeSub { artIdx := 19, artNo := "20" } "20" }
theorem fault_DanglingSub_3_0026_ok :
    fault_DanglingSub_3_0026.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_3_0027 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "20",
    srcLoc := some { artIdx := 19, artNo := "20" },
    targetLaw := some "J0030152",
    targetArt := some "20",
    evidence := .outOfRangeSub { artIdx := 19, artNo := "20" } "21" }
theorem fault_DanglingSub_3_0027_ok :
    fault_DanglingSub_3_0027.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_3_0028 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "20",
    srcLoc := some { artIdx := 19, artNo := "20" },
    targetLaw := some "J0030152",
    targetArt := some "20",
    evidence := .outOfRangeSub { artIdx := 19, artNo := "20" } "22" }
theorem fault_DanglingSub_3_0028_ok :
    fault_DanglingSub_3_0028.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_3_0029 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "20",
    srcLoc := some { artIdx := 19, artNo := "20" },
    targetLaw := some "J0030152",
    targetArt := some "20",
    evidence := .outOfRangeSub { artIdx := 19, artNo := "20" } "23" }
theorem fault_DanglingSub_3_0029_ok :
    fault_DanglingSub_3_0029.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_3_0030 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "20",
    srcLoc := some { artIdx := 19, artNo := "20" },
    targetLaw := some "J0030152",
    targetArt := some "20",
    evidence := .outOfRangeSub { artIdx := 19, artNo := "20" } "24" }
theorem fault_DanglingSub_3_0030_ok :
    fault_DanglingSub_3_0030.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_3_0031 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "20",
    srcLoc := some { artIdx := 19, artNo := "20" },
    targetLaw := some "J0030152",
    targetArt := some "20",
    evidence := .outOfRangeSub { artIdx := 19, artNo := "20" } "25" }
theorem fault_DanglingSub_3_0031_ok :
    fault_DanglingSub_3_0031.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_3_0032 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "20",
    srcLoc := some { artIdx := 19, artNo := "20" },
    targetLaw := some "J0030152",
    targetArt := some "20",
    evidence := .outOfRangeSub { artIdx := 19, artNo := "20" } "26" }
theorem fault_DanglingSub_3_0032_ok :
    fault_DanglingSub_3_0032.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_3_0033 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "20",
    srcLoc := some { artIdx := 19, artNo := "20" },
    targetLaw := some "J0030152",
    targetArt := some "20",
    evidence := .outOfRangeSub { artIdx := 19, artNo := "20" } "27" }
theorem fault_DanglingSub_3_0033_ok :
    fault_DanglingSub_3_0033.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_3_0034 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0110002",
    srcArt := "55-2",
    srcLoc := some { artIdx := 59, artNo := "55-2" },
    targetLaw := some "J0110002",
    targetArt := some "55-2",
    evidence := .outOfRangeSub { artIdx := 59, artNo := "55-2" } "2" }
theorem fault_DanglingSub_3_0034_ok :
    fault_DanglingSub_3_0034.ok law_J0110002 (some law_J0110002) none = true := by
  decide +kernel

def fault_DanglingSub_3_0035 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0120023",
    srcArt := "30",
    srcLoc := some { artIdx := 29, artNo := "30" },
    targetLaw := some "J0120023",
    targetArt := some "30",
    evidence := .outOfRangeSub { artIdx := 29, artNo := "30" } "4" }
theorem fault_DanglingSub_3_0035_ok :
    fault_DanglingSub_3_0035.ok law_J0120023 (some law_J0120023) none = true := by
  decide +kernel

def fault_DanglingSub_3_0036 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0120023",
    srcArt := "68",
    srcLoc := some { artIdx := 67, artNo := "68" },
    targetLaw := some "J0120023",
    targetArt := some "66",
    evidence := .outOfRangeSub { artIdx := 65, artNo := "66" } "3" }
theorem fault_DanglingSub_3_0036_ok :
    fault_DanglingSub_3_0036.ok law_J0120023 (some law_J0120023) none = true := by
  decide +kernel

def fault_DanglingSub_3_0037 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0160022",
    srcArt := "16",
    srcLoc := some { artIdx := 15, artNo := "16" },
    targetLaw := some "J0160022",
    targetArt := some "16",
    evidence := .outOfRangeSub { artIdx := 15, artNo := "16" } "2" }
theorem fault_DanglingSub_3_0037_ok :
    fault_DanglingSub_3_0037.ok law_J0160022 (some law_J0160022) none = true := by
  decide +kernel

def fault_DanglingSub_3_0038 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "K0010150",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0030297",
    targetArt := some "16",
    evidence := .outOfRangeSub { artIdx := 15, artNo := "16" } "6" }
theorem fault_DanglingSub_3_0038_ok :
    fault_DanglingSub_3_0038.ok law_K0010150 (some law_A0030297) none = true := by
  decide +kernel

def fault_DanglingSub_3_0039 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "K0010151",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0030297",
    targetArt := some "16",
    evidence := .outOfRangeSub { artIdx := 15, artNo := "16" } "6" }
theorem fault_DanglingSub_3_0039_ok :
    fault_DanglingSub_3_0039.ok law_K0010151 (some law_A0030297) none = true := by
  decide +kernel

def fault_DanglingSub_3_0040 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "K0010161",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0030297",
    targetArt := some "16",
    evidence := .outOfRangeSub { artIdx := 15, artNo := "16" } "6" }
theorem fault_DanglingSub_3_0040_ok :
    fault_DanglingSub_3_0040.ok law_K0010161 (some law_A0030297) none = true := by
  decide +kernel

def fault_DanglingSub_3_0041 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "K0030020",
    srcArt := "16",
    srcLoc := some { artIdx := 15, artNo := "16" },
    targetLaw := some "K0030020",
    targetArt := some "6",
    evidence := .outOfRangeSub { artIdx := 5, artNo := "6" } "3" }
theorem fault_DanglingSub_3_0041_ok :
    fault_DanglingSub_3_0041.ok law_K0030020 (some law_K0030020) none = true := by
  decide +kernel

def fault_DanglingSub_3_0042 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "K0060016",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "K0060016",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "6" }
theorem fault_DanglingSub_3_0042_ok :
    fault_DanglingSub_3_0042.ok law_K0060016 (some law_K0060016) none = true := by
  decide +kernel

def fault_DanglingSub_3_0043 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "K0060016",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "K0060016",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "7" }
theorem fault_DanglingSub_3_0043_ok :
    fault_DanglingSub_3_0043.ok law_K0060016 (some law_K0060016) none = true := by
  decide +kernel

def fault_DanglingSub_3_0044 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "K0060016",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "K0060016",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "8" }
theorem fault_DanglingSub_3_0044_ok :
    fault_DanglingSub_3_0044.ok law_K0060016 (some law_K0060016) none = true := by
  decide +kernel

def fault_DanglingSub_3_0045 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "K0060016",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "K0060016",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "9" }
theorem fault_DanglingSub_3_0045_ok :
    fault_DanglingSub_3_0045.ok law_K0060016 (some law_K0060016) none = true := by
  decide +kernel

def fault_DanglingSub_3_0046 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "K0060016",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "K0060016",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "10" }
theorem fault_DanglingSub_3_0046_ok :
    fault_DanglingSub_3_0046.ok law_K0060016 (some law_K0060016) none = true := by
  decide +kernel

def fault_DanglingSub_3_0047 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "K0060067",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := some "K0060159",
    targetArt := some "12",
    evidence := .outOfRangeSub { artIdx := 11, artNo := "12" } "6" }
theorem fault_DanglingSub_3_0047_ok :
    fault_DanglingSub_3_0047.ok law_K0060067 (some law_K0060159) none = true := by
  decide +kernel

def fault_DanglingSub_3_0048 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "K0060140",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "A0030297",
    targetArt := some "18",
    evidence := .outOfRangeSub { artIdx := 17, artNo := "18" } "4" }
theorem fault_DanglingSub_3_0048_ok :
    fault_DanglingSub_3_0048.ok law_K0060140 (some law_A0030297) none = true := by
  decide +kernel

def fault_DanglingSub_3_0049 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "K0070035",
    srcArt := "29",
    srcLoc := some { artIdx := 30, artNo := "29" },
    targetLaw := some "K0070035",
    targetArt := some "29",
    evidence := .outOfRangeSub { artIdx := 30, artNo := "29" } "2" }
theorem fault_DanglingSub_3_0049_ok :
    fault_DanglingSub_3_0049.ok law_K0070035 (some law_K0070035) none = true := by
  decide +kernel

def fault_DanglingSub_3_0050 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "K0070038",
    srcArt := "16",
    srcLoc := some { artIdx := 16, artNo := "16" },
    targetLaw := some "K0070038",
    targetArt := some "18",
    evidence := .outOfRangeSub { artIdx := 18, artNo := "18" } "2" }
theorem fault_DanglingSub_3_0050_ok :
    fault_DanglingSub_3_0050.ok law_K0070038 (some law_K0070038) none = true := by
  decide +kernel

def fault_DanglingSub_3_0051 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "K0080041",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "K0080041",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "2" }
theorem fault_DanglingSub_3_0051_ok :
    fault_DanglingSub_3_0051.ok law_K0080041 (some law_K0080041) none = true := by
  decide +kernel

def fault_DanglingSub_3_0052 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "K0110026",
    srcArt := "15",
    srcLoc := some { artIdx := 14, artNo := "15" },
    targetLaw := some "K0110026",
    targetArt := some "8",
    evidence := .outOfRangeSub { artIdx := 7, artNo := "8" } "5" }
theorem fault_DanglingSub_3_0052_ok :
    fault_DanglingSub_3_0052.ok law_K0110026 (some law_K0110026) none = true := by
  decide +kernel

def fault_DanglingSub_3_0053 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "K0120007",
    srcArt := "20",
    srcLoc := some { artIdx := 20, artNo := "20" },
    targetLaw := some "K0120007",
    targetArt := some "20",
    evidence := .outOfRangeSub { artIdx := 20, artNo := "20" } "5" }
theorem fault_DanglingSub_3_0053_ok :
    fault_DanglingSub_3_0053.ok law_K0120007 (some law_K0120007) none = true := by
  decide +kernel

def fault_DanglingSub_3_0054 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "K0120007",
    srcArt := "20",
    srcLoc := some { artIdx := 20, artNo := "20" },
    targetLaw := some "K0120007",
    targetArt := some "20",
    evidence := .outOfRangeSub { artIdx := 20, artNo := "20" } "6" }
theorem fault_DanglingSub_3_0054_ok :
    fault_DanglingSub_3_0054.ok law_K0120007 (some law_K0120007) none = true := by
  decide +kernel

def fault_DanglingSub_3_0055 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "K0120007",
    srcArt := "20",
    srcLoc := some { artIdx := 20, artNo := "20" },
    targetLaw := some "K0120007",
    targetArt := some "20",
    evidence := .outOfRangeSub { artIdx := 20, artNo := "20" } "7" }
theorem fault_DanglingSub_3_0055_ok :
    fault_DanglingSub_3_0055.ok law_K0120007 (some law_K0120007) none = true := by
  decide +kernel

def fault_DanglingSub_3_0056 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "K0120007",
    srcArt := "20",
    srcLoc := some { artIdx := 20, artNo := "20" },
    targetLaw := some "K0120007",
    targetArt := some "20",
    evidence := .outOfRangeSub { artIdx := 20, artNo := "20" } "8" }
theorem fault_DanglingSub_3_0056_ok :
    fault_DanglingSub_3_0056.ok law_K0120007 (some law_K0120007) none = true := by
  decide +kernel

def fault_DanglingSub_3_0057 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "K0120007",
    srcArt := "20",
    srcLoc := some { artIdx := 20, artNo := "20" },
    targetLaw := some "K0120007",
    targetArt := some "20",
    evidence := .outOfRangeSub { artIdx := 20, artNo := "20" } "9" }
theorem fault_DanglingSub_3_0057_ok :
    fault_DanglingSub_3_0057.ok law_K0120007 (some law_K0120007) none = true := by
  decide +kernel

def fault_DanglingSub_3_0058 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "L0000032",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "L0020045",
    targetArt := some "7",
    evidence := .outOfRangeSub { artIdx := 6, artNo := "7" } "2" }
theorem fault_DanglingSub_3_0058_ok :
    fault_DanglingSub_3_0058.ok law_L0000032 (some law_L0020045) none = true := by
  decide +kernel

def fault_DanglingSub_3_0059 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "L0010063",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0030297",
    targetArt := some "16",
    evidence := .outOfRangeSub { artIdx := 15, artNo := "16" } "6" }
theorem fault_DanglingSub_3_0059_ok :
    fault_DanglingSub_3_0059.ok law_L0010063 (some law_A0030297) none = true := by
  decide +kernel

def fault_DanglingSub_3_0060 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "L0020250",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "L0020250",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "3" }
theorem fault_DanglingSub_3_0060_ok :
    fault_DanglingSub_3_0060.ok law_L0020250 (some law_L0020250) none = true := by
  decide +kernel

def fault_DanglingSub_3_0061 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "L0020250",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "L0020250",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "4" }
theorem fault_DanglingSub_3_0061_ok :
    fault_DanglingSub_3_0061.ok law_L0020250 (some law_L0020250) none = true := by
  decide +kernel

def fault_DanglingSub_3_0062 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "L0020250",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "L0020250",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "5" }
theorem fault_DanglingSub_3_0062_ok :
    fault_DanglingSub_3_0062.ok law_L0020250 (some law_L0020250) none = true := by
  decide +kernel

def fault_DanglingSub_3_0063 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "L0020250",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "L0020250",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "6" }
theorem fault_DanglingSub_3_0063_ok :
    fault_DanglingSub_3_0063.ok law_L0020250 (some law_L0020250) none = true := by
  decide +kernel

def fault_DanglingSub_3_0064 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "L0030031",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "L0030031",
    targetArt := some "6",
    evidence := .outOfRangeSub { artIdx := 5, artNo := "6" } "2" }
theorem fault_DanglingSub_3_0064_ok :
    fault_DanglingSub_3_0064.ok law_L0030031 (some law_L0030031) none = true := by
  decide +kernel

def fault_DanglingSub_3_0065 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "L0030147",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "L0030147",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 1, artNo := "2" } "3" }
theorem fault_DanglingSub_3_0065_ok :
    fault_DanglingSub_3_0065.ok law_L0030147 (some law_L0030147) none = true := by
  decide +kernel

def fault_DanglingSub_3_0066 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "L0030147",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "L0030147",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "6" }
theorem fault_DanglingSub_3_0066_ok :
    fault_DanglingSub_3_0066.ok law_L0030147 (some law_L0030147) none = true := by
  decide +kernel

def fault_DanglingSub_3_0067 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "L0040061",
    srcArt := "20",
    srcLoc := some { artIdx := 19, artNo := "20" },
    targetLaw := some "L0040061",
    targetArt := some "11",
    evidence := .outOfRangeSub { artIdx := 10, artNo := "11" } "3" }
theorem fault_DanglingSub_3_0067_ok :
    fault_DanglingSub_3_0067.ok law_L0040061 (some law_L0040061) none = true := by
  decide +kernel

def fault_DanglingSub_3_0068 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "L0040061",
    srcArt := "20",
    srcLoc := some { artIdx := 19, artNo := "20" },
    targetLaw := some "L0040061",
    targetArt := some "7",
    evidence := .outOfRangeSub { artIdx := 6, artNo := "7" } "2" }
theorem fault_DanglingSub_3_0068_ok :
    fault_DanglingSub_3_0068.ok law_L0040061 (some law_L0040061) none = true := by
  decide +kernel

def fault_DanglingSub_3_0069 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "L0040136",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "L0040136",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "5" }
theorem fault_DanglingSub_3_0069_ok :
    fault_DanglingSub_3_0069.ok law_L0040136 (some law_L0040136) none = true := by
  decide +kernel

def fault_DanglingSub_3_0070 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "L0060015",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "L0060015",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "6" }
theorem fault_DanglingSub_3_0070_ok :
    fault_DanglingSub_3_0070.ok law_L0060015 (some law_L0060015) none = true := by
  decide +kernel

def fault_DanglingSub_3_0071 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "L0070037",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "L0070021",
    targetArt := some "34",
    evidence := .outOfRangeSub { artIdx := 33, artNo := "34" } "2" }
theorem fault_DanglingSub_3_0071_ok :
    fault_DanglingSub_3_0071.ok law_L0070037 (some law_L0070021) none = true := by
  decide +kernel

def fault_DanglingSub_3_0072 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "L0070044",
    srcArt := "7",
    srcLoc := some { artIdx := 7, artNo := "7" },
    targetLaw := some "L0070044",
    targetArt := some "6-1",
    evidence := .outOfRangeSub { artIdx := 6, artNo := "6-1" } "2" }
theorem fault_DanglingSub_3_0072_ok :
    fault_DanglingSub_3_0072.ok law_L0070044 (some law_L0070044) none = true := by
  decide +kernel

def fault_DanglingSub_3_0073 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "M0010037",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0030297",
    targetArt := some "16",
    evidence := .outOfRangeSub { artIdx := 15, artNo := "16" } "6" }
theorem fault_DanglingSub_3_0073_ok :
    fault_DanglingSub_3_0073.ok law_M0010037 (some law_A0030297) none = true := by
  decide +kernel

def fault_DanglingSub_3_0074 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "M0050038",
    srcArt := "19",
    srcLoc := some { artIdx := 20, artNo := "19" },
    targetLaw := some "M0050038",
    targetArt := some "19",
    evidence := .outOfRangeSub { artIdx := 20, artNo := "19" } "3" }
theorem fault_DanglingSub_3_0074_ok :
    fault_DanglingSub_3_0074.ok law_M0050038 (some law_M0050038) none = true := by
  decide +kernel

def fault_DanglingSub_3_0075 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "M0050065",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := some "J0120035",
    targetArt := some "13",
    evidence := .outOfRangeSub { artIdx := 12, artNo := "13" } "3" }
theorem fault_DanglingSub_3_0075_ok :
    fault_DanglingSub_3_0075.ok law_M0050065 (some law_J0120035) none = true := by
  decide +kernel

def fault_DanglingSub_3_0076 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "M0050072",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "M0050072",
    targetArt := some "10",
    evidence := .outOfRangeSub { artIdx := 9, artNo := "10" } "2" }
theorem fault_DanglingSub_3_0076_ok :
    fault_DanglingSub_3_0076.ok law_M0050072 (some law_M0050072) none = true := by
  decide +kernel

def fault_DanglingSub_3_0077 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "M0070069",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "G0380131",
    targetArt := some "9",
    evidence := .outOfRangeSub { artIdx := 8, artNo := "9" } "3" }
theorem fault_DanglingSub_3_0077_ok :
    fault_DanglingSub_3_0077.ok law_M0070069 (some law_G0380131) none = true := by
  decide +kernel

def fault_DanglingSub_3_0078 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "N0030015",
    srcArt := "1-1",
    srcLoc := some { artIdx := 1, artNo := "1-1" },
    targetLaw := some "N0030015",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 9, artNo := "5" } "3" }
theorem fault_DanglingSub_3_0078_ok :
    fault_DanglingSub_3_0078.ok law_N0030015 (some law_N0030015) none = true := by
  decide +kernel

def fault_DanglingSub_3_0079 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "N0030015",
    srcArt := "1-1",
    srcLoc := some { artIdx := 1, artNo := "1-1" },
    targetLaw := some "N0030015",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 9, artNo := "5" } "4" }
theorem fault_DanglingSub_3_0079_ok :
    fault_DanglingSub_3_0079.ok law_N0030015 (some law_N0030015) none = true := by
  decide +kernel

def fault_DanglingSub_3_0080 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "O0000009",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "O0000009",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "3" }
theorem fault_DanglingSub_3_0080_ok :
    fault_DanglingSub_3_0080.ok law_O0000009 (some law_O0000009) none = true := by
  decide +kernel

def fault_DanglingSub_3_0081 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "O0000013",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "O0050001",
    targetArt := some "16",
    evidence := .outOfRangeSub { artIdx := 17, artNo := "16" } "5" }
theorem fault_DanglingSub_3_0081_ok :
    fault_DanglingSub_3_0081.ok law_O0000013 (some law_O0050001) none = true := by
  decide +kernel

def fault_DanglingSub_3_0082 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "O0010017",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0030297",
    targetArt := some "16",
    evidence := .outOfRangeSub { artIdx := 15, artNo := "16" } "6" }
theorem fault_DanglingSub_3_0082_ok :
    fault_DanglingSub_3_0082.ok law_O0010017 (some law_A0030297) none = true := by
  decide +kernel

def fault_DanglingSub_3_0083 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "O0020022",
    srcArt := "13",
    srcLoc := some { artIdx := 12, artNo := "13" },
    targetLaw := some "O0020002",
    targetArt := some "12",
    evidence := .outOfRangeSub { artIdx := 11, artNo := "12" } "4" }
theorem fault_DanglingSub_3_0083_ok :
    fault_DanglingSub_3_0083.ok law_O0020022 (some law_O0020002) none = true := by
  decide +kernel

def fault_DanglingSub_3_0084 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "O0020054",
    srcArt := "33",
    srcLoc := some { artIdx := 32, artNo := "33" },
    targetLaw := some "O0020054",
    targetArt := some "33",
    evidence := .outOfRangeSub { artIdx := 32, artNo := "33" } "2" }
theorem fault_DanglingSub_3_0084_ok :
    fault_DanglingSub_3_0084.ok law_O0020054 (some law_O0020054) none = true := by
  decide +kernel

def fault_DanglingSub_3_0085 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "O0020066",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := some "O0020066",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "3" }
theorem fault_DanglingSub_3_0085_ok :
    fault_DanglingSub_3_0085.ok law_O0020066 (some law_O0020066) none = true := by
  decide +kernel

def fault_DanglingSub_3_0086 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "O0020101",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "O0020101",
    targetArt := some "22",
    evidence := .outOfRangeSub { artIdx := 21, artNo := "22" } "3" }
theorem fault_DanglingSub_3_0086_ok :
    fault_DanglingSub_3_0086.ok law_O0020101 (some law_O0020101) none = true := by
  decide +kernel

def fault_DanglingSub_3_0087 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "O0050062",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "O0050001",
    targetArt := some "16",
    evidence := .outOfRangeSub { artIdx := 17, artNo := "16" } "4" }
theorem fault_DanglingSub_3_0087_ok :
    fault_DanglingSub_3_0087.ok law_O0050062 (some law_O0050001) none = true := by
  decide +kernel

def fault_DanglingSub_3_0088 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "O0050064",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "O0050001",
    targetArt := some "16",
    evidence := .outOfRangeSub { artIdx := 17, artNo := "16" } "4" }
theorem fault_DanglingSub_3_0088_ok :
    fault_DanglingSub_3_0088.ok law_O0050064 (some law_O0050001) none = true := by
  decide +kernel

def fault_DanglingSub_3_0089 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "O0050073",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "O0050073",
    targetArt := some "15",
    evidence := .outOfRangeSub { artIdx := 14, artNo := "15" } "2" }
theorem fault_DanglingSub_3_0089_ok :
    fault_DanglingSub_3_0089.ok law_O0050073 (some law_O0050073) none = true := by
  decide +kernel

def fault_DanglingSub_3_0090 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "O0050073",
    srcArt := "13",
    srcLoc := some { artIdx := 12, artNo := "13" },
    targetLaw := some "O0050073",
    targetArt := some "15",
    evidence := .outOfRangeSub { artIdx := 14, artNo := "15" } "5" }
theorem fault_DanglingSub_3_0090_ok :
    fault_DanglingSub_3_0090.ok law_O0050073 (some law_O0050073) none = true := by
  decide +kernel

def fault_DanglingSub_3_0091 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "O0050073",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "O0050073",
    targetArt := some "15",
    evidence := .outOfRangeSub { artIdx := 14, artNo := "15" } "5" }
theorem fault_DanglingSub_3_0091_ok :
    fault_DanglingSub_3_0091.ok law_O0050073 (some law_O0050073) none = true := by
  decide +kernel

def fault_DanglingSub_3_0092 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "O0050076",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := some "O0050076",
    targetArt := some "15",
    evidence := .outOfRangeSub { artIdx := 14, artNo := "15" } "3" }
theorem fault_DanglingSub_3_0092_ok :
    fault_DanglingSub_3_0092.ok law_O0050076 (some law_O0050076) none = true := by
  decide +kernel

def fault_DanglingSub_3_0093 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "O0050076",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := some "O0050076",
    targetArt := some "15",
    evidence := .outOfRangeSub { artIdx := 14, artNo := "15" } "2" }
theorem fault_DanglingSub_3_0093_ok :
    fault_DanglingSub_3_0093.ok law_O0050076 (some law_O0050076) none = true := by
  decide +kernel

def fault_DanglingSub_3_0094 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "O0050076",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := some "O0050076",
    targetArt := some "15",
    evidence := .outOfRangeSub { artIdx := 14, artNo := "15" } "4" }
theorem fault_DanglingSub_3_0094_ok :
    fault_DanglingSub_3_0094.ok law_O0050076 (some law_O0050076) none = true := by
  decide +kernel

def fault_DanglingSub_3_0095 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "P0040009",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "P0040002",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 1, artNo := "2" } "2" }
theorem fault_DanglingSub_3_0095_ok :
    fault_DanglingSub_3_0095.ok law_P0040009 (some law_P0040002) none = true := by
  decide +kernel

def fault_DanglingSub_3_0096 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "P0050009",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "P0050008",
    targetArt := some "72",
    evidence := .outOfRangeSub { artIdx := 71, artNo := "72" } "3" }
theorem fault_DanglingSub_3_0096_ok :
    fault_DanglingSub_3_0096.ok law_P0050009 (some law_P0050008) none = true := by
  decide +kernel

def fault_DanglingSub_3_0097 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "P0050018",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "P0050018",
    targetArt := some "12",
    evidence := .outOfRangeSub { artIdx := 11, artNo := "12" } "3" }
theorem fault_DanglingSub_3_0097_ok :
    fault_DanglingSub_3_0097.ok law_P0050018 (some law_P0050018) none = true := by
  decide +kernel

def fault_DanglingSub_3_0098 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "S0110043",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := some "S0110043",
    targetArt := some "9",
    evidence := .outOfRangeSub { artIdx := 8, artNo := "9" } "2" }
theorem fault_DanglingSub_3_0098_ok :
    fault_DanglingSub_3_0098.ok law_S0110043 (some law_S0110043) none = true := by
  decide +kernel

def fault_DanglingSub_3_0099 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "S0110043",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := some "S0110043",
    targetArt := some "9",
    evidence := .outOfRangeSub { artIdx := 8, artNo := "9" } "3" }
theorem fault_DanglingSub_3_0099_ok :
    fault_DanglingSub_3_0099.ok law_S0110043 (some law_S0110043) none = true := by
  decide +kernel

def fault_DanglingSub_3_0100 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "S0110043",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := some "S0110043",
    targetArt := some "9",
    evidence := .outOfRangeSub { artIdx := 8, artNo := "9" } "4" }
theorem fault_DanglingSub_3_0100_ok :
    fault_DanglingSub_3_0100.ok law_S0110043 (some law_S0110043) none = true := by
  decide +kernel

end TwLaw.Generated.Faults
