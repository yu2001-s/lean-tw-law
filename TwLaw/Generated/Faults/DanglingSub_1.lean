import TwLaw.Kernel.Basic
import TwLaw.Kernel.Index
import TwLaw.Kernel.Fault
import TwLaw.Generated.Laws.PrefixA_3
import TwLaw.Generated.Laws.PrefixD_4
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
import TwLaw.Generated.Laws.PrefixK_3
import TwLaw.Generated.Laws.PrefixK_4
import TwLaw.Generated.Laws.PrefixL_1
import TwLaw.Generated.Laws.PrefixQ

/-! Kernel-proved fault certificates: DanglingSub_1 (250 faults). -/

namespace TwLaw.Generated.Faults
open TwLaw.Generated.Laws

def fault_DanglingSub_1_0001 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0120029",
    srcArt := "46",
    srcLoc := some { artIdx := 47, artNo := "46" },
    targetLaw := some "D0120029",
    targetArt := some "46",
    evidence := .recorded "「各類場所消防安全設備設置標準」第46條引用「各類場所消防安全設備設置標準」第46條細目 1/2（款／目），但目標條文該項中並無此款／目。" }
theorem fault_DanglingSub_1_0001_ok :
    fault_DanglingSub_1_0001.ok law_D0120029 (some law_D0120029) none = true := by
  decide +kernel

def fault_DanglingSub_1_0002 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0120029",
    srcArt := "46",
    srcLoc := some { artIdx := 47, artNo := "46" },
    targetLaw := some "D0120029",
    targetArt := some "46",
    evidence := .recorded "「各類場所消防安全設備設置標準」第46條引用「各類場所消防安全設備設置標準」第46條細目 1/5（款／目），但目標條文該項中並無此款／目。" }
theorem fault_DanglingSub_1_0002_ok :
    fault_DanglingSub_1_0002.ok law_D0120029 (some law_D0120029) none = true := by
  decide +kernel

def fault_DanglingSub_1_0003 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0120029",
    srcArt := "96",
    srcLoc := some { artIdx := 99, artNo := "96" },
    targetLaw := some "D0120029",
    targetArt := some "96",
    evidence := .outOfRangeSub { artIdx := 99, artNo := "96" } "1/9" }
theorem fault_DanglingSub_1_0003_ok :
    fault_DanglingSub_1_0003.ok law_D0120029 (some law_D0120029) none = true := by
  decide +kernel

def fault_DanglingSub_1_0004 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0120029",
    srcArt := "97-2",
    srcLoc := some { artIdx := 103, artNo := "97-2" },
    targetLaw := some "D0120029",
    targetArt := some "97-2",
    evidence := .outOfRangeSub { artIdx := 103, artNo := "97-2" } "2/1" }
theorem fault_DanglingSub_1_0004_ok :
    fault_DanglingSub_1_0004.ok law_D0120029 (some law_D0120029) none = true := by
  decide +kernel

def fault_DanglingSub_1_0005 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0120077",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := some "D0120077",
    targetArt := some "10",
    evidence := .outOfRangeSub { artIdx := 9, artNo := "10" } "1/3" }
theorem fault_DanglingSub_1_0005_ok :
    fault_DanglingSub_1_0005.ok law_D0120077 (some law_D0120077) none = true := by
  decide +kernel

def fault_DanglingSub_1_0006 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0120077",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := some "D0120077",
    targetArt := some "10",
    evidence := .outOfRangeSub { artIdx := 9, artNo := "10" } "1/4" }
theorem fault_DanglingSub_1_0006_ok :
    fault_DanglingSub_1_0006.ok law_D0120077 (some law_D0120077) none = true := by
  decide +kernel

def fault_DanglingSub_1_0007 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0130007",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := some "D0130007",
    targetArt := some "9",
    evidence := .outOfRangeSub { artIdx := 8, artNo := "9" } "1/9" }
theorem fault_DanglingSub_1_0007_ok :
    fault_DanglingSub_1_0007.ok law_D0130007 (some law_D0130007) none = true := by
  decide +kernel

def fault_DanglingSub_1_0008 : Fault :=
  { kind := .danglingItem,
    srcLaw := "F0030003",
    srcArt := "28",
    srcLoc := some { artIdx := 27, artNo := "28" },
    targetLaw := some "F0030003",
    targetArt := some "28",
    evidence := .outOfRangeSub { artIdx := 27, artNo := "28" } "3/2" }
theorem fault_DanglingSub_1_0008_ok :
    fault_DanglingSub_1_0008.ok law_F0030003 (some law_F0030003) none = true := by
  decide +kernel

def fault_DanglingSub_1_0009 : Fault :=
  { kind := .danglingItem,
    srcLaw := "F0030014",
    srcArt := "16",
    srcLoc := some { artIdx := 15, artNo := "16" },
    targetLaw := some "F0030014",
    targetArt := some "16",
    evidence := .outOfRangeSub { artIdx := 15, artNo := "16" } "1/3" }
theorem fault_DanglingSub_1_0009_ok :
    fault_DanglingSub_1_0009.ok law_F0030014 (some law_F0030014) none = true := by
  decide +kernel

def fault_DanglingSub_1_0010 : Fault :=
  { kind := .danglingItem,
    srcLaw := "F0040021",
    srcArt := "13",
    srcLoc := some { artIdx := 12, artNo := "13" },
    targetLaw := some "F0040021",
    targetArt := some "13",
    evidence := .outOfRangeSub { artIdx := 12, artNo := "13" } "1/8" }
theorem fault_DanglingSub_1_0010_ok :
    fault_DanglingSub_1_0010.ok law_F0040021 (some law_F0040021) none = true := by
  decide +kernel

def fault_DanglingSub_1_0011 : Fault :=
  { kind := .danglingItem,
    srcLaw := "F0040021",
    srcArt := "15",
    srcLoc := some { artIdx := 14, artNo := "15" },
    targetLaw := some "F0040021",
    targetArt := some "15",
    evidence := .outOfRangeSub { artIdx := 14, artNo := "15" } "1/6" }
theorem fault_DanglingSub_1_0011_ok :
    fault_DanglingSub_1_0011.ok law_F0040021 (some law_F0040021) none = true := by
  decide +kernel

def fault_DanglingSub_1_0012 : Fault :=
  { kind := .danglingItem,
    srcLaw := "F0040021",
    srcArt := "15",
    srcLoc := some { artIdx := 14, artNo := "15" },
    targetLaw := some "F0040021",
    targetArt := some "15",
    evidence := .outOfRangeSub { artIdx := 14, artNo := "15" } "1/9" }
theorem fault_DanglingSub_1_0012_ok :
    fault_DanglingSub_1_0012.ok law_F0040021 (some law_F0040021) none = true := by
  decide +kernel

def fault_DanglingSub_1_0013 : Fault :=
  { kind := .danglingItem,
    srcLaw := "F0040021",
    srcArt := "15",
    srcLoc := some { artIdx := 14, artNo := "15" },
    targetLaw := some "F0040021",
    targetArt := some "15",
    evidence := .outOfRangeSub { artIdx := 14, artNo := "15" } "1/10" }
theorem fault_DanglingSub_1_0013_ok :
    fault_DanglingSub_1_0013.ok law_F0040021 (some law_F0040021) none = true := by
  decide +kernel

def fault_DanglingSub_1_0014 : Fault :=
  { kind := .danglingItem,
    srcLaw := "F0040021",
    srcArt := "15",
    srcLoc := some { artIdx := 14, artNo := "15" },
    targetLaw := some "F0040021",
    targetArt := some "15",
    evidence := .outOfRangeSub { artIdx := 14, artNo := "15" } "1/7" }
theorem fault_DanglingSub_1_0014_ok :
    fault_DanglingSub_1_0014.ok law_F0040021 (some law_F0040021) none = true := by
  decide +kernel

def fault_DanglingSub_1_0015 : Fault :=
  { kind := .danglingItem,
    srcLaw := "F0040021",
    srcArt := "15",
    srcLoc := some { artIdx := 14, artNo := "15" },
    targetLaw := some "F0040021",
    targetArt := some "15",
    evidence := .outOfRangeSub { artIdx := 14, artNo := "15" } "1/8" }
theorem fault_DanglingSub_1_0015_ok :
    fault_DanglingSub_1_0015.ok law_F0040021 (some law_F0040021) none = true := by
  decide +kernel

def fault_DanglingSub_1_0016 : Fault :=
  { kind := .danglingItem,
    srcLaw := "F0040021",
    srcArt := "18",
    srcLoc := some { artIdx := 17, artNo := "18" },
    targetLaw := some "F0040021",
    targetArt := some "18",
    evidence := .outOfRangeSub { artIdx := 17, artNo := "18" } "1/3" }
theorem fault_DanglingSub_1_0016_ok :
    fault_DanglingSub_1_0016.ok law_F0040021 (some law_F0040021) none = true := by
  decide +kernel

def fault_DanglingSub_1_0017 : Fault :=
  { kind := .danglingItem,
    srcLaw := "F0040021",
    srcArt := "18",
    srcLoc := some { artIdx := 17, artNo := "18" },
    targetLaw := some "F0040021",
    targetArt := some "18",
    evidence := .outOfRangeSub { artIdx := 17, artNo := "18" } "1/4" }
theorem fault_DanglingSub_1_0017_ok :
    fault_DanglingSub_1_0017.ok law_F0040021 (some law_F0040021) none = true := by
  decide +kernel

def fault_DanglingSub_1_0018 : Fault :=
  { kind := .danglingItem,
    srcLaw := "F0040021",
    srcArt := "50",
    srcLoc := some { artIdx := 49, artNo := "50" },
    targetLaw := some "F0040021",
    targetArt := some "50",
    evidence := .outOfRangeSub { artIdx := 49, artNo := "50" } "1/4" }
theorem fault_DanglingSub_1_0018_ok :
    fault_DanglingSub_1_0018.ok law_F0040021 (some law_F0040021) none = true := by
  decide +kernel

def fault_DanglingSub_1_0019 : Fault :=
  { kind := .danglingItem,
    srcLaw := "F0050010",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "F0050003",
    targetArt := some "18",
    evidence := .outOfRangeSub { artIdx := 17, artNo := "18" } "1/2" }
theorem fault_DanglingSub_1_0019_ok :
    fault_DanglingSub_1_0019.ok law_F0050010 (some law_F0050003) none = true := by
  decide +kernel

def fault_DanglingSub_1_0020 : Fault :=
  { kind := .danglingItem,
    srcLaw := "F0050010",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "F0050003",
    targetArt := some "18",
    evidence := .outOfRangeSub { artIdx := 17, artNo := "18" } "1/3" }
theorem fault_DanglingSub_1_0020_ok :
    fault_DanglingSub_1_0020.ok law_F0050010 (some law_F0050003) none = true := by
  decide +kernel

def fault_DanglingSub_1_0021 : Fault :=
  { kind := .danglingItem,
    srcLaw := "F0050010",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "F0050003",
    targetArt := some "18",
    evidence := .outOfRangeSub { artIdx := 17, artNo := "18" } "1/1" }
theorem fault_DanglingSub_1_0021_ok :
    fault_DanglingSub_1_0021.ok law_F0050010 (some law_F0050003) none = true := by
  decide +kernel

def fault_DanglingSub_1_0022 : Fault :=
  { kind := .danglingItem,
    srcLaw := "F0050010",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "F0050003",
    targetArt := some "18",
    evidence := .outOfRangeSub { artIdx := 17, artNo := "18" } "1/2" }
theorem fault_DanglingSub_1_0022_ok :
    fault_DanglingSub_1_0022.ok law_F0050010 (some law_F0050003) none = true := by
  decide +kernel

def fault_DanglingSub_1_0023 : Fault :=
  { kind := .danglingItem,
    srcLaw := "F0050010",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "F0050003",
    targetArt := some "18",
    evidence := .outOfRangeSub { artIdx := 17, artNo := "18" } "1/3" }
theorem fault_DanglingSub_1_0023_ok :
    fault_DanglingSub_1_0023.ok law_F0050010 (some law_F0050003) none = true := by
  decide +kernel

def fault_DanglingSub_1_0024 : Fault :=
  { kind := .danglingItem,
    srcLaw := "F0090031",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := some "F0090031",
    targetArt := some "6",
    evidence := .outOfRangeSub { artIdx := 5, artNo := "6" } "1/1" }
theorem fault_DanglingSub_1_0024_ok :
    fault_DanglingSub_1_0024.ok law_F0090031 (some law_F0090031) none = true := by
  decide +kernel

def fault_DanglingSub_1_0025 : Fault :=
  { kind := .danglingItem,
    srcLaw := "F0120020",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "F0120020",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 1, artNo := "2" } "3/1" }
theorem fault_DanglingSub_1_0025_ok :
    fault_DanglingSub_1_0025.ok law_F0120020 (some law_F0120020) none = true := by
  decide +kernel

def fault_DanglingSub_1_0026 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0330012",
    srcArt := "23",
    srcLoc := some { artIdx := 22, artNo := "23" },
    targetLaw := some "G0330012",
    targetArt := some "23",
    evidence := .outOfRangeSub { artIdx := 22, artNo := "23" } "1/1" }
theorem fault_DanglingSub_1_0026_ok :
    fault_DanglingSub_1_0026.ok law_G0330012 (some law_G0330012) none = true := by
  decide +kernel

def fault_DanglingSub_1_0027 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0330012",
    srcArt := "23",
    srcLoc := some { artIdx := 22, artNo := "23" },
    targetLaw := some "G0330012",
    targetArt := some "23",
    evidence := .outOfRangeSub { artIdx := 22, artNo := "23" } "1/2" }
theorem fault_DanglingSub_1_0027_ok :
    fault_DanglingSub_1_0027.ok law_G0330012 (some law_G0330012) none = true := by
  decide +kernel

def fault_DanglingSub_1_0028 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0340004",
    srcArt := "8-4",
    srcLoc := some { artIdx := 14, artNo := "8-4" },
    targetLaw := some "G0340003",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 7, artNo := "4" } "1/16/1" }
theorem fault_DanglingSub_1_0028_ok :
    fault_DanglingSub_1_0028.ok law_G0340004 (some law_G0340003) none = true := by
  decide +kernel

def fault_DanglingSub_1_0029 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0340051",
    srcArt := "114",
    srcLoc := some { artIdx := 138, artNo := "114" },
    targetLaw := some "G0340003",
    targetArt := some "66-9",
    evidence := .outOfRangeSub { artIdx := 109, artNo := "66-9" } "2/10" }
theorem fault_DanglingSub_1_0029_ok :
    fault_DanglingSub_1_0029.ok law_G0340051 (some law_G0340003) none = true := by
  decide +kernel

def fault_DanglingSub_1_0030 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0340081",
    srcArt := "19",
    srcLoc := some { artIdx := 27, artNo := "19" },
    targetLaw := some "G0340081",
    targetArt := some "19",
    evidence := .outOfRangeSub { artIdx := 27, artNo := "19" } "1/3" }
theorem fault_DanglingSub_1_0030_ok :
    fault_DanglingSub_1_0030.ok law_G0340081 (some law_G0340081) none = true := by
  decide +kernel

def fault_DanglingSub_1_0031 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0340081",
    srcArt := "19",
    srcLoc := some { artIdx := 27, artNo := "19" },
    targetLaw := some "G0340081",
    targetArt := some "19",
    evidence := .outOfRangeSub { artIdx := 27, artNo := "19" } "1/4" }
theorem fault_DanglingSub_1_0031_ok :
    fault_DanglingSub_1_0031.ok law_G0340081 (some law_G0340081) none = true := by
  decide +kernel

def fault_DanglingSub_1_0032 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0340081",
    srcArt := "19",
    srcLoc := some { artIdx := 27, artNo := "19" },
    targetLaw := some "G0340081",
    targetArt := some "19",
    evidence := .outOfRangeSub { artIdx := 27, artNo := "19" } "1/5" }
theorem fault_DanglingSub_1_0032_ok :
    fault_DanglingSub_1_0032.ok law_G0340081 (some law_G0340081) none = true := by
  decide +kernel

def fault_DanglingSub_1_0033 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0340081",
    srcArt := "52",
    srcLoc := some { artIdx := 66, artNo := "52" },
    targetLaw := some "G0340081",
    targetArt := some "52",
    evidence := .outOfRangeSub { artIdx := 66, artNo := "52" } "1/3" }
theorem fault_DanglingSub_1_0033_ok :
    fault_DanglingSub_1_0033.ok law_G0340081 (some law_G0340081) none = true := by
  decide +kernel

def fault_DanglingSub_1_0034 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0340081",
    srcArt := "52",
    srcLoc := some { artIdx := 66, artNo := "52" },
    targetLaw := some "G0340081",
    targetArt := some "52",
    evidence := .outOfRangeSub { artIdx := 66, artNo := "52" } "1/4" }
theorem fault_DanglingSub_1_0034_ok :
    fault_DanglingSub_1_0034.ok law_G0340081 (some law_G0340081) none = true := by
  decide +kernel

def fault_DanglingSub_1_0035 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0340081",
    srcArt := "52",
    srcLoc := some { artIdx := 66, artNo := "52" },
    targetLaw := some "G0340081",
    targetArt := some "52",
    evidence := .outOfRangeSub { artIdx := 66, artNo := "52" } "1/6" }
theorem fault_DanglingSub_1_0035_ok :
    fault_DanglingSub_1_0035.ok law_G0340081 (some law_G0340081) none = true := by
  decide +kernel

def fault_DanglingSub_1_0036 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0340081",
    srcArt := "52",
    srcLoc := some { artIdx := 66, artNo := "52" },
    targetLaw := some "G0340081",
    targetArt := some "52",
    evidence := .outOfRangeSub { artIdx := 66, artNo := "52" } "1/5" }
theorem fault_DanglingSub_1_0036_ok :
    fault_DanglingSub_1_0036.ok law_G0340081 (some law_G0340081) none = true := by
  decide +kernel

def fault_DanglingSub_1_0037 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0340092",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "G0340091",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "1/6" }
theorem fault_DanglingSub_1_0037_ok :
    fault_DanglingSub_1_0037.ok law_G0340092 (some law_G0340091) none = true := by
  decide +kernel

def fault_DanglingSub_1_0038 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0340116",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := some "G0340116",
    targetArt := some "10",
    evidence := .outOfRangeSub { artIdx := 9, artNo := "10" } "1/9" }
theorem fault_DanglingSub_1_0038_ok :
    fault_DanglingSub_1_0038.ok law_G0340116 (some law_G0340116) none = true := by
  decide +kernel

def fault_DanglingSub_1_0039 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0340116",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := some "G0340116",
    targetArt := some "10",
    evidence := .outOfRangeSub { artIdx := 9, artNo := "10" } "1/10" }
theorem fault_DanglingSub_1_0039_ok :
    fault_DanglingSub_1_0039.ok law_G0340116 (some law_G0340116) none = true := by
  decide +kernel

def fault_DanglingSub_1_0040 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0340116",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "G0340116",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "1/9" }
theorem fault_DanglingSub_1_0040_ok :
    fault_DanglingSub_1_0040.ok law_G0340116 (some law_G0340116) none = true := by
  decide +kernel

def fault_DanglingSub_1_0041 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0340116",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "G0340116",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "1/10" }
theorem fault_DanglingSub_1_0041_ok :
    fault_DanglingSub_1_0041.ok law_G0340116 (some law_G0340116) none = true := by
  decide +kernel

def fault_DanglingSub_1_0042 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0340140",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "G0340140",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "3/1" }
theorem fault_DanglingSub_1_0042_ok :
    fault_DanglingSub_1_0042.ok law_G0340140 (some law_G0340140) none = true := by
  decide +kernel

def fault_DanglingSub_1_0043 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0340147",
    srcArt := "36",
    srcLoc := some { artIdx := 35, artNo := "36" },
    targetLaw := some "G0340147",
    targetArt := some "36",
    evidence := .outOfRangeSub { artIdx := 35, artNo := "36" } "3/2" }
theorem fault_DanglingSub_1_0043_ok :
    fault_DanglingSub_1_0043.ok law_G0340147 (some law_G0340147) none = true := by
  decide +kernel

def fault_DanglingSub_1_0044 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0340156",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "G0340115",
    targetArt := some "12",
    evidence := .outOfRangeSub { artIdx := 11, artNo := "12" } "1/6" }
theorem fault_DanglingSub_1_0044_ok :
    fault_DanglingSub_1_0044.ok law_G0340156 (some law_G0340115) none = true := by
  decide +kernel

def fault_DanglingSub_1_0045 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0340157",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "G0340157",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "1/1" }
theorem fault_DanglingSub_1_0045_ok :
    fault_DanglingSub_1_0045.ok law_G0340157 (some law_G0340157) none = true := by
  decide +kernel

def fault_DanglingSub_1_0046 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0340157",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "G0340157",
    targetArt := some "6",
    evidence := .outOfRangeSub { artIdx := 5, artNo := "6" } "1/1" }
theorem fault_DanglingSub_1_0046_ok :
    fault_DanglingSub_1_0046.ok law_G0340157 (some law_G0340157) none = true := by
  decide +kernel

def fault_DanglingSub_1_0047 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0350044",
    srcArt := "15",
    srcLoc := some { artIdx := 14, artNo := "15" },
    targetLaw := some "G0350044",
    targetArt := some "15",
    evidence := .outOfRangeSub { artIdx := 14, artNo := "15" } "3/2" }
theorem fault_DanglingSub_1_0047_ok :
    fault_DanglingSub_1_0047.ok law_G0350044 (some law_G0350044) none = true := by
  decide +kernel

def fault_DanglingSub_1_0048 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0350044",
    srcArt := "15",
    srcLoc := some { artIdx := 14, artNo := "15" },
    targetLaw := some "G0350044",
    targetArt := some "15",
    evidence := .outOfRangeSub { artIdx := 14, artNo := "15" } "3/3" }
theorem fault_DanglingSub_1_0048_ok :
    fault_DanglingSub_1_0048.ok law_G0350044 (some law_G0350044) none = true := by
  decide +kernel

def fault_DanglingSub_1_0049 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0350044",
    srcArt := "15",
    srcLoc := some { artIdx := 14, artNo := "15" },
    targetLaw := some "G0350044",
    targetArt := some "15",
    evidence := .outOfRangeSub { artIdx := 14, artNo := "15" } "3/4" }
theorem fault_DanglingSub_1_0049_ok :
    fault_DanglingSub_1_0049.ok law_G0350044 (some law_G0350044) none = true := by
  decide +kernel

def fault_DanglingSub_1_0050 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380099",
    srcArt := "24",
    srcLoc := some { artIdx := 23, artNo := "24" },
    targetLaw := some "G0380099",
    targetArt := some "24",
    evidence := .outOfRangeSub { artIdx := 23, artNo := "24" } "2/2" }
theorem fault_DanglingSub_1_0050_ok :
    fault_DanglingSub_1_0050.ok law_G0380099 (some law_G0380099) none = true := by
  decide +kernel

def fault_DanglingSub_1_0051 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380099",
    srcArt := "24",
    srcLoc := some { artIdx := 23, artNo := "24" },
    targetLaw := some "G0380099",
    targetArt := some "24",
    evidence := .outOfRangeSub { artIdx := 23, artNo := "24" } "2/3" }
theorem fault_DanglingSub_1_0051_ok :
    fault_DanglingSub_1_0051.ok law_G0380099 (some law_G0380099) none = true := by
  decide +kernel

def fault_DanglingSub_1_0052 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380099",
    srcArt := "24",
    srcLoc := some { artIdx := 23, artNo := "24" },
    targetLaw := some "G0380099",
    targetArt := some "24",
    evidence := .outOfRangeSub { artIdx := 23, artNo := "24" } "2/4" }
theorem fault_DanglingSub_1_0052_ok :
    fault_DanglingSub_1_0052.ok law_G0380099 (some law_G0380099) none = true := by
  decide +kernel

def fault_DanglingSub_1_0053 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380128",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "G0380128",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "1/2" }
theorem fault_DanglingSub_1_0053_ok :
    fault_DanglingSub_1_0053.ok law_G0380128 (some law_G0380128) none = true := by
  decide +kernel

def fault_DanglingSub_1_0054 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380128",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "G0380128",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "1/3" }
theorem fault_DanglingSub_1_0054_ok :
    fault_DanglingSub_1_0054.ok law_G0380128 (some law_G0380128) none = true := by
  decide +kernel

def fault_DanglingSub_1_0055 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380128",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "G0380128",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "1/4" }
theorem fault_DanglingSub_1_0055_ok :
    fault_DanglingSub_1_0055.ok law_G0380128 (some law_G0380128) none = true := by
  decide +kernel

def fault_DanglingSub_1_0056 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380128",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "G0380128",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "1/5" }
theorem fault_DanglingSub_1_0056_ok :
    fault_DanglingSub_1_0056.ok law_G0380128 (some law_G0380128) none = true := by
  decide +kernel

def fault_DanglingSub_1_0057 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380128",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "G0380128",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "1/6" }
theorem fault_DanglingSub_1_0057_ok :
    fault_DanglingSub_1_0057.ok law_G0380128 (some law_G0380128) none = true := by
  decide +kernel

def fault_DanglingSub_1_0058 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380128",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "G0380128",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "1/7" }
theorem fault_DanglingSub_1_0058_ok :
    fault_DanglingSub_1_0058.ok law_G0380128 (some law_G0380128) none = true := by
  decide +kernel

def fault_DanglingSub_1_0059 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380128",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "G0380128",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "1/8" }
theorem fault_DanglingSub_1_0059_ok :
    fault_DanglingSub_1_0059.ok law_G0380128 (some law_G0380128) none = true := by
  decide +kernel

def fault_DanglingSub_1_0060 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380128",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "G0380128",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "1/9" }
theorem fault_DanglingSub_1_0060_ok :
    fault_DanglingSub_1_0060.ok law_G0380128 (some law_G0380128) none = true := by
  decide +kernel

def fault_DanglingSub_1_0061 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380128",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "G0380128",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "1/10" }
theorem fault_DanglingSub_1_0061_ok :
    fault_DanglingSub_1_0061.ok law_G0380128 (some law_G0380128) none = true := by
  decide +kernel

def fault_DanglingSub_1_0062 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380128",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "G0380128",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "1/11" }
theorem fault_DanglingSub_1_0062_ok :
    fault_DanglingSub_1_0062.ok law_G0380128 (some law_G0380128) none = true := by
  decide +kernel

def fault_DanglingSub_1_0063 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380128",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "G0380128",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "1/12" }
theorem fault_DanglingSub_1_0063_ok :
    fault_DanglingSub_1_0063.ok law_G0380128 (some law_G0380128) none = true := by
  decide +kernel

def fault_DanglingSub_1_0064 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380128",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "G0380128",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "1/2" }
theorem fault_DanglingSub_1_0064_ok :
    fault_DanglingSub_1_0064.ok law_G0380128 (some law_G0380128) none = true := by
  decide +kernel

def fault_DanglingSub_1_0065 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380128",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "G0380128",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "1/3" }
theorem fault_DanglingSub_1_0065_ok :
    fault_DanglingSub_1_0065.ok law_G0380128 (some law_G0380128) none = true := by
  decide +kernel

def fault_DanglingSub_1_0066 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380128",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "G0380128",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "1/4" }
theorem fault_DanglingSub_1_0066_ok :
    fault_DanglingSub_1_0066.ok law_G0380128 (some law_G0380128) none = true := by
  decide +kernel

def fault_DanglingSub_1_0067 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380128",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "G0380128",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "1/5" }
theorem fault_DanglingSub_1_0067_ok :
    fault_DanglingSub_1_0067.ok law_G0380128 (some law_G0380128) none = true := by
  decide +kernel

def fault_DanglingSub_1_0068 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380128",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "G0380128",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "1/6" }
theorem fault_DanglingSub_1_0068_ok :
    fault_DanglingSub_1_0068.ok law_G0380128 (some law_G0380128) none = true := by
  decide +kernel

def fault_DanglingSub_1_0069 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380128",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "G0380128",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "1/7" }
theorem fault_DanglingSub_1_0069_ok :
    fault_DanglingSub_1_0069.ok law_G0380128 (some law_G0380128) none = true := by
  decide +kernel

def fault_DanglingSub_1_0070 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380128",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "G0380128",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "1/8" }
theorem fault_DanglingSub_1_0070_ok :
    fault_DanglingSub_1_0070.ok law_G0380128 (some law_G0380128) none = true := by
  decide +kernel

def fault_DanglingSub_1_0071 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380128",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "G0380128",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "1/9" }
theorem fault_DanglingSub_1_0071_ok :
    fault_DanglingSub_1_0071.ok law_G0380128 (some law_G0380128) none = true := by
  decide +kernel

def fault_DanglingSub_1_0072 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380128",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "G0380128",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "1/10" }
theorem fault_DanglingSub_1_0072_ok :
    fault_DanglingSub_1_0072.ok law_G0380128 (some law_G0380128) none = true := by
  decide +kernel

def fault_DanglingSub_1_0073 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380128",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "G0380128",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "1/11" }
theorem fault_DanglingSub_1_0073_ok :
    fault_DanglingSub_1_0073.ok law_G0380128 (some law_G0380128) none = true := by
  decide +kernel

def fault_DanglingSub_1_0074 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380128",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "G0380128",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "1/12" }
theorem fault_DanglingSub_1_0074_ok :
    fault_DanglingSub_1_0074.ok law_G0380128 (some law_G0380128) none = true := by
  decide +kernel

def fault_DanglingSub_1_0075 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380193",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "G0380193",
    targetArt := some "6",
    evidence := .outOfRangeSub { artIdx := 5, artNo := "6" } "1/7" }
theorem fault_DanglingSub_1_0075_ok :
    fault_DanglingSub_1_0075.ok law_G0380193 (some law_G0380193) none = true := by
  decide +kernel

def fault_DanglingSub_1_0076 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380193",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "G0380193",
    targetArt := some "6",
    evidence := .outOfRangeSub { artIdx := 5, artNo := "6" } "1/2" }
theorem fault_DanglingSub_1_0076_ok :
    fault_DanglingSub_1_0076.ok law_G0380193 (some law_G0380193) none = true := by
  decide +kernel

def fault_DanglingSub_1_0077 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380213",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "G0380213",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "1/2" }
theorem fault_DanglingSub_1_0077_ok :
    fault_DanglingSub_1_0077.ok law_G0380213 (some law_G0380213) none = true := by
  decide +kernel

def fault_DanglingSub_1_0078 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380213",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "G0380213",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "1/3" }
theorem fault_DanglingSub_1_0078_ok :
    fault_DanglingSub_1_0078.ok law_G0380213 (some law_G0380213) none = true := by
  decide +kernel

def fault_DanglingSub_1_0079 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380213",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "G0380213",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "1/4" }
theorem fault_DanglingSub_1_0079_ok :
    fault_DanglingSub_1_0079.ok law_G0380213 (some law_G0380213) none = true := by
  decide +kernel

def fault_DanglingSub_1_0080 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380213",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "G0380213",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "1/5" }
theorem fault_DanglingSub_1_0080_ok :
    fault_DanglingSub_1_0080.ok law_G0380213 (some law_G0380213) none = true := by
  decide +kernel

def fault_DanglingSub_1_0081 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380213",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "G0380213",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "1/6" }
theorem fault_DanglingSub_1_0081_ok :
    fault_DanglingSub_1_0081.ok law_G0380213 (some law_G0380213) none = true := by
  decide +kernel

def fault_DanglingSub_1_0082 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380213",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "G0380213",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "1/7" }
theorem fault_DanglingSub_1_0082_ok :
    fault_DanglingSub_1_0082.ok law_G0380213 (some law_G0380213) none = true := by
  decide +kernel

def fault_DanglingSub_1_0083 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380213",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "G0380213",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "1/8" }
theorem fault_DanglingSub_1_0083_ok :
    fault_DanglingSub_1_0083.ok law_G0380213 (some law_G0380213) none = true := by
  decide +kernel

def fault_DanglingSub_1_0084 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380213",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "G0380213",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "1/9" }
theorem fault_DanglingSub_1_0084_ok :
    fault_DanglingSub_1_0084.ok law_G0380213 (some law_G0380213) none = true := by
  decide +kernel

def fault_DanglingSub_1_0085 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380213",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "G0380213",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "1/10" }
theorem fault_DanglingSub_1_0085_ok :
    fault_DanglingSub_1_0085.ok law_G0380213 (some law_G0380213) none = true := by
  decide +kernel

def fault_DanglingSub_1_0086 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380213",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "G0380213",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "1/11" }
theorem fault_DanglingSub_1_0086_ok :
    fault_DanglingSub_1_0086.ok law_G0380213 (some law_G0380213) none = true := by
  decide +kernel

def fault_DanglingSub_1_0087 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380213",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "G0380213",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "1/12" }
theorem fault_DanglingSub_1_0087_ok :
    fault_DanglingSub_1_0087.ok law_G0380213 (some law_G0380213) none = true := by
  decide +kernel

def fault_DanglingSub_1_0088 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380213",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "G0380213",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "1/2" }
theorem fault_DanglingSub_1_0088_ok :
    fault_DanglingSub_1_0088.ok law_G0380213 (some law_G0380213) none = true := by
  decide +kernel

def fault_DanglingSub_1_0089 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380213",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "G0380213",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "1/3" }
theorem fault_DanglingSub_1_0089_ok :
    fault_DanglingSub_1_0089.ok law_G0380213 (some law_G0380213) none = true := by
  decide +kernel

def fault_DanglingSub_1_0090 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380213",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "G0380213",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "1/4" }
theorem fault_DanglingSub_1_0090_ok :
    fault_DanglingSub_1_0090.ok law_G0380213 (some law_G0380213) none = true := by
  decide +kernel

def fault_DanglingSub_1_0091 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380213",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "G0380213",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "1/5" }
theorem fault_DanglingSub_1_0091_ok :
    fault_DanglingSub_1_0091.ok law_G0380213 (some law_G0380213) none = true := by
  decide +kernel

def fault_DanglingSub_1_0092 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380213",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "G0380213",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "1/6" }
theorem fault_DanglingSub_1_0092_ok :
    fault_DanglingSub_1_0092.ok law_G0380213 (some law_G0380213) none = true := by
  decide +kernel

def fault_DanglingSub_1_0093 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380213",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "G0380213",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "1/7" }
theorem fault_DanglingSub_1_0093_ok :
    fault_DanglingSub_1_0093.ok law_G0380213 (some law_G0380213) none = true := by
  decide +kernel

def fault_DanglingSub_1_0094 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380213",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "G0380213",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "1/8" }
theorem fault_DanglingSub_1_0094_ok :
    fault_DanglingSub_1_0094.ok law_G0380213 (some law_G0380213) none = true := by
  decide +kernel

def fault_DanglingSub_1_0095 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380213",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "G0380213",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "1/9" }
theorem fault_DanglingSub_1_0095_ok :
    fault_DanglingSub_1_0095.ok law_G0380213 (some law_G0380213) none = true := by
  decide +kernel

def fault_DanglingSub_1_0096 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380213",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "G0380213",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "1/10" }
theorem fault_DanglingSub_1_0096_ok :
    fault_DanglingSub_1_0096.ok law_G0380213 (some law_G0380213) none = true := by
  decide +kernel

def fault_DanglingSub_1_0097 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380213",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "G0380213",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "1/11" }
theorem fault_DanglingSub_1_0097_ok :
    fault_DanglingSub_1_0097.ok law_G0380213 (some law_G0380213) none = true := by
  decide +kernel

def fault_DanglingSub_1_0098 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380213",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "G0380213",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "1/12" }
theorem fault_DanglingSub_1_0098_ok :
    fault_DanglingSub_1_0098.ok law_G0380213 (some law_G0380213) none = true := by
  decide +kernel

def fault_DanglingSub_1_0099 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380259",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "I0030047",
    targetArt := some "6",
    evidence := .outOfRangeSub { artIdx := 6, artNo := "6" } "1/4" }
theorem fault_DanglingSub_1_0099_ok :
    fault_DanglingSub_1_0099.ok law_G0380259 (some law_I0030047) none = true := by
  decide +kernel

def fault_DanglingSub_1_0100 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0390005",
    srcArt := "33-1",
    srcLoc := some { artIdx := 34, artNo := "33-1" },
    targetLaw := some "G0390005",
    targetArt := some "33-1",
    evidence := .outOfRangeSub { artIdx := 34, artNo := "33-1" } "1/1" }
theorem fault_DanglingSub_1_0100_ok :
    fault_DanglingSub_1_0100.ok law_G0390005 (some law_G0390005) none = true := by
  decide +kernel

def fault_DanglingSub_1_0101 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0390053",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := some "G0390053",
    targetArt := some "8",
    evidence := .outOfRangeSub { artIdx := 7, artNo := "8" } "3/5" }
theorem fault_DanglingSub_1_0101_ok :
    fault_DanglingSub_1_0101.ok law_G0390053 (some law_G0390053) none = true := by
  decide +kernel

def fault_DanglingSub_1_0102 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0390077",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := some "G0390077",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "1/13" }
theorem fault_DanglingSub_1_0102_ok :
    fault_DanglingSub_1_0102.ok law_G0390077 (some law_G0390077) none = true := by
  decide +kernel

def fault_DanglingSub_1_0103 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0390085",
    srcArt := "39",
    srcLoc := some { artIdx := 40, artNo := "39" },
    targetLaw := some "G0390085",
    targetArt := some "12",
    evidence := .outOfRangeSub { artIdx := 11, artNo := "12" } "4/1" }
theorem fault_DanglingSub_1_0103_ok :
    fault_DanglingSub_1_0103.ok law_G0390085 (some law_G0390085) none = true := by
  decide +kernel

def fault_DanglingSub_1_0104 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0400019",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "G0400019",
    targetArt := some "6",
    evidence := .outOfRangeSub { artIdx := 5, artNo := "6" } "1/7" }
theorem fault_DanglingSub_1_0104_ok :
    fault_DanglingSub_1_0104.ok law_G0400019 (some law_G0400019) none = true := by
  decide +kernel

def fault_DanglingSub_1_0105 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0400019",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "G0400019",
    targetArt := some "6",
    evidence := .outOfRangeSub { artIdx := 5, artNo := "6" } "1/2" }
theorem fault_DanglingSub_1_0105_ok :
    fault_DanglingSub_1_0105.ok law_G0400019 (some law_G0400019) none = true := by
  decide +kernel

def fault_DanglingSub_1_0106 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0400022",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := some "G0400022",
    targetArt := some "10",
    evidence := .outOfRangeSub { artIdx := 9, artNo := "10" } "1/4/5" }
theorem fault_DanglingSub_1_0106_ok :
    fault_DanglingSub_1_0106.ok law_G0400022 (some law_G0400022) none = true := by
  decide +kernel

def fault_DanglingSub_1_0107 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0400028",
    srcArt := "24",
    srcLoc := some { artIdx := 23, artNo := "24" },
    targetLaw := some "G0400028",
    targetArt := some "11",
    evidence := .outOfRangeSub { artIdx := 10, artNo := "11" } "1/11" }
theorem fault_DanglingSub_1_0107_ok :
    fault_DanglingSub_1_0107.ok law_G0400028 (some law_G0400028) none = true := by
  decide +kernel

def fault_DanglingSub_1_0108 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0400055",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := some "I0020006",
    targetArt := some "44",
    evidence := .outOfRangeSub { artIdx := 44, artNo := "44" } "1/3" }
theorem fault_DanglingSub_1_0108_ok :
    fault_DanglingSub_1_0108.ok law_G0400055 (some law_I0020006) none = true := by
  decide +kernel

def fault_DanglingSub_1_0109 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0400055",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := some "I0020006",
    targetArt := some "44",
    evidence := .outOfRangeSub { artIdx := 44, artNo := "44" } "1/4" }
theorem fault_DanglingSub_1_0109_ok :
    fault_DanglingSub_1_0109.ok law_G0400055 (some law_I0020006) none = true := by
  decide +kernel

def fault_DanglingSub_1_0110 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0400072",
    srcArt := "25",
    srcLoc := some { artIdx := 38, artNo := "25" },
    targetLaw := some "G0400001",
    targetArt := some "36",
    evidence := .outOfRangeSub { artIdx := 56, artNo := "36" } "2/2" }
theorem fault_DanglingSub_1_0110_ok :
    fault_DanglingSub_1_0110.ok law_G0400072 (some law_G0400001) none = true := by
  decide +kernel

def fault_DanglingSub_1_0111 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0400092",
    srcArt := "15",
    srcLoc := some { artIdx := 15, artNo := "15" },
    targetLaw := some "G0400084",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 5, artNo := "5" } "2/1" }
theorem fault_DanglingSub_1_0111_ok :
    fault_DanglingSub_1_0111.ok law_G0400092 (some law_G0400084) none = true := by
  decide +kernel

def fault_DanglingSub_1_0112 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0400138",
    srcArt := "98",
    srcLoc := some { artIdx := 105, artNo := "98" },
    targetLaw := some "G0400138",
    targetArt := some "65",
    evidence := .outOfRangeSub { artIdx := 72, artNo := "65" } "1/2" }
theorem fault_DanglingSub_1_0112_ok :
    fault_DanglingSub_1_0112.ok law_G0400138 (some law_G0400138) none = true := by
  decide +kernel

def fault_DanglingSub_1_0113 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0400140",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := some "G0400140",
    targetArt := some "9",
    evidence := .recorded "「證券商辦理客戶委託保管及運用其款項管理辦法」第9條引用「證券商辦理客戶委託保管及運用其款項管理辦法」第9條細目 1/5（款／目），但目標條文該項中並無此款／目。" }
theorem fault_DanglingSub_1_0113_ok :
    fault_DanglingSub_1_0113.ok law_G0400140 (some law_G0400140) none = true := by
  decide +kernel

def fault_DanglingSub_1_0114 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0450015",
    srcArt := "45",
    srcLoc := some { artIdx := 44, artNo := "45" },
    targetLaw := some "G0450015",
    targetArt := some "45",
    evidence := .outOfRangeSub { artIdx := 44, artNo := "45" } "1/1" }
theorem fault_DanglingSub_1_0114_ok :
    fault_DanglingSub_1_0114.ok law_G0450015 (some law_G0450015) none = true := by
  decide +kernel

def fault_DanglingSub_1_0115 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0000167",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "H0000167",
    targetArt := some "6",
    evidence := .outOfRangeSub { artIdx := 5, artNo := "6" } "4/3" }
theorem fault_DanglingSub_1_0115_ok :
    fault_DanglingSub_1_0115.ok law_H0000167 (some law_H0000167) none = true := by
  decide +kernel

def fault_DanglingSub_1_0116 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0000167",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "H0000167",
    targetArt := some "6",
    evidence := .outOfRangeSub { artIdx := 5, artNo := "6" } "4/4" }
theorem fault_DanglingSub_1_0116_ok :
    fault_DanglingSub_1_0116.ok law_H0000167 (some law_H0000167) none = true := by
  decide +kernel

def fault_DanglingSub_1_0117 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0000167",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "H0000167",
    targetArt := some "6",
    evidence := .outOfRangeSub { artIdx := 5, artNo := "6" } "4/5" }
theorem fault_DanglingSub_1_0117_ok :
    fault_DanglingSub_1_0117.ok law_H0000167 (some law_H0000167) none = true := by
  decide +kernel

def fault_DanglingSub_1_0118 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0000167",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "H0000167",
    targetArt := some "6",
    evidence := .outOfRangeSub { artIdx := 5, artNo := "6" } "4/6" }
theorem fault_DanglingSub_1_0118_ok :
    fault_DanglingSub_1_0118.ok law_H0000167 (some law_H0000167) none = true := by
  decide +kernel

def fault_DanglingSub_1_0119 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0010003",
    srcArt := "37",
    srcLoc := some { artIdx := 36, artNo := "37" },
    targetLaw := some "H0010003",
    targetArt := some "37",
    evidence := .recorded "「教師申訴評議委員會組織及評議準則」第37條引用「教師申訴評議委員會組織及評議準則」第37條細目 1/2（款／目），但目標條文該項中並無此款／目。" }
theorem fault_DanglingSub_1_0119_ok :
    fault_DanglingSub_1_0119.ok law_H0010003 (some law_H0010003) none = true := by
  decide +kernel

def fault_DanglingSub_1_0120 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0020002",
    srcArt := "28",
    srcLoc := some { artIdx := 27, artNo := "28" },
    targetLaw := some "H0020002",
    targetArt := some "28",
    evidence := .outOfRangeSub { artIdx := 27, artNo := "28" } "1/5" }
theorem fault_DanglingSub_1_0120_ok :
    fault_DanglingSub_1_0120.ok law_H0020002 (some law_H0020002) none = true := by
  decide +kernel

def fault_DanglingSub_1_0121 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0020002",
    srcArt := "28",
    srcLoc := some { artIdx := 27, artNo := "28" },
    targetLaw := some "H0020002",
    targetArt := some "28",
    evidence := .outOfRangeSub { artIdx := 27, artNo := "28" } "1/6" }
theorem fault_DanglingSub_1_0121_ok :
    fault_DanglingSub_1_0121.ok law_H0020002 (some law_H0020002) none = true := by
  decide +kernel

def fault_DanglingSub_1_0122 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0020002",
    srcArt := "28",
    srcLoc := some { artIdx := 27, artNo := "28" },
    targetLaw := some "H0020002",
    targetArt := some "28",
    evidence := .outOfRangeSub { artIdx := 27, artNo := "28" } "1/7" }
theorem fault_DanglingSub_1_0122_ok :
    fault_DanglingSub_1_0122.ok law_H0020002 (some law_H0020002) none = true := by
  decide +kernel

def fault_DanglingSub_1_0123 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0020002",
    srcArt := "42",
    srcLoc := some { artIdx := 41, artNo := "42" },
    targetLaw := some "H0020002",
    targetArt := some "42",
    evidence := .outOfRangeSub { artIdx := 41, artNo := "42" } "1/4" }
theorem fault_DanglingSub_1_0123_ok :
    fault_DanglingSub_1_0123.ok law_H0020002 (some law_H0020002) none = true := by
  decide +kernel

def fault_DanglingSub_1_0124 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0020002",
    srcArt := "42",
    srcLoc := some { artIdx := 41, artNo := "42" },
    targetLaw := some "H0020002",
    targetArt := some "42",
    evidence := .outOfRangeSub { artIdx := 41, artNo := "42" } "1/5" }
theorem fault_DanglingSub_1_0124_ok :
    fault_DanglingSub_1_0124.ok law_H0020002 (some law_H0020002) none = true := by
  decide +kernel

def fault_DanglingSub_1_0125 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0020002",
    srcArt := "42",
    srcLoc := some { artIdx := 41, artNo := "42" },
    targetLaw := some "H0020002",
    targetArt := some "42",
    evidence := .outOfRangeSub { artIdx := 41, artNo := "42" } "1/6" }
theorem fault_DanglingSub_1_0125_ok :
    fault_DanglingSub_1_0125.ok law_H0020002 (some law_H0020002) none = true := by
  decide +kernel

def fault_DanglingSub_1_0126 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0030032",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := some "Q0010001",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "1/1" }
theorem fault_DanglingSub_1_0126_ok :
    fault_DanglingSub_1_0126.ok law_H0030032 (some law_Q0010001) none = true := by
  decide +kernel

def fault_DanglingSub_1_0127 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0030032",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := some "Q0010001",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "1/2" }
theorem fault_DanglingSub_1_0127_ok :
    fault_DanglingSub_1_0127.ok law_H0030032 (some law_Q0010001) none = true := by
  decide +kernel

def fault_DanglingSub_1_0128 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0030032",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := some "Q0010001",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "1/3" }
theorem fault_DanglingSub_1_0128_ok :
    fault_DanglingSub_1_0128.ok law_H0030032 (some law_Q0010001) none = true := by
  decide +kernel

def fault_DanglingSub_1_0129 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0030032",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := some "Q0010001",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "1/4" }
theorem fault_DanglingSub_1_0129_ok :
    fault_DanglingSub_1_0129.ok law_H0030032 (some law_Q0010001) none = true := by
  decide +kernel

def fault_DanglingSub_1_0130 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0030032",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := some "Q0010001",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 9, artNo := "5" } "1/1" }
theorem fault_DanglingSub_1_0130_ok :
    fault_DanglingSub_1_0130.ok law_H0030032 (some law_Q0010001) none = true := by
  decide +kernel

def fault_DanglingSub_1_0131 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0030032",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := some "Q0010001",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 9, artNo := "5" } "1/2" }
theorem fault_DanglingSub_1_0131_ok :
    fault_DanglingSub_1_0131.ok law_H0030032 (some law_Q0010001) none = true := by
  decide +kernel

def fault_DanglingSub_1_0132 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0030032",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := some "Q0010001",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 9, artNo := "5" } "1/3" }
theorem fault_DanglingSub_1_0132_ok :
    fault_DanglingSub_1_0132.ok law_H0030032 (some law_Q0010001) none = true := by
  decide +kernel

def fault_DanglingSub_1_0133 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0030032",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := some "Q0010001",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 9, artNo := "5" } "1/4" }
theorem fault_DanglingSub_1_0133_ok :
    fault_DanglingSub_1_0133.ok law_H0030032 (some law_Q0010001) none = true := by
  decide +kernel

def fault_DanglingSub_1_0134 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0030052",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := some "H0030052",
    targetArt := some "11",
    evidence := .outOfRangeSub { artIdx := 10, artNo := "11" } "2/2" }
theorem fault_DanglingSub_1_0134_ok :
    fault_DanglingSub_1_0134.ok law_H0030052 (some law_H0030052) none = true := by
  decide +kernel

def fault_DanglingSub_1_0135 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0030052",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := some "H0030052",
    targetArt := some "11",
    evidence := .outOfRangeSub { artIdx := 10, artNo := "11" } "2/3" }
theorem fault_DanglingSub_1_0135_ok :
    fault_DanglingSub_1_0135.ok law_H0030052 (some law_H0030052) none = true := by
  decide +kernel

def fault_DanglingSub_1_0136 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0060032",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "H0060032",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "1/1" }
theorem fault_DanglingSub_1_0136_ok :
    fault_DanglingSub_1_0136.ok law_H0060032 (some law_H0060032) none = true := by
  decide +kernel

def fault_DanglingSub_1_0137 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0060032",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "H0060032",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "1/2" }
theorem fault_DanglingSub_1_0137_ok :
    fault_DanglingSub_1_0137.ok law_H0060032 (some law_H0060032) none = true := by
  decide +kernel

def fault_DanglingSub_1_0138 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0060032",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "H0060032",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "1/3" }
theorem fault_DanglingSub_1_0138_ok :
    fault_DanglingSub_1_0138.ok law_H0060032 (some law_H0060032) none = true := by
  decide +kernel

def fault_DanglingSub_1_0139 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0060032",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "H0060032",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "1/4" }
theorem fault_DanglingSub_1_0139_ok :
    fault_DanglingSub_1_0139.ok law_H0060032 (some law_H0060032) none = true := by
  decide +kernel

def fault_DanglingSub_1_0140 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0060041",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "H0060041",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "2/2" }
theorem fault_DanglingSub_1_0140_ok :
    fault_DanglingSub_1_0140.ok law_H0060041 (some law_H0060041) none = true := by
  decide +kernel

def fault_DanglingSub_1_0141 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0060041",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "H0060041",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "3/2" }
theorem fault_DanglingSub_1_0141_ok :
    fault_DanglingSub_1_0141.ok law_H0060041 (some law_H0060041) none = true := by
  decide +kernel

def fault_DanglingSub_1_0142 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0070030",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "H0070030",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "3/1" }
theorem fault_DanglingSub_1_0142_ok :
    fault_DanglingSub_1_0142.ok law_H0070030 (some law_H0070030) none = true := by
  decide +kernel

def fault_DanglingSub_1_0143 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0070030",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "H0070030",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "3/2" }
theorem fault_DanglingSub_1_0143_ok :
    fault_DanglingSub_1_0143.ok law_H0070030 (some law_H0070030) none = true := by
  decide +kernel

def fault_DanglingSub_1_0144 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0070030",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "H0070030",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "3/3" }
theorem fault_DanglingSub_1_0144_ok :
    fault_DanglingSub_1_0144.ok law_H0070030 (some law_H0070030) none = true := by
  decide +kernel

def fault_DanglingSub_1_0145 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0070030",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "H0070030",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "3/4" }
theorem fault_DanglingSub_1_0145_ok :
    fault_DanglingSub_1_0145.ok law_H0070030 (some law_H0070030) none = true := by
  decide +kernel

def fault_DanglingSub_1_0146 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0070030",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "H0070030",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "3/5" }
theorem fault_DanglingSub_1_0146_ok :
    fault_DanglingSub_1_0146.ok law_H0070030 (some law_H0070030) none = true := by
  decide +kernel

def fault_DanglingSub_1_0147 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0070082",
    srcArt := "31",
    srcLoc := some { artIdx := 30, artNo := "31" },
    targetLaw := some "H0070082",
    targetArt := some "31",
    evidence := .outOfRangeSub { artIdx := 30, artNo := "31" } "1/3" }
theorem fault_DanglingSub_1_0147_ok :
    fault_DanglingSub_1_0147.ok law_H0070082 (some law_H0070082) none = true := by
  decide +kernel

def fault_DanglingSub_1_0148 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0070087",
    srcArt := "20",
    srcLoc := some { artIdx := 20, artNo := "20" },
    targetLaw := some "H0070087",
    targetArt := some "13",
    evidence := .outOfRangeSub { artIdx := 13, artNo := "13" } "1/5" }
theorem fault_DanglingSub_1_0148_ok :
    fault_DanglingSub_1_0148.ok law_H0070087 (some law_H0070087) none = true := by
  decide +kernel

def fault_DanglingSub_1_0149 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0070087",
    srcArt := "22",
    srcLoc := some { artIdx := 23, artNo := "22" },
    targetLaw := some "H0070087",
    targetArt := some "13",
    evidence := .outOfRangeSub { artIdx := 13, artNo := "13" } "1/5" }
theorem fault_DanglingSub_1_0149_ok :
    fault_DanglingSub_1_0149.ok law_H0070087 (some law_H0070087) none = true := by
  decide +kernel

def fault_DanglingSub_1_0150 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0080097",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := some "H0080067",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 1, artNo := "2" } "1/7" }
theorem fault_DanglingSub_1_0150_ok :
    fault_DanglingSub_1_0150.ok law_H0080097 (some law_H0080067) none = true := by
  decide +kernel

def fault_DanglingSub_1_0151 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0080107",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := some "H0080067",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 1, artNo := "2" } "1/7" }
theorem fault_DanglingSub_1_0151_ok :
    fault_DanglingSub_1_0151.ok law_H0080107 (some law_H0080067) none = true := by
  decide +kernel

def fault_DanglingSub_1_0152 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0080107",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := some "H0080067",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 1, artNo := "2" } "1/7" }
theorem fault_DanglingSub_1_0152_ok :
    fault_DanglingSub_1_0152.ok law_H0080107 (some law_H0080067) none = true := by
  decide +kernel

def fault_DanglingSub_1_0153 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0120036",
    srcArt := "23",
    srcLoc := some { artIdx := 22, artNo := "23" },
    targetLaw := some "H0060087",
    targetArt := some "13",
    evidence := .outOfRangeSub { artIdx := 15, artNo := "13" } "1/2" }
theorem fault_DanglingSub_1_0153_ok :
    fault_DanglingSub_1_0153.ok law_H0120036 (some law_H0060087) none = true := by
  decide +kernel

def fault_DanglingSub_1_0154 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0150051",
    srcArt := "108",
    srcLoc := some { artIdx := 108, artNo := "108" },
    targetLaw := some "H0150051",
    targetArt := some "108",
    evidence := .outOfRangeSub { artIdx := 108, artNo := "108" } "1/2" }
theorem fault_DanglingSub_1_0154_ok :
    fault_DanglingSub_1_0154.ok law_H0150051 (some law_H0150051) none = true := by
  decide +kernel

def fault_DanglingSub_1_0155 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0170087",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := some "H0170087",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "1/1" }
theorem fault_DanglingSub_1_0155_ok :
    fault_DanglingSub_1_0155.ok law_H0170087 (some law_H0170087) none = true := by
  decide +kernel

def fault_DanglingSub_1_0156 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0170087",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "H0170087",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "1/2" }
theorem fault_DanglingSub_1_0156_ok :
    fault_DanglingSub_1_0156.ok law_H0170087 (some law_H0170087) none = true := by
  decide +kernel

def fault_DanglingSub_1_0157 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0170087",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "H0170087",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "1/1" }
theorem fault_DanglingSub_1_0157_ok :
    fault_DanglingSub_1_0157.ok law_H0170087 (some law_H0170087) none = true := by
  decide +kernel

def fault_DanglingSub_1_0158 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0170087",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "H0170087",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "1/2" }
theorem fault_DanglingSub_1_0158_ok :
    fault_DanglingSub_1_0158.ok law_H0170087 (some law_H0170087) none = true := by
  decide +kernel

def fault_DanglingSub_1_0159 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0170116",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := some "H0170116",
    targetArt := some "9",
    evidence := .outOfRangeSub { artIdx := 8, artNo := "9" } "4/5" }
theorem fault_DanglingSub_1_0159_ok :
    fault_DanglingSub_1_0159.ok law_H0170116 (some law_H0170116) none = true := by
  decide +kernel

def fault_DanglingSub_1_0160 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0170541",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "H0170541",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "1/5" }
theorem fault_DanglingSub_1_0160_ok :
    fault_DanglingSub_1_0160.ok law_H0170541 (some law_H0170541) none = true := by
  decide +kernel

def fault_DanglingSub_1_0161 : Fault :=
  { kind := .danglingItem,
    srcLaw := "I0010099",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := some "I0020006",
    targetArt := some "9",
    evidence := .outOfRangeSub { artIdx := 8, artNo := "9" } "3/2" }
theorem fault_DanglingSub_1_0161_ok :
    fault_DanglingSub_1_0161.ok law_I0010099 (some law_I0020006) none = true := by
  decide +kernel

def fault_DanglingSub_1_0162 : Fault :=
  { kind := .danglingItem,
    srcLaw := "I0020012",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := some "I0020006",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "2/4" }
theorem fault_DanglingSub_1_0162_ok :
    fault_DanglingSub_1_0162.ok law_I0020012 (some law_I0020006) none = true := by
  decide +kernel

def fault_DanglingSub_1_0163 : Fault :=
  { kind := .danglingItem,
    srcLaw := "I0030042",
    srcArt := "16",
    srcLoc := some { artIdx := 15, artNo := "16" },
    targetLaw := some "I0030042",
    targetArt := some "16",
    evidence := .outOfRangeSub { artIdx := 15, artNo := "16" } "2/1" }
theorem fault_DanglingSub_1_0163_ok :
    fault_DanglingSub_1_0163.ok law_I0030042 (some law_I0030042) none = true := by
  decide +kernel

def fault_DanglingSub_1_0164 : Fault :=
  { kind := .danglingItem,
    srcLaw := "I0030042",
    srcArt := "16",
    srcLoc := some { artIdx := 15, artNo := "16" },
    targetLaw := some "I0030042",
    targetArt := some "16",
    evidence := .outOfRangeSub { artIdx := 15, artNo := "16" } "2/3" }
theorem fault_DanglingSub_1_0164_ok :
    fault_DanglingSub_1_0164.ok law_I0030042 (some law_I0030042) none = true := by
  decide +kernel

def fault_DanglingSub_1_0165 : Fault :=
  { kind := .danglingItem,
    srcLaw := "I0030051",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "I0030051",
    targetArt := some "6",
    evidence := .outOfRangeSub { artIdx := 5, artNo := "6" } "1/3" }
theorem fault_DanglingSub_1_0165_ok :
    fault_DanglingSub_1_0165.ok law_I0030051 (some law_I0030051) none = true := by
  decide +kernel

def fault_DanglingSub_1_0166 : Fault :=
  { kind := .danglingItem,
    srcLaw := "I0030051",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "I0030051",
    targetArt := some "6",
    evidence := .outOfRangeSub { artIdx := 5, artNo := "6" } "1/4" }
theorem fault_DanglingSub_1_0166_ok :
    fault_DanglingSub_1_0166.ok law_I0030051 (some law_I0030051) none = true := by
  decide +kernel

def fault_DanglingSub_1_0167 : Fault :=
  { kind := .danglingItem,
    srcLaw := "I0030051",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "I0030051",
    targetArt := some "6",
    evidence := .outOfRangeSub { artIdx := 5, artNo := "6" } "1/3" }
theorem fault_DanglingSub_1_0167_ok :
    fault_DanglingSub_1_0167.ok law_I0030051 (some law_I0030051) none = true := by
  decide +kernel

def fault_DanglingSub_1_0168 : Fault :=
  { kind := .danglingItem,
    srcLaw := "I0030051",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "I0030051",
    targetArt := some "6",
    evidence := .outOfRangeSub { artIdx := 5, artNo := "6" } "1/4" }
theorem fault_DanglingSub_1_0168_ok :
    fault_DanglingSub_1_0168.ok law_I0030051 (some law_I0030051) none = true := by
  decide +kernel

def fault_DanglingSub_1_0169 : Fault :=
  { kind := .danglingItem,
    srcLaw := "I0050031",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "A0030303",
    targetArt := some "6",
    evidence := .outOfRangeSub { artIdx := 5, artNo := "6" } "1/6" }
theorem fault_DanglingSub_1_0169_ok :
    fault_DanglingSub_1_0169.ok law_I0050031 (some law_A0030303) none = true := by
  decide +kernel

def fault_DanglingSub_1_0170 : Fault :=
  { kind := .danglingItem,
    srcLaw := "I0050031",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "A0030303",
    targetArt := some "6",
    evidence := .outOfRangeSub { artIdx := 5, artNo := "6" } "1/7" }
theorem fault_DanglingSub_1_0170_ok :
    fault_DanglingSub_1_0170.ok law_I0050031 (some law_A0030303) none = true := by
  decide +kernel

def fault_DanglingSub_1_0171 : Fault :=
  { kind := .danglingItem,
    srcLaw := "I0050031",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "A0030303",
    targetArt := some "6",
    evidence := .outOfRangeSub { artIdx := 5, artNo := "6" } "1/8" }
theorem fault_DanglingSub_1_0171_ok :
    fault_DanglingSub_1_0171.ok law_I0050031 (some law_A0030303) none = true := by
  decide +kernel

def fault_DanglingSub_1_0172 : Fault :=
  { kind := .danglingItem,
    srcLaw := "I0050031",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "A0030303",
    targetArt := some "6",
    evidence := .outOfRangeSub { artIdx := 5, artNo := "6" } "1/9" }
theorem fault_DanglingSub_1_0172_ok :
    fault_DanglingSub_1_0172.ok law_I0050031 (some law_A0030303) none = true := by
  decide +kernel

def fault_DanglingSub_1_0173 : Fault :=
  { kind := .danglingItem,
    srcLaw := "I0050031",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "A0030303",
    targetArt := some "6",
    evidence := .outOfRangeSub { artIdx := 5, artNo := "6" } "1/10" }
theorem fault_DanglingSub_1_0173_ok :
    fault_DanglingSub_1_0173.ok law_I0050031 (some law_A0030303) none = true := by
  decide +kernel

def fault_DanglingSub_1_0174 : Fault :=
  { kind := .danglingItem,
    srcLaw := "I0050031",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "A0030303",
    targetArt := some "6",
    evidence := .outOfRangeSub { artIdx := 5, artNo := "6" } "1/11" }
theorem fault_DanglingSub_1_0174_ok :
    fault_DanglingSub_1_0174.ok law_I0050031 (some law_A0030303) none = true := by
  decide +kernel

def fault_DanglingSub_1_0175 : Fault :=
  { kind := .danglingItem,
    srcLaw := "I0050031",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "A0030303",
    targetArt := some "6",
    evidence := .outOfRangeSub { artIdx := 5, artNo := "6" } "1/13" }
theorem fault_DanglingSub_1_0175_ok :
    fault_DanglingSub_1_0175.ok law_I0050031 (some law_A0030303) none = true := by
  decide +kernel

def fault_DanglingSub_1_0176 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0020051",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "K0040013",
    targetArt := some "83",
    evidence := .outOfRangeSub { artIdx := 105, artNo := "83" } "2/1" }
theorem fault_DanglingSub_1_0176_ok :
    fault_DanglingSub_1_0176.ok law_J0020051 (some law_K0040013) none = true := by
  decide +kernel

def fault_DanglingSub_1_0177 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0030018",
    srcArt := "179",
    srcLoc := some { artIdx := 178, artNo := "179" },
    targetLaw := some "J0030018",
    targetArt := some "179",
    evidence := .outOfRangeSub { artIdx := 178, artNo := "179" } "1/3" }
theorem fault_DanglingSub_1_0177_ok :
    fault_DanglingSub_1_0177.ok law_J0030018 (some law_J0030018) none = true := by
  decide +kernel

def fault_DanglingSub_1_0178 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0030018",
    srcArt := "248",
    srcLoc := some { artIdx := 247, artNo := "248" },
    targetLaw := some "J0030018",
    targetArt := some "248",
    evidence := .outOfRangeSub { artIdx := 247, artNo := "248" } "1/5" }
theorem fault_DanglingSub_1_0178_ok :
    fault_DanglingSub_1_0178.ok law_J0030018 (some law_J0030018) none = true := by
  decide +kernel

def fault_DanglingSub_1_0179 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0030018",
    srcArt := "613",
    srcLoc := some { artIdx := 612, artNo := "613" },
    targetLaw := some "J0030018",
    targetArt := some "613",
    evidence := .outOfRangeSub { artIdx := 612, artNo := "613" } "1/3" }
theorem fault_DanglingSub_1_0179_ok :
    fault_DanglingSub_1_0179.ok law_J0030018 (some law_J0030018) none = true := by
  decide +kernel

def fault_DanglingSub_1_0180 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0030153",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := some "J0030153",
    targetArt := some "9",
    evidence := .outOfRangeSub { artIdx := 8, artNo := "9" } "3/2/1" }
theorem fault_DanglingSub_1_0180_ok :
    fault_DanglingSub_1_0180.ok law_J0030153 (some law_J0030153) none = true := by
  decide +kernel

def fault_DanglingSub_1_0181 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0030155",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "J0030155",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "1/9" }
theorem fault_DanglingSub_1_0181_ok :
    fault_DanglingSub_1_0181.ok law_J0030155 (some law_J0030155) none = true := by
  decide +kernel

def fault_DanglingSub_1_0182 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0030155",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "J0030155",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "1/6" }
theorem fault_DanglingSub_1_0182_ok :
    fault_DanglingSub_1_0182.ok law_J0030155 (some law_J0030155) none = true := by
  decide +kernel

def fault_DanglingSub_1_0183 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0030155",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "J0030155",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "1/7" }
theorem fault_DanglingSub_1_0183_ok :
    fault_DanglingSub_1_0183.ok law_J0030155 (some law_J0030155) none = true := by
  decide +kernel

def fault_DanglingSub_1_0184 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0030155",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "J0030155",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "1/4" }
theorem fault_DanglingSub_1_0184_ok :
    fault_DanglingSub_1_0184.ok law_J0030155 (some law_J0030155) none = true := by
  decide +kernel

def fault_DanglingSub_1_0185 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0030155",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "J0030155",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "1/5" }
theorem fault_DanglingSub_1_0185_ok :
    fault_DanglingSub_1_0185.ok law_J0030155 (some law_J0030155) none = true := by
  decide +kernel

def fault_DanglingSub_1_0186 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0030155",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "J0030155",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "1/8" }
theorem fault_DanglingSub_1_0186_ok :
    fault_DanglingSub_1_0186.ok law_J0030155 (some law_J0030155) none = true := by
  decide +kernel

def fault_DanglingSub_1_0187 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0030155",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "J0030155",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "1/10" }
theorem fault_DanglingSub_1_0187_ok :
    fault_DanglingSub_1_0187.ok law_J0030155 (some law_J0030155) none = true := by
  decide +kernel

def fault_DanglingSub_1_0188 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0030155",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "J0030155",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "1/11" }
theorem fault_DanglingSub_1_0188_ok :
    fault_DanglingSub_1_0188.ok law_J0030155 (some law_J0030155) none = true := by
  decide +kernel

def fault_DanglingSub_1_0189 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0030155",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "J0030155",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "1/12" }
theorem fault_DanglingSub_1_0189_ok :
    fault_DanglingSub_1_0189.ok law_J0030155 (some law_J0030155) none = true := by
  decide +kernel

def fault_DanglingSub_1_0190 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0030155",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "J0030155",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "1/13" }
theorem fault_DanglingSub_1_0190_ok :
    fault_DanglingSub_1_0190.ok law_J0030155 (some law_J0030155) none = true := by
  decide +kernel

def fault_DanglingSub_1_0191 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0040061",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "J0040061",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "2/1" }
theorem fault_DanglingSub_1_0191_ok :
    fault_DanglingSub_1_0191.ok law_J0040061 (some law_J0040061) none = true := by
  decide +kernel

def fault_DanglingSub_1_0192 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0040061",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "J0040061",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "2/2" }
theorem fault_DanglingSub_1_0192_ok :
    fault_DanglingSub_1_0192.ok law_J0040061 (some law_J0040061) none = true := by
  decide +kernel

def fault_DanglingSub_1_0193 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0040063",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "J0040063",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "1/2" }
theorem fault_DanglingSub_1_0193_ok :
    fault_DanglingSub_1_0193.ok law_J0040063 (some law_J0040063) none = true := by
  decide +kernel

def fault_DanglingSub_1_0194 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0100026",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := some "J0100026",
    targetArt := some "9",
    evidence := .outOfRangeSub { artIdx := 8, artNo := "9" } "1/3" }
theorem fault_DanglingSub_1_0194_ok :
    fault_DanglingSub_1_0194.ok law_J0100026 (some law_J0100026) none = true := by
  decide +kernel

def fault_DanglingSub_1_0195 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0110085",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0070031",
    targetArt := some "15",
    evidence := .outOfRangeSub { artIdx := 14, artNo := "15" } "1/12" }
theorem fault_DanglingSub_1_0195_ok :
    fault_DanglingSub_1_0195.ok law_J0110085 (some law_D0070031) none = true := by
  decide +kernel

def fault_DanglingSub_1_0196 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0130009",
    srcArt := "22",
    srcLoc := some { artIdx := 21, artNo := "22" },
    targetLaw := some "J0130009",
    targetArt := some "22",
    evidence := .outOfRangeSub { artIdx := 21, artNo := "22" } "2/3" }
theorem fault_DanglingSub_1_0196_ok :
    fault_DanglingSub_1_0196.ok law_J0130009 (some law_J0130009) none = true := by
  decide +kernel

def fault_DanglingSub_1_0197 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0130041",
    srcArt := "16",
    srcLoc := some { artIdx := 15, artNo := "16" },
    targetLaw := some "J0130041",
    targetArt := some "16",
    evidence := .outOfRangeSub { artIdx := 15, artNo := "16" } "1/5" }
theorem fault_DanglingSub_1_0197_ok :
    fault_DanglingSub_1_0197.ok law_J0130041 (some law_J0130041) none = true := by
  decide +kernel

def fault_DanglingSub_1_0198 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0130063",
    srcArt := "15",
    srcLoc := some { artIdx := 14, artNo := "15" },
    targetLaw := some "J0130041",
    targetArt := some "14",
    evidence := .outOfRangeSub { artIdx := 13, artNo := "14" } "2/1" }
theorem fault_DanglingSub_1_0198_ok :
    fault_DanglingSub_1_0198.ok law_J0130063 (some law_J0130041) none = true := by
  decide +kernel

def fault_DanglingSub_1_0199 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0130063",
    srcArt := "15",
    srcLoc := some { artIdx := 14, artNo := "15" },
    targetLaw := some "J0130041",
    targetArt := some "14",
    evidence := .outOfRangeSub { artIdx := 13, artNo := "14" } "2/2" }
theorem fault_DanglingSub_1_0199_ok :
    fault_DanglingSub_1_0199.ok law_J0130063 (some law_J0130041) none = true := by
  decide +kernel

def fault_DanglingSub_1_0200 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0130080",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := some "J0130080",
    targetArt := some "8",
    evidence := .outOfRangeSub { artIdx := 7, artNo := "8" } "1/3" }
theorem fault_DanglingSub_1_0200_ok :
    fault_DanglingSub_1_0200.ok law_J0130080 (some law_J0130080) none = true := by
  decide +kernel

def fault_DanglingSub_1_0201 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0150012",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := some "J0150012",
    targetArt := some "11",
    evidence := .outOfRangeSub { artIdx := 10, artNo := "11" } "1/1" }
theorem fault_DanglingSub_1_0201_ok :
    fault_DanglingSub_1_0201.ok law_J0150012 (some law_J0150012) none = true := by
  decide +kernel

def fault_DanglingSub_1_0202 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0150012",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := some "J0150012",
    targetArt := some "11",
    evidence := .outOfRangeSub { artIdx := 10, artNo := "11" } "1/2" }
theorem fault_DanglingSub_1_0202_ok :
    fault_DanglingSub_1_0202.ok law_J0150012 (some law_J0150012) none = true := by
  decide +kernel

def fault_DanglingSub_1_0203 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0150012",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := some "J0150012",
    targetArt := some "11",
    evidence := .outOfRangeSub { artIdx := 10, artNo := "11" } "1/3" }
theorem fault_DanglingSub_1_0203_ok :
    fault_DanglingSub_1_0203.ok law_J0150012 (some law_J0150012) none = true := by
  decide +kernel

def fault_DanglingSub_1_0204 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0160020",
    srcArt := "8",
    srcLoc := some { artIdx := 8, artNo := "8" },
    targetLaw := some "J0160020",
    targetArt := some "8",
    evidence := .outOfRangeSub { artIdx := 8, artNo := "8" } "1/4" }
theorem fault_DanglingSub_1_0204_ok :
    fault_DanglingSub_1_0204.ok law_J0160020 (some law_J0160020) none = true := by
  decide +kernel

def fault_DanglingSub_1_0205 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0160020",
    srcArt := "8",
    srcLoc := some { artIdx := 8, artNo := "8" },
    targetLaw := some "J0160020",
    targetArt := some "8",
    evidence := .outOfRangeSub { artIdx := 8, artNo := "8" } "1/5" }
theorem fault_DanglingSub_1_0205_ok :
    fault_DanglingSub_1_0205.ok law_J0160020 (some law_J0160020) none = true := by
  decide +kernel

def fault_DanglingSub_1_0206 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0160020",
    srcArt := "8",
    srcLoc := some { artIdx := 8, artNo := "8" },
    targetLaw := some "J0160020",
    targetArt := some "8",
    evidence := .outOfRangeSub { artIdx := 8, artNo := "8" } "1/6" }
theorem fault_DanglingSub_1_0206_ok :
    fault_DanglingSub_1_0206.ok law_J0160020 (some law_J0160020) none = true := by
  decide +kernel

def fault_DanglingSub_1_0207 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0160047",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := some "J0160047",
    targetArt := some "10",
    evidence := .outOfRangeSub { artIdx := 9, artNo := "10" } "1/5" }
theorem fault_DanglingSub_1_0207_ok :
    fault_DanglingSub_1_0207.ok law_J0160047 (some law_J0160047) none = true := by
  decide +kernel

def fault_DanglingSub_1_0208 : Fault :=
  { kind := .danglingItem,
    srcLaw := "K0010045",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "K0010045",
    targetArt := some "9",
    evidence := .outOfRangeSub { artIdx := 8, artNo := "9" } "1/2" }
theorem fault_DanglingSub_1_0208_ok :
    fault_DanglingSub_1_0208.ok law_K0010045 (some law_K0010045) none = true := by
  decide +kernel

def fault_DanglingSub_1_0209 : Fault :=
  { kind := .danglingItem,
    srcLaw := "K0020009",
    srcArt := "5",
    srcLoc := some { artIdx := 5, artNo := "5" },
    targetLaw := some "K0020009",
    targetArt := some "4-1",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "4-1" } "1/1" }
theorem fault_DanglingSub_1_0209_ok :
    fault_DanglingSub_1_0209.ok law_K0020009 (some law_K0020009) none = true := by
  decide +kernel

def fault_DanglingSub_1_0210 : Fault :=
  { kind := .danglingItem,
    srcLaw := "K0040003",
    srcArt := "98",
    srcLoc := some { artIdx := 132, artNo := "98" },
    targetLaw := some "K0040003",
    targetArt := some "98",
    evidence := .outOfRangeSub { artIdx := 132, artNo := "98" } "2/3" }
theorem fault_DanglingSub_1_0210_ok :
    fault_DanglingSub_1_0210.ok law_K0040003 (some law_K0040003) none = true := by
  decide +kernel

def fault_DanglingSub_1_0211 : Fault :=
  { kind := .danglingItem,
    srcLaw := "K0040013",
    srcArt := "55",
    srcLoc := some { artIdx := 68, artNo := "55" },
    targetLaw := some "K0040013",
    targetArt := some "50",
    evidence := .outOfRangeSub { artIdx := 59, artNo := "50" } "6/2" }
theorem fault_DanglingSub_1_0211_ok :
    fault_DanglingSub_1_0211.ok law_K0040013 (some law_K0040013) none = true := by
  decide +kernel

def fault_DanglingSub_1_0212 : Fault :=
  { kind := .danglingItem,
    srcLaw := "K0040013",
    srcArt := "55",
    srcLoc := some { artIdx := 68, artNo := "55" },
    targetLaw := some "K0040013",
    targetArt := some "50",
    evidence := .outOfRangeSub { artIdx := 59, artNo := "50" } "6/3" }
theorem fault_DanglingSub_1_0212_ok :
    fault_DanglingSub_1_0212.ok law_K0040013 (some law_K0040013) none = true := by
  decide +kernel

def fault_DanglingSub_1_0213 : Fault :=
  { kind := .danglingItem,
    srcLaw := "K0040013",
    srcArt := "55",
    srcLoc := some { artIdx := 68, artNo := "55" },
    targetLaw := some "K0040013",
    targetArt := some "50",
    evidence := .outOfRangeSub { artIdx := 59, artNo := "50" } "6/4" }
theorem fault_DanglingSub_1_0213_ok :
    fault_DanglingSub_1_0213.ok law_K0040013 (some law_K0040013) none = true := by
  decide +kernel

def fault_DanglingSub_1_0214 : Fault :=
  { kind := .danglingItem,
    srcLaw := "K0040013",
    srcArt := "75",
    srcLoc := some { artIdx := 93, artNo := "75" },
    targetLaw := some "K0040013",
    targetArt := some "50",
    evidence := .outOfRangeSub { artIdx := 59, artNo := "50" } "6/2" }
theorem fault_DanglingSub_1_0214_ok :
    fault_DanglingSub_1_0214.ok law_K0040013 (some law_K0040013) none = true := by
  decide +kernel

def fault_DanglingSub_1_0215 : Fault :=
  { kind := .danglingItem,
    srcLaw := "K0040013",
    srcArt := "75",
    srcLoc := some { artIdx := 93, artNo := "75" },
    targetLaw := some "K0040013",
    targetArt := some "50",
    evidence := .outOfRangeSub { artIdx := 59, artNo := "50" } "6/3" }
theorem fault_DanglingSub_1_0215_ok :
    fault_DanglingSub_1_0215.ok law_K0040013 (some law_K0040013) none = true := by
  decide +kernel

def fault_DanglingSub_1_0216 : Fault :=
  { kind := .danglingItem,
    srcLaw := "K0040013",
    srcArt := "75",
    srcLoc := some { artIdx := 93, artNo := "75" },
    targetLaw := some "K0040013",
    targetArt := some "50",
    evidence := .outOfRangeSub { artIdx := 59, artNo := "50" } "6/4" }
theorem fault_DanglingSub_1_0216_ok :
    fault_DanglingSub_1_0216.ok law_K0040013 (some law_K0040013) none = true := by
  decide +kernel

def fault_DanglingSub_1_0217 : Fault :=
  { kind := .danglingItem,
    srcLaw := "K0040064",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := some "K0040064",
    targetArt := some "8",
    evidence := .outOfRangeSub { artIdx := 7, artNo := "8" } "1/2" }
theorem fault_DanglingSub_1_0217_ok :
    fault_DanglingSub_1_0217.ok law_K0040064 (some law_K0040064) none = true := by
  decide +kernel

def fault_DanglingSub_1_0218 : Fault :=
  { kind := .danglingItem,
    srcLaw := "K0050021",
    srcArt := "38",
    srcLoc := some { artIdx := 38, artNo := "38" },
    targetLaw := some "K0050021",
    targetArt := some "38",
    evidence := .outOfRangeSub { artIdx := 38, artNo := "38" } "1/5" }
theorem fault_DanglingSub_1_0218_ok :
    fault_DanglingSub_1_0218.ok law_K0050021 (some law_K0050021) none = true := by
  decide +kernel

def fault_DanglingSub_1_0219 : Fault :=
  { kind := .danglingItem,
    srcLaw := "K0050021",
    srcArt := "38",
    srcLoc := some { artIdx := 38, artNo := "38" },
    targetLaw := some "K0050021",
    targetArt := some "38",
    evidence := .outOfRangeSub { artIdx := 38, artNo := "38" } "1/6" }
theorem fault_DanglingSub_1_0219_ok :
    fault_DanglingSub_1_0219.ok law_K0050021 (some law_K0050021) none = true := by
  decide +kernel

def fault_DanglingSub_1_0220 : Fault :=
  { kind := .danglingItem,
    srcLaw := "K0050021",
    srcArt := "38",
    srcLoc := some { artIdx := 38, artNo := "38" },
    targetLaw := some "K0050021",
    targetArt := some "38",
    evidence := .outOfRangeSub { artIdx := 38, artNo := "38" } "1/7" }
theorem fault_DanglingSub_1_0220_ok :
    fault_DanglingSub_1_0220.ok law_K0050021 (some law_K0050021) none = true := by
  decide +kernel

def fault_DanglingSub_1_0221 : Fault :=
  { kind := .danglingItem,
    srcLaw := "K0050021",
    srcArt := "38",
    srcLoc := some { artIdx := 38, artNo := "38" },
    targetLaw := some "K0050021",
    targetArt := some "38",
    evidence := .outOfRangeSub { artIdx := 38, artNo := "38" } "1/9" }
theorem fault_DanglingSub_1_0221_ok :
    fault_DanglingSub_1_0221.ok law_K0050021 (some law_K0050021) none = true := by
  decide +kernel

def fault_DanglingSub_1_0222 : Fault :=
  { kind := .danglingItem,
    srcLaw := "K0050021",
    srcArt := "38",
    srcLoc := some { artIdx := 38, artNo := "38" },
    targetLaw := some "K0050021",
    targetArt := some "38",
    evidence := .outOfRangeSub { artIdx := 38, artNo := "38" } "1/10" }
theorem fault_DanglingSub_1_0222_ok :
    fault_DanglingSub_1_0222.ok law_K0050021 (some law_K0050021) none = true := by
  decide +kernel

def fault_DanglingSub_1_0223 : Fault :=
  { kind := .danglingItem,
    srcLaw := "K0050021",
    srcArt := "38",
    srcLoc := some { artIdx := 38, artNo := "38" },
    targetLaw := some "K0050021",
    targetArt := some "38",
    evidence := .outOfRangeSub { artIdx := 38, artNo := "38" } "1/11" }
theorem fault_DanglingSub_1_0223_ok :
    fault_DanglingSub_1_0223.ok law_K0050021 (some law_K0050021) none = true := by
  decide +kernel

def fault_DanglingSub_1_0224 : Fault :=
  { kind := .danglingItem,
    srcLaw := "K0050021",
    srcArt := "38",
    srcLoc := some { artIdx := 38, artNo := "38" },
    targetLaw := some "K0050021",
    targetArt := some "38",
    evidence := .outOfRangeSub { artIdx := 38, artNo := "38" } "1/8" }
theorem fault_DanglingSub_1_0224_ok :
    fault_DanglingSub_1_0224.ok law_K0050021 (some law_K0050021) none = true := by
  decide +kernel

def fault_DanglingSub_1_0225 : Fault :=
  { kind := .danglingItem,
    srcLaw := "K0060098",
    srcArt := "36",
    srcLoc := some { artIdx := 35, artNo := "36" },
    targetLaw := some "K0060098",
    targetArt := some "36",
    evidence := .outOfRangeSub { artIdx := 35, artNo := "36" } "3/1" }
theorem fault_DanglingSub_1_0225_ok :
    fault_DanglingSub_1_0225.ok law_K0060098 (some law_K0060098) none = true := by
  decide +kernel

def fault_DanglingSub_1_0226 : Fault :=
  { kind := .danglingItem,
    srcLaw := "K0060106",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := some "K0060106",
    targetArt := some "10",
    evidence := .outOfRangeSub { artIdx := 9, artNo := "10" } "3/4" }
theorem fault_DanglingSub_1_0226_ok :
    fault_DanglingSub_1_0226.ok law_K0060106 (some law_K0060106) none = true := by
  decide +kernel

def fault_DanglingSub_1_0227 : Fault :=
  { kind := .danglingItem,
    srcLaw := "K0070016",
    srcArt := "60",
    srcLoc := some { artIdx := 73, artNo := "60" },
    targetLaw := some "K0070016",
    targetArt := some "60",
    evidence := .outOfRangeSub { artIdx := 73, artNo := "60" } "1/5" }
theorem fault_DanglingSub_1_0227_ok :
    fault_DanglingSub_1_0227.ok law_K0070016 (some law_K0070016) none = true := by
  decide +kernel

def fault_DanglingSub_1_0228 : Fault :=
  { kind := .danglingItem,
    srcLaw := "K0070038",
    srcArt := "16",
    srcLoc := some { artIdx := 16, artNo := "16" },
    targetLaw := some "K0070038",
    targetArt := some "17",
    evidence := .outOfRangeSub { artIdx := 17, artNo := "17" } "1/5" }
theorem fault_DanglingSub_1_0228_ok :
    fault_DanglingSub_1_0228.ok law_K0070038 (some law_K0070038) none = true := by
  decide +kernel

def fault_DanglingSub_1_0229 : Fault :=
  { kind := .danglingItem,
    srcLaw := "K0070038",
    srcArt := "16",
    srcLoc := some { artIdx := 16, artNo := "16" },
    targetLaw := some "K0070038",
    targetArt := some "17",
    evidence := .outOfRangeSub { artIdx := 17, artNo := "17" } "1/6" }
theorem fault_DanglingSub_1_0229_ok :
    fault_DanglingSub_1_0229.ok law_K0070038 (some law_K0070038) none = true := by
  decide +kernel

def fault_DanglingSub_1_0230 : Fault :=
  { kind := .danglingItem,
    srcLaw := "K0070038",
    srcArt := "24",
    srcLoc := some { artIdx := 24, artNo := "24" },
    targetLaw := some "K0070038",
    targetArt := some "3",
    evidence := .recorded "「液化氣體船構造與設備規則」第24條引用「液化氣體船構造與設備規則」第3條細目 1/35（款／目），但目標條文該項中並無此款／目。" }
theorem fault_DanglingSub_1_0230_ok :
    fault_DanglingSub_1_0230.ok law_K0070038 (some law_K0070038) none = true := by
  decide +kernel

def fault_DanglingSub_1_0231 : Fault :=
  { kind := .danglingItem,
    srcLaw := "K0070038",
    srcArt := "77",
    srcLoc := some { artIdx := 77, artNo := "77" },
    targetLaw := some "K0070038",
    targetArt := some "3",
    evidence := .recorded "「液化氣體船構造與設備規則」第77條引用「液化氣體船構造與設備規則」第3條細目 1/35（款／目），但目標條文該項中並無此款／目。" }
theorem fault_DanglingSub_1_0231_ok :
    fault_DanglingSub_1_0231.ok law_K0070038 (some law_K0070038) none = true := by
  decide +kernel

def fault_DanglingSub_1_0232 : Fault :=
  { kind := .danglingItem,
    srcLaw := "K0070057",
    srcArt := "33",
    srcLoc := some { artIdx := 35, artNo := "33" },
    targetLaw := some "K0070057",
    targetArt := some "33",
    evidence := .outOfRangeSub { artIdx := 35, artNo := "33" } "1/5" }
theorem fault_DanglingSub_1_0232_ok :
    fault_DanglingSub_1_0232.ok law_K0070057 (some law_K0070057) none = true := by
  decide +kernel

def fault_DanglingSub_1_0233 : Fault :=
  { kind := .danglingItem,
    srcLaw := "K0080014",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "K0070028",
    targetArt := some "6",
    evidence := .outOfRangeSub { artIdx := 5, artNo := "6" } "1/6" }
theorem fault_DanglingSub_1_0233_ok :
    fault_DanglingSub_1_0233.ok law_K0080014 (some law_K0070028) none = true := by
  decide +kernel

def fault_DanglingSub_1_0234 : Fault :=
  { kind := .danglingItem,
    srcLaw := "K0090053",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "K0090053",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 1, artNo := "2" } "1/17" }
theorem fault_DanglingSub_1_0234_ok :
    fault_DanglingSub_1_0234.ok law_K0090053 (some law_K0090053) none = true := by
  decide +kernel

def fault_DanglingSub_1_0235 : Fault :=
  { kind := .danglingItem,
    srcLaw := "K0090084",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := some "J0030147",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "1/19" }
theorem fault_DanglingSub_1_0235_ok :
    fault_DanglingSub_1_0235.ok law_K0090084 (some law_J0030147) none = true := by
  decide +kernel

def fault_DanglingSub_1_0236 : Fault :=
  { kind := .danglingItem,
    srcLaw := "K0090084",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "J0030147",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "1/19" }
theorem fault_DanglingSub_1_0236_ok :
    fault_DanglingSub_1_0236.ok law_K0090084 (some law_J0030147) none = true := by
  decide +kernel

def fault_DanglingSub_1_0237 : Fault :=
  { kind := .danglingItem,
    srcLaw := "K0090084",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := some "J0030147",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "1/19" }
theorem fault_DanglingSub_1_0237_ok :
    fault_DanglingSub_1_0237.ok law_K0090084 (some law_J0030147) none = true := by
  decide +kernel

def fault_DanglingSub_1_0238 : Fault :=
  { kind := .danglingItem,
    srcLaw := "K0120007",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := some "K0120007",
    targetArt := some "11",
    evidence := .outOfRangeSub { artIdx := 10, artNo := "11" } "1/7" }
theorem fault_DanglingSub_1_0238_ok :
    fault_DanglingSub_1_0238.ok law_K0120007 (some law_K0120007) none = true := by
  decide +kernel

def fault_DanglingSub_1_0239 : Fault :=
  { kind := .danglingItem,
    srcLaw := "L0020204",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "L0020204",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "1/2" }
theorem fault_DanglingSub_1_0239_ok :
    fault_DanglingSub_1_0239.ok law_L0020204 (some law_L0020204) none = true := by
  decide +kernel

def fault_DanglingSub_1_0240 : Fault :=
  { kind := .danglingItem,
    srcLaw := "L0020208",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "L0020208",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "1/2" }
theorem fault_DanglingSub_1_0240_ok :
    fault_DanglingSub_1_0240.ok law_L0020208 (some law_L0020208) none = true := by
  decide +kernel

def fault_DanglingSub_1_0241 : Fault :=
  { kind := .danglingItem,
    srcLaw := "L0020211",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "L0020211",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "1/2" }
theorem fault_DanglingSub_1_0241_ok :
    fault_DanglingSub_1_0241.ok law_L0020211 (some law_L0020211) none = true := by
  decide +kernel

def fault_DanglingSub_1_0242 : Fault :=
  { kind := .danglingItem,
    srcLaw := "L0030031",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := some "L0030031",
    targetArt := some "7",
    evidence := .outOfRangeSub { artIdx := 6, artNo := "7" } "1/5" }
theorem fault_DanglingSub_1_0242_ok :
    fault_DanglingSub_1_0242.ok law_L0030031 (some law_L0030031) none = true := by
  decide +kernel

def fault_DanglingSub_1_0243 : Fault :=
  { kind := .danglingItem,
    srcLaw := "L0030031",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := some "L0030031",
    targetArt := some "7",
    evidence := .outOfRangeSub { artIdx := 6, artNo := "7" } "1/6" }
theorem fault_DanglingSub_1_0243_ok :
    fault_DanglingSub_1_0243.ok law_L0030031 (some law_L0030031) none = true := by
  decide +kernel

def fault_DanglingSub_1_0244 : Fault :=
  { kind := .danglingItem,
    srcLaw := "L0030031",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := some "L0030031",
    targetArt := some "7",
    evidence := .outOfRangeSub { artIdx := 6, artNo := "7" } "1/9" }
theorem fault_DanglingSub_1_0244_ok :
    fault_DanglingSub_1_0244.ok law_L0030031 (some law_L0030031) none = true := by
  decide +kernel

def fault_DanglingSub_1_0245 : Fault :=
  { kind := .danglingItem,
    srcLaw := "L0030031",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := some "L0030031",
    targetArt := some "7",
    evidence := .outOfRangeSub { artIdx := 6, artNo := "7" } "1/7" }
theorem fault_DanglingSub_1_0245_ok :
    fault_DanglingSub_1_0245.ok law_L0030031 (some law_L0030031) none = true := by
  decide +kernel

def fault_DanglingSub_1_0246 : Fault :=
  { kind := .danglingItem,
    srcLaw := "L0030031",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := some "L0030031",
    targetArt := some "7",
    evidence := .outOfRangeSub { artIdx := 6, artNo := "7" } "1/8" }
theorem fault_DanglingSub_1_0246_ok :
    fault_DanglingSub_1_0246.ok law_L0030031 (some law_L0030031) none = true := by
  decide +kernel

def fault_DanglingSub_1_0247 : Fault :=
  { kind := .danglingItem,
    srcLaw := "L0030032",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "L0030032",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "1/3" }
theorem fault_DanglingSub_1_0247_ok :
    fault_DanglingSub_1_0247.ok law_L0030032 (some law_L0030032) none = true := by
  decide +kernel

def fault_DanglingSub_1_0248 : Fault :=
  { kind := .danglingItem,
    srcLaw := "L0030057",
    srcArt := "104",
    srcLoc := some { artIdx := 123, artNo := "104" },
    targetLaw := some "L0030057",
    targetArt := some "104",
    evidence := .outOfRangeSub { artIdx := 123, artNo := "104" } "4/9" }
theorem fault_DanglingSub_1_0248_ok :
    fault_DanglingSub_1_0248.ok law_L0030057 (some law_L0030057) none = true := by
  decide +kernel

def fault_DanglingSub_1_0249 : Fault :=
  { kind := .danglingItem,
    srcLaw := "L0030079",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := some "L0030001",
    targetArt := some "80",
    evidence := .outOfRangeSub { artIdx := 113, artNo := "80" } "1/7" }
theorem fault_DanglingSub_1_0249_ok :
    fault_DanglingSub_1_0249.ok law_L0030079 (some law_L0030001) none = true := by
  decide +kernel

def fault_DanglingSub_1_0250 : Fault :=
  { kind := .danglingItem,
    srcLaw := "L0030079",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "L0030079",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 1, artNo := "2" } "1/4" }
theorem fault_DanglingSub_1_0250_ok :
    fault_DanglingSub_1_0250.ok law_L0030079 (some law_L0030079) none = true := by
  decide +kernel

end TwLaw.Generated.Faults
