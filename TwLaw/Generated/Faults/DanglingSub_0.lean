import TwLaw.Kernel.Basic
import TwLaw.Kernel.Index
import TwLaw.Kernel.Fault
import TwLaw.Generated.Laws.PrefixA_0
import TwLaw.Generated.Laws.PrefixA_1
import TwLaw.Generated.Laws.PrefixA_2
import TwLaw.Generated.Laws.PrefixA_3
import TwLaw.Generated.Laws.PrefixB_0
import TwLaw.Generated.Laws.PrefixB_1
import TwLaw.Generated.Laws.PrefixC_0
import TwLaw.Generated.Laws.PrefixC_1
import TwLaw.Generated.Laws.PrefixD_0
import TwLaw.Generated.Laws.PrefixD_1
import TwLaw.Generated.Laws.PrefixD_2
import TwLaw.Generated.Laws.PrefixD_3
import TwLaw.Generated.Laws.PrefixD_4
import TwLaw.Generated.Laws.PrefixD_5
import TwLaw.Generated.Laws.PrefixD_6
import TwLaw.Generated.Laws.PrefixF_1
import TwLaw.Generated.Laws.PrefixG_1
import TwLaw.Generated.Laws.PrefixG_2
import TwLaw.Generated.Laws.PrefixG_3
import TwLaw.Generated.Laws.PrefixH_0
import TwLaw.Generated.Laws.PrefixH_1
import TwLaw.Generated.Laws.PrefixI_0
import TwLaw.Generated.Laws.PrefixI_1
import TwLaw.Generated.Laws.PrefixJ_0
import TwLaw.Generated.Laws.PrefixJ_1
import TwLaw.Generated.Laws.PrefixJ_2
import TwLaw.Generated.Laws.PrefixJ_3
import TwLaw.Generated.Laws.PrefixJ_4
import TwLaw.Generated.Laws.PrefixK_1
import TwLaw.Generated.Laws.PrefixK_2
import TwLaw.Generated.Laws.PrefixK_3
import TwLaw.Generated.Laws.PrefixL_0
import TwLaw.Generated.Laws.PrefixL_1
import TwLaw.Generated.Laws.PrefixL_2
import TwLaw.Generated.Laws.PrefixM_1
import TwLaw.Generated.Laws.PrefixO_0
import TwLaw.Generated.Laws.PrefixP
import TwLaw.Generated.Laws.PrefixQ
import TwLaw.Generated.Laws.PrefixS_0

/-! Kernel-proved fault certificates: DanglingSub_0 (250 faults). -/

namespace TwLaw.Generated.Faults
open TwLaw.Generated.Laws

def fault_DanglingSub_0_0001 : Fault :=
  { kind := .danglingItem,
    srcLaw := "A0010100",
    srcArt := "27",
    srcLoc := some { artIdx := 27, artNo := "27" },
    targetLaw := some "A0010100",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 1, artNo := "2" } "1/4" }
theorem fault_DanglingSub_0_0001_ok :
    fault_DanglingSub_0_0001.ok law_A0010100 (some law_A0010100) none = true := by
  decide +kernel

def fault_DanglingSub_0_0002 : Fault :=
  { kind := .danglingItem,
    srcLaw := "A0010100",
    srcArt := "27",
    srcLoc := some { artIdx := 27, artNo := "27" },
    targetLaw := some "A0010100",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 1, artNo := "2" } "1/5" }
theorem fault_DanglingSub_0_0002_ok :
    fault_DanglingSub_0_0002.ok law_A0010100 (some law_A0010100) none = true := by
  decide +kernel

def fault_DanglingSub_0_0003 : Fault :=
  { kind := .danglingItem,
    srcLaw := "A0010100",
    srcArt := "27",
    srcLoc := some { artIdx := 27, artNo := "27" },
    targetLaw := some "A0010100",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 1, artNo := "2" } "1/6" }
theorem fault_DanglingSub_0_0003_ok :
    fault_DanglingSub_0_0003.ok law_A0010100 (some law_A0010100) none = true := by
  decide +kernel

def fault_DanglingSub_0_0004 : Fault :=
  { kind := .danglingItem,
    srcLaw := "A0010100",
    srcArt := "27",
    srcLoc := some { artIdx := 27, artNo := "27" },
    targetLaw := some "A0010100",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 1, artNo := "2" } "1/7" }
theorem fault_DanglingSub_0_0004_ok :
    fault_DanglingSub_0_0004.ok law_A0010100 (some law_A0010100) none = true := by
  decide +kernel

def fault_DanglingSub_0_0005 : Fault :=
  { kind := .danglingItem,
    srcLaw := "A0010100",
    srcArt := "27",
    srcLoc := some { artIdx := 27, artNo := "27" },
    targetLaw := some "A0010100",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 1, artNo := "2" } "1/8" }
theorem fault_DanglingSub_0_0005_ok :
    fault_DanglingSub_0_0005.ok law_A0010100 (some law_A0010100) none = true := by
  decide +kernel

def fault_DanglingSub_0_0006 : Fault :=
  { kind := .danglingItem,
    srcLaw := "A0010100",
    srcArt := "27",
    srcLoc := some { artIdx := 27, artNo := "27" },
    targetLaw := some "A0010100",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 1, artNo := "2" } "1/9" }
theorem fault_DanglingSub_0_0006_ok :
    fault_DanglingSub_0_0006.ok law_A0010100 (some law_A0010100) none = true := by
  decide +kernel

def fault_DanglingSub_0_0007 : Fault :=
  { kind := .danglingItem,
    srcLaw := "A0030161",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0020010",
    targetArt := some "91",
    evidence := .outOfRangeSub { artIdx := 100, artNo := "91" } "1/1" }
theorem fault_DanglingSub_0_0007_ok :
    fault_DanglingSub_0_0007.ok law_A0030161 (some law_D0020010) none = true := by
  decide +kernel

def fault_DanglingSub_0_0008 : Fault :=
  { kind := .danglingItem,
    srcLaw := "B0000001",
    srcArt := "1053",
    srcLoc := some { artIdx := 1219, artNo := "1053" },
    targetLaw := some "B0000001",
    targetArt := some "1052-1",
    evidence := .outOfRangeSub { artIdx := 1218, artNo := "1052-1" } "1/1" }
theorem fault_DanglingSub_0_0008_ok :
    fault_DanglingSub_0_0008.ok law_B0000001 (some law_B0000001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0009 : Fault :=
  { kind := .danglingItem,
    srcLaw := "B0000001",
    srcArt := "1053",
    srcLoc := some { artIdx := 1219, artNo := "1053" },
    targetLaw := some "B0000001",
    targetArt := some "1052-1",
    evidence := .outOfRangeSub { artIdx := 1218, artNo := "1052-1" } "1/2" }
theorem fault_DanglingSub_0_0009_ok :
    fault_DanglingSub_0_0009.ok law_B0000001 (some law_B0000001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0010 : Fault :=
  { kind := .danglingItem,
    srcLaw := "C0010017",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := some "A0030028",
    targetArt := some "9",
    evidence := .outOfRangeSub { artIdx := 8, artNo := "9" } "1/3" }
theorem fault_DanglingSub_0_0010_ok :
    fault_DanglingSub_0_0010.ok law_C0010017 (some law_A0030028) none = true := by
  decide +kernel

def fault_DanglingSub_0_0011 : Fault :=
  { kind := .danglingItem,
    srcLaw := "C0010018",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := some "A0030028",
    targetArt := some "9",
    evidence := .outOfRangeSub { artIdx := 8, artNo := "9" } "1/3" }
theorem fault_DanglingSub_0_0011_ok :
    fault_DanglingSub_0_0011.ok law_C0010018 (some law_A0030028) none = true := by
  decide +kernel

def fault_DanglingSub_0_0012 : Fault :=
  { kind := .danglingItem,
    srcLaw := "C0010026",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := some "A0030028",
    targetArt := some "9",
    evidence := .outOfRangeSub { artIdx := 8, artNo := "9" } "1/3" }
theorem fault_DanglingSub_0_0012_ok :
    fault_DanglingSub_0_0012.ok law_C0010026 (some law_A0030028) none = true := by
  decide +kernel

def fault_DanglingSub_0_0013 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0020010",
    srcArt := "47",
    srcLoc := some { artIdx := 48, artNo := "47" },
    targetLaw := some "D0020010",
    targetArt := some "47",
    evidence := .outOfRangeSub { artIdx := 48, artNo := "47" } "3/2" }
theorem fault_DanglingSub_0_0013_ok :
    fault_DanglingSub_0_0013.ok law_D0020010 (some law_D0020010) none = true := by
  decide +kernel

def fault_DanglingSub_0_0014 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0070008",
    srcArt := "34",
    srcLoc := some { artIdx := 33, artNo := "34" },
    targetLaw := some "D0070008",
    targetArt := some "34",
    evidence := .outOfRangeSub { artIdx := 33, artNo := "34" } "1/13" }
theorem fault_DanglingSub_0_0014_ok :
    fault_DanglingSub_0_0014.ok law_D0070008 (some law_D0070008) none = true := by
  decide +kernel

def fault_DanglingSub_0_0015 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0070105",
    srcArt := "16",
    srcLoc := some { artIdx := 15, artNo := "16" },
    targetLaw := some "D0070105",
    targetArt := some "16",
    evidence := .outOfRangeSub { artIdx := 15, artNo := "16" } "1/1" }
theorem fault_DanglingSub_0_0015_ok :
    fault_DanglingSub_0_0015.ok law_D0070105 (some law_D0070105) none = true := by
  decide +kernel

def fault_DanglingSub_0_0016 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0070105",
    srcArt := "16",
    srcLoc := some { artIdx := 15, artNo := "16" },
    targetLaw := some "D0070105",
    targetArt := some "16",
    evidence := .outOfRangeSub { artIdx := 15, artNo := "16" } "1/6" }
theorem fault_DanglingSub_0_0016_ok :
    fault_DanglingSub_0_0016.ok law_D0070105 (some law_D0070105) none = true := by
  decide +kernel

def fault_DanglingSub_0_0017 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0070110",
    srcArt := "66",
    srcLoc := some { artIdx := 65, artNo := "66" },
    targetLaw := some "D0070110",
    targetArt := some "8",
    evidence := .outOfRangeSub { artIdx := 7, artNo := "8" } "1/13" }
theorem fault_DanglingSub_0_0017_ok :
    fault_DanglingSub_0_0017.ok law_D0070110 (some law_D0070110) none = true := by
  decide +kernel

def fault_DanglingSub_0_0018 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0080132",
    srcArt := "72-1",
    srcLoc := some { artIdx := 84, artNo := "72-1" },
    targetLaw := some "D0080132",
    targetArt := some "72-1",
    evidence := .outOfRangeSub { artIdx := 84, artNo := "72-1" } "1/2" }
theorem fault_DanglingSub_0_0018_ok :
    fault_DanglingSub_0_0018.ok law_D0080132 (some law_D0080132) none = true := by
  decide +kernel

def fault_DanglingSub_0_0019 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0080226",
    srcArt := "44",
    srcLoc := some { artIdx := 43, artNo := "44" },
    targetLaw := some "D0080226",
    targetArt := some "44",
    evidence := .outOfRangeSub { artIdx := 43, artNo := "44" } "1/4" }
theorem fault_DanglingSub_0_0019_ok :
    fault_DanglingSub_0_0019.ok law_D0080226 (some law_D0080226) none = true := by
  decide +kernel

def fault_DanglingSub_0_0020 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0130001",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "D0130001",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "2/1" }
theorem fault_DanglingSub_0_0020_ok :
    fault_DanglingSub_0_0020.ok law_D0130001 (some law_D0130001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0021 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0130001",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "D0130001",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "2/2" }
theorem fault_DanglingSub_0_0021_ok :
    fault_DanglingSub_0_0021.ok law_D0130001 (some law_D0130001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0022 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0130053",
    srcArt := "17",
    srcLoc := some { artIdx := 16, artNo := "17" },
    targetLaw := some "D0130053",
    targetArt := some "17",
    evidence := .outOfRangeSub { artIdx := 16, artNo := "17" } "2/1" }
theorem fault_DanglingSub_0_0022_ok :
    fault_DanglingSub_0_0022.ok law_D0130053 (some law_D0130053) none = true := by
  decide +kernel

def fault_DanglingSub_0_0023 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0130053",
    srcArt := "17",
    srcLoc := some { artIdx := 16, artNo := "17" },
    targetLaw := some "D0130053",
    targetArt := some "17",
    evidence := .outOfRangeSub { artIdx := 16, artNo := "17" } "2/2" }
theorem fault_DanglingSub_0_0023_ok :
    fault_DanglingSub_0_0023.ok law_D0130053 (some law_D0130053) none = true := by
  decide +kernel

def fault_DanglingSub_0_0024 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0350037",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "S0020001",
    targetArt := some "17",
    evidence := .outOfRangeSub { artIdx := 18, artNo := "17" } "2/3" }
theorem fault_DanglingSub_0_0024_ok :
    fault_DanglingSub_0_0024.ok law_G0350037 (some law_S0020001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0025 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0350037",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "S0020001",
    targetArt := some "17",
    evidence := .outOfRangeSub { artIdx := 18, artNo := "17" } "2/4" }
theorem fault_DanglingSub_0_0025_ok :
    fault_DanglingSub_0_0025.ok law_G0350037 (some law_S0020001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0026 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0350037",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "S0020001",
    targetArt := some "17",
    evidence := .outOfRangeSub { artIdx := 18, artNo := "17" } "2/5" }
theorem fault_DanglingSub_0_0026_ok :
    fault_DanglingSub_0_0026.ok law_G0350037 (some law_S0020001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0027 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0350037",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "S0020001",
    targetArt := some "17",
    evidence := .outOfRangeSub { artIdx := 18, artNo := "17" } "3/1" }
theorem fault_DanglingSub_0_0027_ok :
    fault_DanglingSub_0_0027.ok law_G0350037 (some law_S0020001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0028 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0350037",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "S0020001",
    targetArt := some "17",
    evidence := .outOfRangeSub { artIdx := 18, artNo := "17" } "3/2" }
theorem fault_DanglingSub_0_0028_ok :
    fault_DanglingSub_0_0028.ok law_G0350037 (some law_S0020001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0029 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380237",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "G0380237",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "1/5" }
theorem fault_DanglingSub_0_0029_ok :
    fault_DanglingSub_0_0029.ok law_G0380237 (some law_G0380237) none = true := by
  decide +kernel

def fault_DanglingSub_0_0030 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380237",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "G0380237",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "1/6" }
theorem fault_DanglingSub_0_0030_ok :
    fault_DanglingSub_0_0030.ok law_G0380237 (some law_G0380237) none = true := by
  decide +kernel

def fault_DanglingSub_0_0031 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380237",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "G0380237",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "1/7" }
theorem fault_DanglingSub_0_0031_ok :
    fault_DanglingSub_0_0031.ok law_G0380237 (some law_G0380237) none = true := by
  decide +kernel

def fault_DanglingSub_0_0032 : Fault :=
  { kind := .danglingItem,
    srcLaw := "G0380254",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "G0380254",
    targetArt := some "5",
    evidence := .recorded "「金融科技發展與創新實驗條例」第5條引用「金融科技發展與創新實驗條例」第5條細目 1/3（款／目），但目標條文該項中並無此款／目。" }
theorem fault_DanglingSub_0_0032_ok :
    fault_DanglingSub_0_0032.ok law_G0380254 (some law_G0380254) none = true := by
  decide +kernel

def fault_DanglingSub_0_0033 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0030067",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "H0030067",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "2/3" }
theorem fault_DanglingSub_0_0033_ok :
    fault_DanglingSub_0_0033.ok law_H0030067 (some law_H0030067) none = true := by
  decide +kernel

def fault_DanglingSub_0_0034 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0030067",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "H0030067",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "2/5" }
theorem fault_DanglingSub_0_0034_ok :
    fault_DanglingSub_0_0034.ok law_H0030067 (some law_H0030067) none = true := by
  decide +kernel

def fault_DanglingSub_0_0035 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0030067",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "H0030067",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "2/6" }
theorem fault_DanglingSub_0_0035_ok :
    fault_DanglingSub_0_0035.ok law_H0030067 (some law_H0030067) none = true := by
  decide +kernel

def fault_DanglingSub_0_0036 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0050001",
    srcArt := "22",
    srcLoc := some { artIdx := 22, artNo := "22" },
    targetLaw := some "H0070053",
    targetArt := some "6",
    evidence := .outOfRangeSub { artIdx := 5, artNo := "6" } "1/2" }
theorem fault_DanglingSub_0_0036_ok :
    fault_DanglingSub_0_0036.ok law_H0050001 (some law_H0070053) none = true := by
  decide +kernel

def fault_DanglingSub_0_0037 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0070031",
    srcArt := "25",
    srcLoc := some { artIdx := 24, artNo := "25" },
    targetLaw := some "H0070031",
    targetArt := some "12",
    evidence := .outOfRangeSub { artIdx := 11, artNo := "12" } "1/8" }
theorem fault_DanglingSub_0_0037_ok :
    fault_DanglingSub_0_0037.ok law_H0070031 (some law_H0070031) none = true := by
  decide +kernel

def fault_DanglingSub_0_0038 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0070031",
    srcArt := "25",
    srcLoc := some { artIdx := 24, artNo := "25" },
    targetLaw := some "H0070031",
    targetArt := some "12",
    evidence := .outOfRangeSub { artIdx := 11, artNo := "12" } "1/9" }
theorem fault_DanglingSub_0_0038_ok :
    fault_DanglingSub_0_0038.ok law_H0070031 (some law_H0070031) none = true := by
  decide +kernel

def fault_DanglingSub_0_0039 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0070031",
    srcArt := "25",
    srcLoc := some { artIdx := 24, artNo := "25" },
    targetLaw := some "H0070031",
    targetArt := some "12",
    evidence := .outOfRangeSub { artIdx := 11, artNo := "12" } "1/10" }
theorem fault_DanglingSub_0_0039_ok :
    fault_DanglingSub_0_0039.ok law_H0070031 (some law_H0070031) none = true := by
  decide +kernel

def fault_DanglingSub_0_0040 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0070031",
    srcArt := "25",
    srcLoc := some { artIdx := 24, artNo := "25" },
    targetLaw := some "H0070031",
    targetArt := some "12",
    evidence := .outOfRangeSub { artIdx := 11, artNo := "12" } "1/11" }
theorem fault_DanglingSub_0_0040_ok :
    fault_DanglingSub_0_0040.ok law_H0070031 (some law_H0070031) none = true := by
  decide +kernel

def fault_DanglingSub_0_0041 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0070031",
    srcArt := "25",
    srcLoc := some { artIdx := 24, artNo := "25" },
    targetLaw := some "H0070031",
    targetArt := some "12",
    evidence := .outOfRangeSub { artIdx := 11, artNo := "12" } "1/12" }
theorem fault_DanglingSub_0_0041_ok :
    fault_DanglingSub_0_0041.ok law_H0070031 (some law_H0070031) none = true := by
  decide +kernel

def fault_DanglingSub_0_0042 : Fault :=
  { kind := .danglingItem,
    srcLaw := "H0080067",
    srcArt := "43",
    srcLoc := some { artIdx := 42, artNo := "43" },
    targetLaw := some "H0080067",
    targetArt := some "43",
    evidence := .outOfRangeSub { artIdx := 42, artNo := "43" } "1/3" }
theorem fault_DanglingSub_0_0042_ok :
    fault_DanglingSub_0_0042.ok law_H0080067 (some law_H0080067) none = true := by
  decide +kernel

def fault_DanglingSub_0_0043 : Fault :=
  { kind := .danglingItem,
    srcLaw := "I0020006",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := some "I0020006",
    targetArt := some "9",
    evidence := .outOfRangeSub { artIdx := 8, artNo := "9" } "1/5" }
theorem fault_DanglingSub_0_0043_ok :
    fault_DanglingSub_0_0043.ok law_I0020006 (some law_I0020006) none = true := by
  decide +kernel

def fault_DanglingSub_0_0044 : Fault :=
  { kind := .danglingItem,
    srcLaw := "I0020006",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := some "I0020006",
    targetArt := some "9",
    evidence := .outOfRangeSub { artIdx := 8, artNo := "9" } "1/6" }
theorem fault_DanglingSub_0_0044_ok :
    fault_DanglingSub_0_0044.ok law_I0020006 (some law_I0020006) none = true := by
  decide +kernel

def fault_DanglingSub_0_0045 : Fault :=
  { kind := .danglingItem,
    srcLaw := "I0020006",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := some "I0020006",
    targetArt := some "9",
    evidence := .outOfRangeSub { artIdx := 8, artNo := "9" } "1/7" }
theorem fault_DanglingSub_0_0045_ok :
    fault_DanglingSub_0_0045.ok law_I0020006 (some law_I0020006) none = true := by
  decide +kernel

def fault_DanglingSub_0_0046 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0000020",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "J0000020",
    targetArt := some "8",
    evidence := .outOfRangeSub { artIdx := 7, artNo := "8" } "1/9" }
theorem fault_DanglingSub_0_0046_ok :
    fault_DanglingSub_0_0046.ok law_J0000020 (some law_J0000020) none = true := by
  decide +kernel

def fault_DanglingSub_0_0047 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0000020",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "J0000020",
    targetArt := some "8",
    evidence := .outOfRangeSub { artIdx := 7, artNo := "8" } "1/10" }
theorem fault_DanglingSub_0_0047_ok :
    fault_DanglingSub_0_0047.ok law_J0000020 (some law_J0000020) none = true := by
  decide +kernel

def fault_DanglingSub_0_0048 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0000020",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "J0000020",
    targetArt := some "8",
    evidence := .outOfRangeSub { artIdx := 7, artNo := "8" } "1/11" }
theorem fault_DanglingSub_0_0048_ok :
    fault_DanglingSub_0_0048.ok law_J0000020 (some law_J0000020) none = true := by
  decide +kernel

def fault_DanglingSub_0_0049 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0000020",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "J0000020",
    targetArt := some "8",
    evidence := .outOfRangeSub { artIdx := 7, artNo := "8" } "1/12" }
theorem fault_DanglingSub_0_0049_ok :
    fault_DanglingSub_0_0049.ok law_J0000020 (some law_J0000020) none = true := by
  decide +kernel

def fault_DanglingSub_0_0050 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0000020",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "J0000020",
    targetArt := some "8",
    evidence := .outOfRangeSub { artIdx := 7, artNo := "8" } "1/13" }
theorem fault_DanglingSub_0_0050_ok :
    fault_DanglingSub_0_0050.ok law_J0000020 (some law_J0000020) none = true := by
  decide +kernel

def fault_DanglingSub_0_0051 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0000020",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "J0000020",
    targetArt := some "8",
    evidence := .outOfRangeSub { artIdx := 7, artNo := "8" } "1/14" }
theorem fault_DanglingSub_0_0051_ok :
    fault_DanglingSub_0_0051.ok law_J0000020 (some law_J0000020) none = true := by
  decide +kernel

def fault_DanglingSub_0_0052 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0000020",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "J0000020",
    targetArt := some "8",
    evidence := .outOfRangeSub { artIdx := 7, artNo := "8" } "1/15" }
theorem fault_DanglingSub_0_0052_ok :
    fault_DanglingSub_0_0052.ok law_J0000020 (some law_J0000020) none = true := by
  decide +kernel

def fault_DanglingSub_0_0053 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0000020",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "J0000020",
    targetArt := some "8",
    evidence := .outOfRangeSub { artIdx := 7, artNo := "8" } "1/16" }
theorem fault_DanglingSub_0_0053_ok :
    fault_DanglingSub_0_0053.ok law_J0000020 (some law_J0000020) none = true := by
  decide +kernel

def fault_DanglingSub_0_0054 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0000020",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "J0000020",
    targetArt := some "8",
    evidence := .outOfRangeSub { artIdx := 7, artNo := "8" } "1/17" }
theorem fault_DanglingSub_0_0054_ok :
    fault_DanglingSub_0_0054.ok law_J0000020 (some law_J0000020) none = true := by
  decide +kernel

def fault_DanglingSub_0_0055 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0000020",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "J0000020",
    targetArt := some "8",
    evidence := .outOfRangeSub { artIdx := 7, artNo := "8" } "1/18" }
theorem fault_DanglingSub_0_0055_ok :
    fault_DanglingSub_0_0055.ok law_J0000020 (some law_J0000020) none = true := by
  decide +kernel

def fault_DanglingSub_0_0056 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0040002",
    srcArt := "16",
    srcLoc := some { artIdx := 15, artNo := "16" },
    targetLaw := some "K0070004",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 1, artNo := "2" } "1/3" }
theorem fault_DanglingSub_0_0056_ok :
    fault_DanglingSub_0_0056.ok law_J0040002 (some law_K0070004) none = true := by
  decide +kernel

def fault_DanglingSub_0_0057 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0040002",
    srcArt := "16",
    srcLoc := some { artIdx := 15, artNo := "16" },
    targetLaw := some "K0070004",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 1, artNo := "2" } "1/4" }
theorem fault_DanglingSub_0_0057_ok :
    fault_DanglingSub_0_0057.ok law_J0040002 (some law_K0070004) none = true := by
  decide +kernel

def fault_DanglingSub_0_0058 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0040046",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "J0040046",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "1/3" }
theorem fault_DanglingSub_0_0058_ok :
    fault_DanglingSub_0_0058.ok law_J0040046 (some law_J0040046) none = true := by
  decide +kernel

def fault_DanglingSub_0_0059 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0040046",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "J0040046",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "1/4" }
theorem fault_DanglingSub_0_0059_ok :
    fault_DanglingSub_0_0059.ok law_J0040046 (some law_J0040046) none = true := by
  decide +kernel

def fault_DanglingSub_0_0060 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0040046",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "J0040046",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "1/5" }
theorem fault_DanglingSub_0_0060_ok :
    fault_DanglingSub_0_0060.ok law_J0040046 (some law_J0040046) none = true := by
  decide +kernel

def fault_DanglingSub_0_0061 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0040046",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "J0040046",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "1/6" }
theorem fault_DanglingSub_0_0061_ok :
    fault_DanglingSub_0_0061.ok law_J0040046 (some law_J0040046) none = true := by
  decide +kernel

def fault_DanglingSub_0_0062 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0040046",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "J0040046",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "1/7" }
theorem fault_DanglingSub_0_0062_ok :
    fault_DanglingSub_0_0062.ok law_J0040046 (some law_J0040046) none = true := by
  decide +kernel

def fault_DanglingSub_0_0063 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0040046",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "J0040046",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "1/8" }
theorem fault_DanglingSub_0_0063_ok :
    fault_DanglingSub_0_0063.ok law_J0040046 (some law_J0040046) none = true := by
  decide +kernel

def fault_DanglingSub_0_0064 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0040046",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "J0040046",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "1/9" }
theorem fault_DanglingSub_0_0064_ok :
    fault_DanglingSub_0_0064.ok law_J0040046 (some law_J0040046) none = true := by
  decide +kernel

def fault_DanglingSub_0_0065 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0070007",
    srcArt := "151",
    srcLoc := some { artIdx := 155, artNo := "151" },
    targetLaw := some "J0070007",
    targetArt := some "22",
    evidence := .outOfRangeSub { artIdx := 21, artNo := "22" } "3/2" }
theorem fault_DanglingSub_0_0065_ok :
    fault_DanglingSub_0_0065.ok law_J0070007 (some law_J0070007) none = true := by
  decide +kernel

def fault_DanglingSub_0_0066 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0070007",
    srcArt := "151",
    srcLoc := some { artIdx := 155, artNo := "151" },
    targetLaw := some "J0070007",
    targetArt := some "122",
    evidence := .outOfRangeSub { artIdx := 126, artNo := "122" } "3/1" }
theorem fault_DanglingSub_0_0066_ok :
    fault_DanglingSub_0_0066.ok law_J0070007 (some law_J0070007) none = true := by
  decide +kernel

def fault_DanglingSub_0_0067 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0070007",
    srcArt := "155",
    srcLoc := some { artIdx := 159, artNo := "155" },
    targetLaw := some "J0070007",
    targetArt := some "66",
    evidence := .outOfRangeSub { artIdx := 66, artNo := "66" } "1/3" }
theorem fault_DanglingSub_0_0067_ok :
    fault_DanglingSub_0_0067.ok law_J0070007 (some law_J0070007) none = true := by
  decide +kernel

def fault_DanglingSub_0_0068 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0070019",
    srcArt := "5",
    srcLoc := some { artIdx := 5, artNo := "5" },
    targetLaw := some "J0070019",
    targetArt := some "4-1",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "4-1" } "1/2" }
theorem fault_DanglingSub_0_0068_ok :
    fault_DanglingSub_0_0068.ok law_J0070019 (some law_J0070019) none = true := by
  decide +kernel

def fault_DanglingSub_0_0069 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0070019",
    srcArt := "5",
    srcLoc := some { artIdx := 5, artNo := "5" },
    targetLaw := some "J0070019",
    targetArt := some "4-1",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "4-1" } "1/3" }
theorem fault_DanglingSub_0_0069_ok :
    fault_DanglingSub_0_0069.ok law_J0070019 (some law_J0070019) none = true := by
  decide +kernel

def fault_DanglingSub_0_0070 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0070019",
    srcArt := "5",
    srcLoc := some { artIdx := 5, artNo := "5" },
    targetLaw := some "J0070019",
    targetArt := some "4-1",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "4-1" } "1/4" }
theorem fault_DanglingSub_0_0070_ok :
    fault_DanglingSub_0_0070.ok law_J0070019 (some law_J0070019) none = true := by
  decide +kernel

def fault_DanglingSub_0_0071 : Fault :=
  { kind := .danglingItem,
    srcLaw := "J0070019",
    srcArt := "5",
    srcLoc := some { artIdx := 5, artNo := "5" },
    targetLaw := some "J0070019",
    targetArt := some "4-1",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "4-1" } "1/5" }
theorem fault_DanglingSub_0_0071_ok :
    fault_DanglingSub_0_0071.ok law_J0070019 (some law_J0070019) none = true := by
  decide +kernel

def fault_DanglingSub_0_0072 : Fault :=
  { kind := .danglingItem,
    srcLaw := "L0060001",
    srcArt := "56",
    srcLoc := some { artIdx := 55, artNo := "56" },
    targetLaw := some "L0060001",
    targetArt := some "56",
    evidence := .outOfRangeSub { artIdx := 55, artNo := "56" } "1/4" }
theorem fault_DanglingSub_0_0072_ok :
    fault_DanglingSub_0_0072.ok law_L0060001 (some law_L0060001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0073 : Fault :=
  { kind := .danglingItem,
    srcLaw := "L0060001",
    srcArt := "56",
    srcLoc := some { artIdx := 55, artNo := "56" },
    targetLaw := some "L0060001",
    targetArt := some "56",
    evidence := .outOfRangeSub { artIdx := 55, artNo := "56" } "1/5" }
theorem fault_DanglingSub_0_0073_ok :
    fault_DanglingSub_0_0073.ok law_L0060001 (some law_L0060001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0074 : Fault :=
  { kind := .danglingItem,
    srcLaw := "M0090015",
    srcArt := "5",
    srcLoc := some { artIdx := 5, artNo := "5" },
    targetLaw := some "M0090016",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 1, artNo := "2" } "1/2" }
theorem fault_DanglingSub_0_0074_ok :
    fault_DanglingSub_0_0074.ok law_M0090015 (some law_M0090016) none = true := by
  decide +kernel

def fault_DanglingSub_0_0075 : Fault :=
  { kind := .danglingItem,
    srcLaw := "M0090015",
    srcArt := "5",
    srcLoc := some { artIdx := 5, artNo := "5" },
    targetLaw := some "M0090016",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 1, artNo := "2" } "1/3" }
theorem fault_DanglingSub_0_0075_ok :
    fault_DanglingSub_0_0075.ok law_M0090015 (some law_M0090016) none = true := by
  decide +kernel

def fault_DanglingSub_0_0076 : Fault :=
  { kind := .danglingItem,
    srcLaw := "M0090015",
    srcArt := "5",
    srcLoc := some { artIdx := 5, artNo := "5" },
    targetLaw := some "M0090016",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 1, artNo := "2" } "1/4" }
theorem fault_DanglingSub_0_0076_ok :
    fault_DanglingSub_0_0076.ok law_M0090015 (some law_M0090016) none = true := by
  decide +kernel

def fault_DanglingSub_0_0077 : Fault :=
  { kind := .danglingItem,
    srcLaw := "M0130015",
    srcArt := "40-1",
    srcLoc := some { artIdx := 55, artNo := "40-1" },
    targetLaw := some "M0130015",
    targetArt := some "40-1",
    evidence := .outOfRangeSub { artIdx := 55, artNo := "40-1" } "1/4" }
theorem fault_DanglingSub_0_0077_ok :
    fault_DanglingSub_0_0077.ok law_M0130015 (some law_M0130015) none = true := by
  decide +kernel

def fault_DanglingSub_0_0078 : Fault :=
  { kind := .danglingItem,
    srcLaw := "P0050008",
    srcArt := "56",
    srcLoc := some { artIdx := 55, artNo := "56" },
    targetLaw := some "P0050008",
    targetArt := some "70",
    evidence := .outOfRangeSub { artIdx := 69, artNo := "70" } "1/5" }
theorem fault_DanglingSub_0_0078_ok :
    fault_DanglingSub_0_0078.ok law_P0050008 (some law_P0050008) none = true := by
  decide +kernel

def fault_DanglingSub_0_0079 : Fault :=
  { kind := .danglingItem,
    srcLaw := "S0020007",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "S0020007",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "2/1" }
theorem fault_DanglingSub_0_0079_ok :
    fault_DanglingSub_0_0079.ok law_S0020007 (some law_S0020007) none = true := by
  decide +kernel

def fault_DanglingSub_0_0080 : Fault :=
  { kind := .danglingItem,
    srcLaw := "S0020007",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "S0020007",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "2/2" }
theorem fault_DanglingSub_0_0080_ok :
    fault_DanglingSub_0_0080.ok law_S0020007 (some law_S0020007) none = true := by
  decide +kernel

def fault_DanglingSub_0_0081 : Fault :=
  { kind := .danglingItem,
    srcLaw := "S0020007",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "S0020007",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "2/4" }
theorem fault_DanglingSub_0_0081_ok :
    fault_DanglingSub_0_0081.ok law_S0020007 (some law_S0020007) none = true := by
  decide +kernel

def fault_DanglingSub_0_0082 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "A0010001",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0000002",
    targetArt := some "1",
    evidence := .outOfRangeSub { artIdx := 0, artNo := "1" } "4" }
theorem fault_DanglingSub_0_0082_ok :
    fault_DanglingSub_0_0082.ok law_A0010001 (some law_A0000002) none = true := by
  decide +kernel

def fault_DanglingSub_0_0083 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "A0030161",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0020010",
    targetArt := some "89",
    evidence := .outOfRangeSub { artIdx := 98, artNo := "89" } "2" }
theorem fault_DanglingSub_0_0083_ok :
    fault_DanglingSub_0_0083.ok law_A0030161 (some law_D0020010) none = true := by
  decide +kernel

def fault_DanglingSub_0_0084 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "A0030161",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "C0000013",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "7" }
theorem fault_DanglingSub_0_0084_ok :
    fault_DanglingSub_0_0084.ok law_A0030161 (some law_C0000013) none = true := by
  decide +kernel

def fault_DanglingSub_0_0085 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "A0030161",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "C0000013",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "8" }
theorem fault_DanglingSub_0_0085_ok :
    fault_DanglingSub_0_0085.ok law_A0030161 (some law_C0000013) none = true := by
  decide +kernel

def fault_DanglingSub_0_0086 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "C0000002",
    srcArt := "5",
    srcLoc := some { artIdx := 8, artNo := "5" },
    targetLaw := some "C0000001",
    targetArt := some "63",
    evidence := .outOfRangeSub { artIdx := 70, artNo := "63" } "2" }
theorem fault_DanglingSub_0_0086_ok :
    fault_DanglingSub_0_0086.ok law_C0000002 (some law_C0000001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0087 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "C0010011",
    srcArt := "80",
    srcLoc := some { artIdx := 108, artNo := "80" },
    targetLaw := some "I0040001",
    targetArt := some "39",
    evidence := .outOfRangeSub { artIdx := 38, artNo := "39" } "2" }
theorem fault_DanglingSub_0_0087_ok :
    fault_DanglingSub_0_0087.ok law_C0010011 (some law_I0040001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0088 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "C0010026",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "D0020010",
    targetArt := some "89",
    evidence := .outOfRangeSub { artIdx := 98, artNo := "89" } "2" }
theorem fault_DanglingSub_0_0088_ok :
    fault_DanglingSub_0_0088.ok law_C0010026 (some law_D0020010) none = true := by
  decide +kernel

def fault_DanglingSub_0_0089 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "C0010026",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "G0380131",
    targetArt := some "9",
    evidence := .outOfRangeSub { artIdx := 8, artNo := "9" } "3" }
theorem fault_DanglingSub_0_0089_ok :
    fault_DanglingSub_0_0089.ok law_C0010026 (some law_G0380131) none = true := by
  decide +kernel

def fault_DanglingSub_0_0090 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "C0010026",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "G0380131",
    targetArt := some "24",
    evidence := .outOfRangeSub { artIdx := 23, artNo := "24" } "3" }
theorem fault_DanglingSub_0_0090_ok :
    fault_DanglingSub_0_0090.ok law_C0010026 (some law_G0380131) none = true := by
  decide +kernel

def fault_DanglingSub_0_0091 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "C0010026",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "G0380131",
    targetArt := some "27",
    evidence := .outOfRangeSub { artIdx := 26, artNo := "27" } "5" }
theorem fault_DanglingSub_0_0091_ok :
    fault_DanglingSub_0_0091.ok law_C0010026 (some law_G0380131) none = true := by
  decide +kernel

def fault_DanglingSub_0_0092 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "D0020049",
    srcArt := "35",
    srcLoc := some { artIdx := 34, artNo := "35" },
    targetLaw := some "D0020053",
    targetArt := some "40",
    evidence := .outOfRangeSub { artIdx := 41, artNo := "40" } "2" }
theorem fault_DanglingSub_0_0092_ok :
    fault_DanglingSub_0_0092.ok law_D0020049 (some law_D0020053) none = true := by
  decide +kernel

def fault_DanglingSub_0_0093 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "D0020049",
    srcArt := "35",
    srcLoc := some { artIdx := 34, artNo := "35" },
    targetLaw := some "D0020053",
    targetArt := some "40",
    evidence := .outOfRangeSub { artIdx := 41, artNo := "40" } "3" }
theorem fault_DanglingSub_0_0093_ok :
    fault_DanglingSub_0_0093.ok law_D0020049 (some law_D0020053) none = true := by
  decide +kernel

def fault_DanglingSub_0_0094 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "D0020049",
    srcArt := "35",
    srcLoc := some { artIdx := 34, artNo := "35" },
    targetLaw := some "D0020053",
    targetArt := some "40",
    evidence := .outOfRangeSub { artIdx := 41, artNo := "40" } "4" }
theorem fault_DanglingSub_0_0094_ok :
    fault_DanglingSub_0_0094.ok law_D0020049 (some law_D0020053) none = true := by
  decide +kernel

def fault_DanglingSub_0_0095 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "D0030006",
    srcArt := "83",
    srcLoc := some { artIdx := 89, artNo := "83" },
    targetLaw := some "D0030006",
    targetArt := some "48",
    evidence := .outOfRangeSub { artIdx := 50, artNo := "48" } "4" }
theorem fault_DanglingSub_0_0095_ok :
    fault_DanglingSub_0_0095.ok law_D0030006 (some law_D0030006) none = true := by
  decide +kernel

def fault_DanglingSub_0_0096 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "D0080186",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "C0000001",
    targetArt := some "183",
    evidence := .outOfRangeSub { artIdx := 201, artNo := "183" } "4" }
theorem fault_DanglingSub_0_0096_ok :
    fault_DanglingSub_0_0096.ok law_D0080186 (some law_C0000001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0097 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "D0080186",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "C0000001",
    targetArt := some "184",
    evidence := .outOfRangeSub { artIdx := 202, artNo := "184" } "5" }
theorem fault_DanglingSub_0_0097_ok :
    fault_DanglingSub_0_0097.ok law_D0080186 (some law_C0000001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0098 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "D0080186",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "C0000001",
    targetArt := some "189",
    evidence := .outOfRangeSub { artIdx := 215, artNo := "189" } "5" }
theorem fault_DanglingSub_0_0098_ok :
    fault_DanglingSub_0_0098.ok law_D0080186 (some law_C0000001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0099 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "F0120002",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := some "F0120002",
    targetArt := some "6",
    evidence := .outOfRangeSub { artIdx := 5, artNo := "6" } "3" }
theorem fault_DanglingSub_0_0099_ok :
    fault_DanglingSub_0_0099.ok law_F0120002 (some law_F0120002) none = true := by
  decide +kernel

def fault_DanglingSub_0_0100 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0380112",
    srcArt := "24",
    srcLoc := some { artIdx := 23, artNo := "24" },
    targetLaw := some "J0080001",
    targetArt := some "156",
    evidence := .outOfRangeSub { artIdx := 163, artNo := "156" } "6" }
theorem fault_DanglingSub_0_0100_ok :
    fault_DanglingSub_0_0100.ok law_G0380112 (some law_J0080001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0101 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0380112",
    srcArt := "24",
    srcLoc := some { artIdx := 23, artNo := "24" },
    targetLaw := some "J0080001",
    targetArt := some "163",
    evidence := .outOfRangeSub { artIdx := 178, artNo := "163" } "2" }
theorem fault_DanglingSub_0_0101_ok :
    fault_DanglingSub_0_0101.ok law_G0380112 (some law_J0080001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0102 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0380112",
    srcArt := "26",
    srcLoc := some { artIdx := 25, artNo := "26" },
    targetLaw := some "J0080001",
    targetArt := some "156",
    evidence := .outOfRangeSub { artIdx := 163, artNo := "156" } "6" }
theorem fault_DanglingSub_0_0102_ok :
    fault_DanglingSub_0_0102.ok law_G0380112 (some law_J0080001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0103 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0380112",
    srcArt := "26",
    srcLoc := some { artIdx := 25, artNo := "26" },
    targetLaw := some "J0080001",
    targetArt := some "163",
    evidence := .outOfRangeSub { artIdx := 178, artNo := "163" } "2" }
theorem fault_DanglingSub_0_0103_ok :
    fault_DanglingSub_0_0103.ok law_G0380112 (some law_J0080001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0104 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0380117",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "G0380039",
    targetArt := some "17",
    evidence := .outOfRangeSub { artIdx := 16, artNo := "17" } "2" }
theorem fault_DanglingSub_0_0104_ok :
    fault_DanglingSub_0_0104.ok law_G0380117 (some law_G0380039) none = true := by
  decide +kernel

def fault_DanglingSub_0_0105 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0380122",
    srcArt := "61",
    srcLoc := some { artIdx := 60, artNo := "61" },
    targetLaw := some "G0380122",
    targetArt := some "61",
    evidence := .outOfRangeSub { artIdx := 60, artNo := "61" } "2" }
theorem fault_DanglingSub_0_0105_ok :
    fault_DanglingSub_0_0105.ok law_G0380122 (some law_G0380122) none = true := by
  decide +kernel

def fault_DanglingSub_0_0106 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0380122",
    srcArt := "61",
    srcLoc := some { artIdx := 60, artNo := "61" },
    targetLaw := some "G0380122",
    targetArt := some "61",
    evidence := .outOfRangeSub { artIdx := 60, artNo := "61" } "3" }
theorem fault_DanglingSub_0_0106_ok :
    fault_DanglingSub_0_0106.ok law_G0380122 (some law_G0380122) none = true := by
  decide +kernel

def fault_DanglingSub_0_0107 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0380122",
    srcArt := "61",
    srcLoc := some { artIdx := 60, artNo := "61" },
    targetLaw := some "G0380122",
    targetArt := some "61",
    evidence := .outOfRangeSub { artIdx := 60, artNo := "61" } "4" }
theorem fault_DanglingSub_0_0107_ok :
    fault_DanglingSub_0_0107.ok law_G0380122 (some law_G0380122) none = true := by
  decide +kernel

def fault_DanglingSub_0_0108 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0380122",
    srcArt := "61",
    srcLoc := some { artIdx := 60, artNo := "61" },
    targetLaw := some "G0380122",
    targetArt := some "61",
    evidence := .outOfRangeSub { artIdx := 60, artNo := "61" } "5" }
theorem fault_DanglingSub_0_0108_ok :
    fault_DanglingSub_0_0108.ok law_G0380122 (some law_G0380122) none = true := by
  decide +kernel

def fault_DanglingSub_0_0109 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0380122",
    srcArt := "61",
    srcLoc := some { artIdx := 60, artNo := "61" },
    targetLaw := some "G0380122",
    targetArt := some "61",
    evidence := .outOfRangeSub { artIdx := 60, artNo := "61" } "6" }
theorem fault_DanglingSub_0_0109_ok :
    fault_DanglingSub_0_0109.ok law_G0380122 (some law_G0380122) none = true := by
  decide +kernel

def fault_DanglingSub_0_0110 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0380122",
    srcArt := "61",
    srcLoc := some { artIdx := 60, artNo := "61" },
    targetLaw := some "G0380122",
    targetArt := some "61",
    evidence := .outOfRangeSub { artIdx := 60, artNo := "61" } "7" }
theorem fault_DanglingSub_0_0110_ok :
    fault_DanglingSub_0_0110.ok law_G0380122 (some law_G0380122) none = true := by
  decide +kernel

def fault_DanglingSub_0_0111 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0400001",
    srcArt := "28-3",
    srcLoc := some { artIdx := 47, artNo := "28-3" },
    targetLaw := some "J0080001",
    targetArt := some "156",
    evidence := .outOfRangeSub { artIdx := 163, artNo := "156" } "7" }
theorem fault_DanglingSub_0_0111_ok :
    fault_DanglingSub_0_0111.ok law_G0400001 (some law_J0080001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0112 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "H0030067",
    srcArt := "21",
    srcLoc := some { artIdx := 20, artNo := "21" },
    targetLaw := some "H0030067",
    targetArt := some "20",
    evidence := .outOfRangeSub { artIdx := 19, artNo := "20" } "2" }
theorem fault_DanglingSub_0_0112_ok :
    fault_DanglingSub_0_0112.ok law_H0030067 (some law_H0030067) none = true := by
  decide +kernel

def fault_DanglingSub_0_0113 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "H0030067",
    srcArt := "21",
    srcLoc := some { artIdx := 20, artNo := "21" },
    targetLaw := some "H0030067",
    targetArt := some "20",
    evidence := .outOfRangeSub { artIdx := 19, artNo := "20" } "3" }
theorem fault_DanglingSub_0_0113_ok :
    fault_DanglingSub_0_0113.ok law_H0030067 (some law_H0030067) none = true := by
  decide +kernel

def fault_DanglingSub_0_0114 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "H0070002",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "H0070001",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 1, artNo := "2" } "2" }
theorem fault_DanglingSub_0_0114_ok :
    fault_DanglingSub_0_0114.ok law_H0070002 (some law_H0070001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0115 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "H0070062",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "H0070001",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "2" }
theorem fault_DanglingSub_0_0115_ok :
    fault_DanglingSub_0_0115.ok law_H0070062 (some law_H0070001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0116 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "H0070062",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "H0070001",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "3" }
theorem fault_DanglingSub_0_0116_ok :
    fault_DanglingSub_0_0116.ok law_H0070062 (some law_H0070001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0117 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "H0070062",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "H0070001",
    targetArt := some "9",
    evidence := .outOfRangeSub { artIdx := 8, artNo := "9" } "4" }
theorem fault_DanglingSub_0_0117_ok :
    fault_DanglingSub_0_0117.ok law_H0070062 (some law_H0070001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0118 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "H0070062",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "H0070001",
    targetArt := some "9",
    evidence := .outOfRangeSub { artIdx := 8, artNo := "9" } "5" }
theorem fault_DanglingSub_0_0118_ok :
    fault_DanglingSub_0_0118.ok law_H0070062 (some law_H0070001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0119 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "H0080067",
    srcArt := "43",
    srcLoc := some { artIdx := 42, artNo := "43" },
    targetLaw := some "H0080067",
    targetArt := some "43",
    evidence := .outOfRangeSub { artIdx := 42, artNo := "43" } "6" }
theorem fault_DanglingSub_0_0119_ok :
    fault_DanglingSub_0_0119.ok law_H0080067 (some law_H0080067) none = true := by
  decide +kernel

def fault_DanglingSub_0_0120 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "I0020006",
    srcArt := "137",
    srcLoc := some { artIdx := 137, artNo := "137" },
    targetLaw := some "I0020006",
    targetArt := some "7",
    evidence := .outOfRangeSub { artIdx := 6, artNo := "7" } "2" }
theorem fault_DanglingSub_0_0120_ok :
    fault_DanglingSub_0_0120.ok law_I0020006 (some law_I0020006) none = true := by
  decide +kernel

def fault_DanglingSub_0_0121 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "I0020024",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := some "B0010004",
    targetArt := some "18",
    evidence := .outOfRangeSub { artIdx := 23, artNo := "18" } "3" }
theorem fault_DanglingSub_0_0121_ok :
    fault_DanglingSub_0_0121.ok law_I0020024 (some law_B0010004) none = true := by
  decide +kernel

def fault_DanglingSub_0_0122 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "I0030047",
    srcArt := "8",
    srcLoc := some { artIdx := 8, artNo := "8" },
    targetLaw := some "C0000001",
    targetArt := some "183",
    evidence := .outOfRangeSub { artIdx := 201, artNo := "183" } "4" }
theorem fault_DanglingSub_0_0122_ok :
    fault_DanglingSub_0_0122.ok law_I0030047 (some law_C0000001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0123 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "I0030047",
    srcArt := "8",
    srcLoc := some { artIdx := 8, artNo := "8" },
    targetLaw := some "C0000001",
    targetArt := some "184",
    evidence := .outOfRangeSub { artIdx := 202, artNo := "184" } "5" }
theorem fault_DanglingSub_0_0123_ok :
    fault_DanglingSub_0_0123.ok law_I0030047 (some law_C0000001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0124 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "I0040043",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "I0040001",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "4" }
theorem fault_DanglingSub_0_0124_ok :
    fault_DanglingSub_0_0124.ok law_I0040043 (some law_I0040001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0125 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030011",
    srcArt := "75",
    srcLoc := some { artIdx := 76, artNo := "75" },
    targetLaw := some "J0030011",
    targetArt := some "75",
    evidence := .outOfRangeSub { artIdx := 76, artNo := "75" } "3" }
theorem fault_DanglingSub_0_0125_ok :
    fault_DanglingSub_0_0125.ok law_J0030011 (some law_J0030011) none = true := by
  decide +kernel

def fault_DanglingSub_0_0126 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0040002",
    srcArt := "16",
    srcLoc := some { artIdx := 15, artNo := "16" },
    targetLaw := some "J0020001",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "3" }
theorem fault_DanglingSub_0_0126_ok :
    fault_DanglingSub_0_0126.ok law_J0040002 (some law_J0020001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0127 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0040051",
    srcArt := "23-1",
    srcLoc := some { artIdx := 29, artNo := "23-1" },
    targetLaw := some "J0080051",
    targetArt := some "15",
    evidence := .outOfRangeSub { artIdx := 14, artNo := "15" } "4" }
theorem fault_DanglingSub_0_0127_ok :
    fault_DanglingSub_0_0127.ok law_J0040051 (some law_J0080051) none = true := by
  decide +kernel

def fault_DanglingSub_0_0128 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0040051",
    srcArt := "23-1",
    srcLoc := some { artIdx := 29, artNo := "23-1" },
    targetLaw := some "J0080051",
    targetArt := some "15",
    evidence := .outOfRangeSub { artIdx := 14, artNo := "15" } "5" }
theorem fault_DanglingSub_0_0128_ok :
    fault_DanglingSub_0_0128.ok law_J0040051 (some law_J0080051) none = true := by
  decide +kernel

def fault_DanglingSub_0_0129 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0040051",
    srcArt := "64",
    srcLoc := some { artIdx := 73, artNo := "64" },
    targetLaw := some "K0080001",
    targetArt := some "30",
    evidence := .outOfRangeSub { artIdx := 29, artNo := "30" } "3" }
theorem fault_DanglingSub_0_0129_ok :
    fault_DanglingSub_0_0129.ok law_J0040051 (some law_K0080001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0130 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0070001",
    srcArt := "50",
    srcLoc := some { artIdx := 49, artNo := "50" },
    targetLaw := some "J0070001",
    targetArt := some "106",
    evidence := .outOfRangeSub { artIdx := 106, artNo := "106" } "3" }
theorem fault_DanglingSub_0_0130_ok :
    fault_DanglingSub_0_0130.ok law_J0070001 (some law_J0070001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0131 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0070009",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "J0070007",
    targetArt := some "36",
    evidence := .outOfRangeSub { artIdx := 35, artNo := "36" } "2" }
theorem fault_DanglingSub_0_0131_ok :
    fault_DanglingSub_0_0131.ok law_J0070009 (some law_J0070007) none = true := by
  decide +kernel

def fault_DanglingSub_0_0132 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0070017",
    srcArt := "82",
    srcLoc := some { artIdx := 93, artNo := "82" },
    targetLaw := some "J0070017",
    targetArt := some "47",
    evidence := .outOfRangeSub { artIdx := 53, artNo := "47" } "4" }
theorem fault_DanglingSub_0_0132_ok :
    fault_DanglingSub_0_0132.ok law_J0070017 (some law_J0070017) none = true := by
  decide +kernel

def fault_DanglingSub_0_0133 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0120044",
    srcArt := "16",
    srcLoc := some { artIdx := 15, artNo := "16" },
    targetLaw := some "J0080001",
    targetArt := some "163",
    evidence := .outOfRangeSub { artIdx := 178, artNo := "163" } "2" }
theorem fault_DanglingSub_0_0133_ok :
    fault_DanglingSub_0_0133.ok law_J0120044 (some law_J0080001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0134 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0130032",
    srcArt := "23",
    srcLoc := some { artIdx := 29, artNo := "23" },
    targetLaw := some "J0130032",
    targetArt := some "10",
    evidence := .outOfRangeSub { artIdx := 9, artNo := "10" } "2" }
theorem fault_DanglingSub_0_0134_ok :
    fault_DanglingSub_0_0134.ok law_J0130032 (some law_J0130032) none = true := by
  decide +kernel

def fault_DanglingSub_0_0135 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0130045",
    srcArt := "59",
    srcLoc := some { artIdx := 61, artNo := "59" },
    targetLaw := some "J0130045",
    targetArt := some "59",
    evidence := .outOfRangeSub { artIdx := 61, artNo := "59" } "3" }
theorem fault_DanglingSub_0_0135_ok :
    fault_DanglingSub_0_0135.ok law_J0130045 (some law_J0130045) none = true := by
  decide +kernel

def fault_DanglingSub_0_0136 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0140001",
    srcArt := "40",
    srcLoc := some { artIdx := 45, artNo := "40" },
    targetLaw := some "J0140001",
    targetArt := some "36-2",
    evidence := .outOfRangeSub { artIdx := 40, artNo := "36-2" } "4" }
theorem fault_DanglingSub_0_0136_ok :
    fault_DanglingSub_0_0136.ok law_J0140001 (some law_J0140001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0137 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0140001",
    srcArt := "40",
    srcLoc := some { artIdx := 45, artNo := "40" },
    targetLaw := some "J0140001",
    targetArt := some "36-2",
    evidence := .outOfRangeSub { artIdx := 40, artNo := "36-2" } "5" }
theorem fault_DanglingSub_0_0137_ok :
    fault_DanglingSub_0_0137.ok law_J0140001 (some law_J0140001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0138 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "K0060001",
    srcArt := "43",
    srcLoc := some { artIdx := 45, artNo := "43" },
    targetLaw := some "K0060001",
    targetArt := some "41",
    evidence := .outOfRangeSub { artIdx := 43, artNo := "41" } "4" }
theorem fault_DanglingSub_0_0138_ok :
    fault_DanglingSub_0_0138.ok law_K0060001 (some law_K0060001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0139 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "K0060001",
    srcArt := "68",
    srcLoc := some { artIdx := 74, artNo := "68" },
    targetLaw := some "K0060001",
    targetArt := some "62",
    evidence := .outOfRangeSub { artIdx := 66, artNo := "62" } "2" }
theorem fault_DanglingSub_0_0139_ok :
    fault_DanglingSub_0_0139.ok law_K0060001 (some law_K0060001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0140 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "K0090001",
    srcArt := "99-16",
    srcLoc := some { artIdx := 147, artNo := "99-16" },
    targetLaw := some "K0090001",
    targetArt := some "99-16",
    evidence := .outOfRangeSub { artIdx := 147, artNo := "99-16" } "3" }
theorem fault_DanglingSub_0_0140_ok :
    fault_DanglingSub_0_0140.ok law_K0090001 (some law_K0090001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0141 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "K0090001",
    srcArt := "99-16",
    srcLoc := some { artIdx := 147, artNo := "99-16" },
    targetLaw := some "K0090001",
    targetArt := some "99-16",
    evidence := .outOfRangeSub { artIdx := 147, artNo := "99-16" } "4" }
theorem fault_DanglingSub_0_0141_ok :
    fault_DanglingSub_0_0141.ok law_K0090001 (some law_K0090001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0142 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "L0020039",
    srcArt := "37",
    srcLoc := some { artIdx := 38, artNo := "37" },
    targetLaw := some "L0020039",
    targetArt := some "22",
    evidence := .outOfRangeSub { artIdx := 23, artNo := "22" } "3" }
theorem fault_DanglingSub_0_0142_ok :
    fault_DanglingSub_0_0142.ok law_L0020039 (some law_L0020039) none = true := by
  decide +kernel

def fault_DanglingSub_0_0143 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "L0020089",
    srcArt := "42",
    srcLoc := some { artIdx := 43, artNo := "42" },
    targetLaw := some "L0020089",
    targetArt := some "22",
    evidence := .outOfRangeSub { artIdx := 23, artNo := "22" } "3" }
theorem fault_DanglingSub_0_0143_ok :
    fault_DanglingSub_0_0143.ok law_L0020089 (some law_L0020089) none = true := by
  decide +kernel

def fault_DanglingSub_0_0144 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "L0020149",
    srcArt := "32",
    srcLoc := some { artIdx := 31, artNo := "32" },
    targetLaw := some "L0020149",
    targetArt := some "32",
    evidence := .outOfRangeSub { artIdx := 31, artNo := "32" } "3" }
theorem fault_DanglingSub_0_0144_ok :
    fault_DanglingSub_0_0144.ok law_L0020149 (some law_L0020149) none = true := by
  decide +kernel

def fault_DanglingSub_0_0145 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "L0030013",
    srcArt := "18",
    srcLoc := some { artIdx := 17, artNo := "18" },
    targetLaw := some "L0030013",
    targetArt := some "18",
    evidence := .outOfRangeSub { artIdx := 17, artNo := "18" } "3" }
theorem fault_DanglingSub_0_0145_ok :
    fault_DanglingSub_0_0145.ok law_L0030013 (some law_L0030013) none = true := by
  decide +kernel

def fault_DanglingSub_0_0146 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "O0060012",
    srcArt := "15",
    srcLoc := some { artIdx := 14, artNo := "15" },
    targetLaw := some "O0060012",
    targetArt := some "15",
    evidence := .outOfRangeSub { artIdx := 14, artNo := "15" } "4" }
theorem fault_DanglingSub_0_0146_ok :
    fault_DanglingSub_0_0146.ok law_O0060012 (some law_O0060012) none = true := by
  decide +kernel

def fault_DanglingSub_0_0147 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "Q0010001",
    srcArt := "17",
    srcLoc := some { artIdx := 28, artNo := "17" },
    targetLaw := some "Q0010001",
    targetArt := some "16",
    evidence := .outOfRangeSub { artIdx := 27, artNo := "16" } "5" }
theorem fault_DanglingSub_0_0147_ok :
    fault_DanglingSub_0_0147.ok law_Q0010001 (some law_Q0010001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0148 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "Q0010001",
    srcArt := "65",
    srcLoc := some { artIdx := 90, artNo := "65" },
    targetLaw := some "B0000001",
    targetArt := some "1079",
    evidence := .outOfRangeSub { artIdx := 1252, artNo := "1079" } "5" }
theorem fault_DanglingSub_0_0148_ok :
    fault_DanglingSub_0_0148.ok law_Q0010001 (some law_B0000001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0149 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "S0020005",
    srcArt := "14-1",
    srcLoc := some { artIdx := 15, artNo := "14-1" },
    targetLaw := some "S0020001",
    targetArt := some "14",
    evidence := .outOfRangeSub { artIdx := 15, artNo := "14" } "2" }
theorem fault_DanglingSub_0_0149_ok :
    fault_DanglingSub_0_0149.ok law_S0020005 (some law_S0020001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0150 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "S0020005",
    srcArt := "14-1",
    srcLoc := some { artIdx := 15, artNo := "14-1" },
    targetLaw := some "S0020001",
    targetArt := some "14",
    evidence := .outOfRangeSub { artIdx := 15, artNo := "14" } "5" }
theorem fault_DanglingSub_0_0150_ok :
    fault_DanglingSub_0_0150.ok law_S0020005 (some law_S0020001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0151 : Fault :=
  { kind := .danglingItem,
    srcLaw := "A0020148",
    srcArt := "22",
    srcLoc := some { artIdx := 22, artNo := "22" },
    targetLaw := some "A0020148",
    targetArt := some "22",
    evidence := .outOfRangeSub { artIdx := 22, artNo := "22" } "1/9" }
theorem fault_DanglingSub_0_0151_ok :
    fault_DanglingSub_0_0151.ok law_A0020148 (some law_A0020148) none = true := by
  decide +kernel

def fault_DanglingSub_0_0152 : Fault :=
  { kind := .danglingItem,
    srcLaw := "A0020200",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := some "A0020200",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "1/1" }
theorem fault_DanglingSub_0_0152_ok :
    fault_DanglingSub_0_0152.ok law_A0020200 (some law_A0020200) none = true := by
  decide +kernel

def fault_DanglingSub_0_0153 : Fault :=
  { kind := .danglingItem,
    srcLaw := "A0020200",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := some "A0020200",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "1/3" }
theorem fault_DanglingSub_0_0153_ok :
    fault_DanglingSub_0_0153.ok law_A0020200 (some law_A0020200) none = true := by
  decide +kernel

def fault_DanglingSub_0_0154 : Fault :=
  { kind := .danglingItem,
    srcLaw := "A0020200",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := some "A0020200",
    targetArt := some "7",
    evidence := .outOfRangeSub { artIdx := 6, artNo := "7" } "1/1" }
theorem fault_DanglingSub_0_0154_ok :
    fault_DanglingSub_0_0154.ok law_A0020200 (some law_A0020200) none = true := by
  decide +kernel

def fault_DanglingSub_0_0155 : Fault :=
  { kind := .danglingItem,
    srcLaw := "A0030129",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "A0030129",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "1/2" }
theorem fault_DanglingSub_0_0155_ok :
    fault_DanglingSub_0_0155.ok law_A0030129 (some law_A0030129) none = true := by
  decide +kernel

def fault_DanglingSub_0_0156 : Fault :=
  { kind := .danglingItem,
    srcLaw := "A0030253",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := some "A0030253",
    targetArt := some "7",
    evidence := .outOfRangeSub { artIdx := 6, artNo := "7" } "1/7" }
theorem fault_DanglingSub_0_0156_ok :
    fault_DanglingSub_0_0156.ok law_A0030253 (some law_A0030253) none = true := by
  decide +kernel

def fault_DanglingSub_0_0157 : Fault :=
  { kind := .danglingItem,
    srcLaw := "A0030260",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := some "A0030260",
    targetArt := some "8",
    evidence := .outOfRangeSub { artIdx := 7, artNo := "8" } "1/3" }
theorem fault_DanglingSub_0_0157_ok :
    fault_DanglingSub_0_0157.ok law_A0030260 (some law_A0030260) none = true := by
  decide +kernel

def fault_DanglingSub_0_0158 : Fault :=
  { kind := .danglingItem,
    srcLaw := "B0010013",
    srcArt := "30",
    srcLoc := some { artIdx := 29, artNo := "30" },
    targetLaw := some "B0010013",
    targetArt := some "30",
    evidence := .outOfRangeSub { artIdx := 29, artNo := "30" } "1/5" }
theorem fault_DanglingSub_0_0158_ok :
    fault_DanglingSub_0_0158.ok law_B0010013 (some law_B0010013) none = true := by
  decide +kernel

def fault_DanglingSub_0_0159 : Fault :=
  { kind := .danglingItem,
    srcLaw := "B0010013",
    srcArt := "30",
    srcLoc := some { artIdx := 29, artNo := "30" },
    targetLaw := some "B0010013",
    targetArt := some "30",
    evidence := .outOfRangeSub { artIdx := 29, artNo := "30" } "1/6" }
theorem fault_DanglingSub_0_0159_ok :
    fault_DanglingSub_0_0159.ok law_B0010013 (some law_B0010013) none = true := by
  decide +kernel

def fault_DanglingSub_0_0160 : Fault :=
  { kind := .danglingItem,
    srcLaw := "B0010013",
    srcArt := "30",
    srcLoc := some { artIdx := 29, artNo := "30" },
    targetLaw := some "B0010013",
    targetArt := some "30",
    evidence := .outOfRangeSub { artIdx := 29, artNo := "30" } "1/8" }
theorem fault_DanglingSub_0_0160_ok :
    fault_DanglingSub_0_0160.ok law_B0010013 (some law_B0010013) none = true := by
  decide +kernel

def fault_DanglingSub_0_0161 : Fault :=
  { kind := .danglingItem,
    srcLaw := "B0010036",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "B0010001",
    targetArt := some "69",
    evidence := .outOfRangeSub { artIdx := 78, artNo := "69" } "2/2" }
theorem fault_DanglingSub_0_0161_ok :
    fault_DanglingSub_0_0161.ok law_B0010036 (some law_B0010001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0162 : Fault :=
  { kind := .danglingItem,
    srcLaw := "C0010036",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := some "C0010036",
    targetArt := some "11",
    evidence := .outOfRangeSub { artIdx := 10, artNo := "11" } "1/1" }
theorem fault_DanglingSub_0_0162_ok :
    fault_DanglingSub_0_0162.ok law_C0010036 (some law_C0010036) none = true := by
  decide +kernel

def fault_DanglingSub_0_0163 : Fault :=
  { kind := .danglingItem,
    srcLaw := "C0010043",
    srcArt := "26",
    srcLoc := some { artIdx := 25, artNo := "26" },
    targetLaw := some "C0010043",
    targetArt := some "26",
    evidence := .outOfRangeSub { artIdx := 25, artNo := "26" } "1/2" }
theorem fault_DanglingSub_0_0163_ok :
    fault_DanglingSub_0_0163.ok law_C0010043 (some law_C0010043) none = true := by
  decide +kernel

def fault_DanglingSub_0_0164 : Fault :=
  { kind := .danglingItem,
    srcLaw := "C0010043",
    srcArt := "26",
    srcLoc := some { artIdx := 25, artNo := "26" },
    targetLaw := some "C0010043",
    targetArt := some "26",
    evidence := .outOfRangeSub { artIdx := 25, artNo := "26" } "1/3" }
theorem fault_DanglingSub_0_0164_ok :
    fault_DanglingSub_0_0164.ok law_C0010043 (some law_C0010043) none = true := by
  decide +kernel

def fault_DanglingSub_0_0165 : Fault :=
  { kind := .danglingItem,
    srcLaw := "C0010043",
    srcArt := "26",
    srcLoc := some { artIdx := 25, artNo := "26" },
    targetLaw := some "C0010043",
    targetArt := some "26",
    evidence := .outOfRangeSub { artIdx := 25, artNo := "26" } "1/4" }
theorem fault_DanglingSub_0_0165_ok :
    fault_DanglingSub_0_0165.ok law_C0010043 (some law_C0010043) none = true := by
  decide +kernel

def fault_DanglingSub_0_0166 : Fault :=
  { kind := .danglingItem,
    srcLaw := "C0010043",
    srcArt := "26",
    srcLoc := some { artIdx := 25, artNo := "26" },
    targetLaw := some "C0010043",
    targetArt := some "26",
    evidence := .outOfRangeSub { artIdx := 25, artNo := "26" } "1/5" }
theorem fault_DanglingSub_0_0166_ok :
    fault_DanglingSub_0_0166.ok law_C0010043 (some law_C0010043) none = true := by
  decide +kernel

def fault_DanglingSub_0_0167 : Fault :=
  { kind := .danglingItem,
    srcLaw := "C0010043",
    srcArt := "26",
    srcLoc := some { artIdx := 25, artNo := "26" },
    targetLaw := some "C0010043",
    targetArt := some "26",
    evidence := .outOfRangeSub { artIdx := 25, artNo := "26" } "1/6" }
theorem fault_DanglingSub_0_0167_ok :
    fault_DanglingSub_0_0167.ok law_C0010043 (some law_C0010043) none = true := by
  decide +kernel

def fault_DanglingSub_0_0168 : Fault :=
  { kind := .danglingItem,
    srcLaw := "C0010043",
    srcArt := "26",
    srcLoc := some { artIdx := 25, artNo := "26" },
    targetLaw := some "C0010043",
    targetArt := some "26",
    evidence := .outOfRangeSub { artIdx := 25, artNo := "26" } "1/7" }
theorem fault_DanglingSub_0_0168_ok :
    fault_DanglingSub_0_0168.ok law_C0010043 (some law_C0010043) none = true := by
  decide +kernel

def fault_DanglingSub_0_0169 : Fault :=
  { kind := .danglingItem,
    srcLaw := "C0010043",
    srcArt := "26",
    srcLoc := some { artIdx := 25, artNo := "26" },
    targetLaw := some "C0010043",
    targetArt := some "26",
    evidence := .outOfRangeSub { artIdx := 25, artNo := "26" } "1/8" }
theorem fault_DanglingSub_0_0169_ok :
    fault_DanglingSub_0_0169.ok law_C0010043 (some law_C0010043) none = true := by
  decide +kernel

def fault_DanglingSub_0_0170 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0010135",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "D0010135",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "1/9" }
theorem fault_DanglingSub_0_0170_ok :
    fault_DanglingSub_0_0170.ok law_D0010135 (some law_D0010135) none = true := by
  decide +kernel

def fault_DanglingSub_0_0171 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0020011",
    srcArt := "22",
    srcLoc := some { artIdx := 22, artNo := "22" },
    targetLaw := some "D0020011",
    targetArt := some "22",
    evidence := .outOfRangeSub { artIdx := 22, artNo := "22" } "1/6" }
theorem fault_DanglingSub_0_0171_ok :
    fault_DanglingSub_0_0171.ok law_D0020011 (some law_D0020011) none = true := by
  decide +kernel

def fault_DanglingSub_0_0172 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0020011",
    srcArt := "22",
    srcLoc := some { artIdx := 22, artNo := "22" },
    targetLaw := some "D0020011",
    targetArt := some "22",
    evidence := .outOfRangeSub { artIdx := 22, artNo := "22" } "1/5" }
theorem fault_DanglingSub_0_0172_ok :
    fault_DanglingSub_0_0172.ok law_D0020011 (some law_D0020011) none = true := by
  decide +kernel

def fault_DanglingSub_0_0173 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0020069",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0070031",
    targetArt := some "15",
    evidence := .outOfRangeSub { artIdx := 14, artNo := "15" } "1/17" }
theorem fault_DanglingSub_0_0173_ok :
    fault_DanglingSub_0_0173.ok law_D0020069 (some law_D0070031) none = true := by
  decide +kernel

def fault_DanglingSub_0_0174 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0020071",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "D0020071",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "1/5" }
theorem fault_DanglingSub_0_0174_ok :
    fault_DanglingSub_0_0174.ok law_D0020071 (some law_D0020071) none = true := by
  decide +kernel

def fault_DanglingSub_0_0175 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0030012",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := some "D0030012",
    targetArt := some "7",
    evidence := .outOfRangeSub { artIdx := 6, artNo := "7" } "1/5" }
theorem fault_DanglingSub_0_0175_ok :
    fault_DanglingSub_0_0175.ok law_D0030012 (some law_D0030012) none = true := by
  decide +kernel

def fault_DanglingSub_0_0176 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0040032",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0040032",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 1, artNo := "2" } "1/4" }
theorem fault_DanglingSub_0_0176_ok :
    fault_DanglingSub_0_0176.ok law_D0040032 (some law_D0040032) none = true := by
  decide +kernel

def fault_DanglingSub_0_0177 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0050010",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0050001",
    targetArt := some "47",
    evidence := .outOfRangeSub { artIdx := 54, artNo := "47" } "2/7" }
theorem fault_DanglingSub_0_0177_ok :
    fault_DanglingSub_0_0177.ok law_D0050010 (some law_D0050001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0178 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0050048",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "D0050048",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "1/5" }
theorem fault_DanglingSub_0_0178_ok :
    fault_DanglingSub_0_0178.ok law_D0050048 (some law_D0050048) none = true := by
  decide +kernel

def fault_DanglingSub_0_0179 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0050090",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := some "D0050090",
    targetArt := some "9",
    evidence := .outOfRangeSub { artIdx := 8, artNo := "9" } "1/3" }
theorem fault_DanglingSub_0_0179_ok :
    fault_DanglingSub_0_0179.ok law_D0050090 (some law_D0050090) none = true := by
  decide +kernel

def fault_DanglingSub_0_0180 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0060107",
    srcArt := "36",
    srcLoc := some { artIdx := 42, artNo := "36" },
    targetLaw := some "D0060107",
    targetArt := some "33",
    evidence := .outOfRangeSub { artIdx := 39, artNo := "33" } "1/6" }
theorem fault_DanglingSub_0_0180_ok :
    fault_DanglingSub_0_0180.ok law_D0060107 (some law_D0060107) none = true := by
  decide +kernel

def fault_DanglingSub_0_0181 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0060114",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "D0060114",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "1/8" }
theorem fault_DanglingSub_0_0181_ok :
    fault_DanglingSub_0_0181.ok law_D0060114 (some law_D0060114) none = true := by
  decide +kernel

def fault_DanglingSub_0_0182 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0070064",
    srcArt := "24",
    srcLoc := some { artIdx := 24, artNo := "24" },
    targetLaw := some "D0070064",
    targetArt := some "24",
    evidence := .outOfRangeSub { artIdx := 24, artNo := "24" } "3/1" }
theorem fault_DanglingSub_0_0182_ok :
    fault_DanglingSub_0_0182.ok law_D0070064 (some law_D0070064) none = true := by
  decide +kernel

def fault_DanglingSub_0_0183 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0070064",
    srcArt := "24",
    srcLoc := some { artIdx := 24, artNo := "24" },
    targetLaw := some "D0070064",
    targetArt := some "24",
    evidence := .outOfRangeSub { artIdx := 24, artNo := "24" } "3/3" }
theorem fault_DanglingSub_0_0183_ok :
    fault_DanglingSub_0_0183.ok law_D0070064 (some law_D0070064) none = true := by
  decide +kernel

def fault_DanglingSub_0_0184 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0070115",
    srcArt := "100",
    srcLoc := some { artIdx := 138, artNo := "100" },
    targetLaw := some "D0070115",
    targetArt := some "1",
    evidence := .recorded "「建築技術規則建築設計施工編」第100條引用「建築技術規則建築設計施工編」第1條細目 1/31（款／目），但目標條文該項中並無此款／目。" }
theorem fault_DanglingSub_0_0184_ok :
    fault_DanglingSub_0_0184.ok law_D0070115 (some law_D0070115) none = true := by
  decide +kernel

def fault_DanglingSub_0_0185 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0070115",
    srcArt := "114",
    srcLoc := some { artIdx := 155, artNo := "114" },
    targetLaw := some "D0070115",
    targetArt := some "114",
    evidence := .outOfRangeSub { artIdx := 155, artNo := "114" } "1/3" }
theorem fault_DanglingSub_0_0185_ok :
    fault_DanglingSub_0_0185.ok law_D0070115 (some law_D0070115) none = true := by
  decide +kernel

def fault_DanglingSub_0_0186 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0070115",
    srcArt := "114",
    srcLoc := some { artIdx := 155, artNo := "114" },
    targetLaw := some "D0070115",
    targetArt := some "114",
    evidence := .outOfRangeSub { artIdx := 155, artNo := "114" } "1/4" }
theorem fault_DanglingSub_0_0186_ok :
    fault_DanglingSub_0_0186.ok law_D0070115 (some law_D0070115) none = true := by
  decide +kernel

def fault_DanglingSub_0_0187 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0070115",
    srcArt := "115",
    srcLoc := some { artIdx := 156, artNo := "115" },
    targetLaw := some "D0070115",
    targetArt := some "115",
    evidence := .outOfRangeSub { artIdx := 156, artNo := "115" } "1/5" }
theorem fault_DanglingSub_0_0187_ok :
    fault_DanglingSub_0_0187.ok law_D0070115 (some law_D0070115) none = true := by
  decide +kernel

def fault_DanglingSub_0_0188 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0070115",
    srcArt := "115",
    srcLoc := some { artIdx := 156, artNo := "115" },
    targetLaw := some "D0070115",
    targetArt := some "115",
    evidence := .outOfRangeSub { artIdx := 156, artNo := "115" } "1/6" }
theorem fault_DanglingSub_0_0188_ok :
    fault_DanglingSub_0_0188.ok law_D0070115 (some law_D0070115) none = true := by
  decide +kernel

def fault_DanglingSub_0_0189 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0070115",
    srcArt := "115",
    srcLoc := some { artIdx := 156, artNo := "115" },
    targetLaw := some "D0070115",
    targetArt := some "115",
    evidence := .outOfRangeSub { artIdx := 156, artNo := "115" } "1/7" }
theorem fault_DanglingSub_0_0189_ok :
    fault_DanglingSub_0_0189.ok law_D0070115 (some law_D0070115) none = true := by
  decide +kernel

def fault_DanglingSub_0_0190 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0070115",
    srcArt := "115",
    srcLoc := some { artIdx := 156, artNo := "115" },
    targetLaw := some "D0070115",
    targetArt := some "115",
    evidence := .outOfRangeSub { artIdx := 156, artNo := "115" } "1/8" }
theorem fault_DanglingSub_0_0190_ok :
    fault_DanglingSub_0_0190.ok law_D0070115 (some law_D0070115) none = true := by
  decide +kernel

def fault_DanglingSub_0_0191 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0070115",
    srcArt := "115",
    srcLoc := some { artIdx := 156, artNo := "115" },
    targetLaw := some "D0070115",
    targetArt := some "115",
    evidence := .outOfRangeSub { artIdx := 156, artNo := "115" } "1/9" }
theorem fault_DanglingSub_0_0191_ok :
    fault_DanglingSub_0_0191.ok law_D0070115 (some law_D0070115) none = true := by
  decide +kernel

def fault_DanglingSub_0_0192 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0070117",
    srcArt := "103",
    srcLoc := some { artIdx := 114, artNo := "103" },
    targetLaw := some "D0070117",
    targetArt := some "43",
    evidence := .outOfRangeSub { artIdx := 47, artNo := "43" } "1/2" }
theorem fault_DanglingSub_0_0192_ok :
    fault_DanglingSub_0_0192.ok law_D0070117 (some law_D0070117) none = true := by
  decide +kernel

def fault_DanglingSub_0_0193 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0070117",
    srcArt := "51",
    srcLoc := some { artIdx := 55, artNo := "51" },
    targetLaw := some "D0070117",
    targetArt := some "51",
    evidence := .outOfRangeSub { artIdx := 55, artNo := "51" } "1/2" }
theorem fault_DanglingSub_0_0193_ok :
    fault_DanglingSub_0_0193.ok law_D0070117 (some law_D0070117) none = true := by
  decide +kernel

def fault_DanglingSub_0_0194 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0070153",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "D0070153",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "1/4" }
theorem fault_DanglingSub_0_0194_ok :
    fault_DanglingSub_0_0194.ok law_D0070153 (some law_D0070153) none = true := by
  decide +kernel

def fault_DanglingSub_0_0195 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0070201",
    srcArt := "2",
    srcLoc := some { artIdx := 2, artNo := "2" },
    targetLaw := some "D0070201",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "2" } "1/6" }
theorem fault_DanglingSub_0_0195_ok :
    fault_DanglingSub_0_0195.ok law_D0070201 (some law_D0070201) none = true := by
  decide +kernel

def fault_DanglingSub_0_0196 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0070201",
    srcArt := "2",
    srcLoc := some { artIdx := 2, artNo := "2" },
    targetLaw := some "D0070201",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "2" } "1/7" }
theorem fault_DanglingSub_0_0196_ok :
    fault_DanglingSub_0_0196.ok law_D0070201 (some law_D0070201) none = true := by
  decide +kernel

def fault_DanglingSub_0_0197 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0070201",
    srcArt := "2",
    srcLoc := some { artIdx := 2, artNo := "2" },
    targetLaw := some "D0070201",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "2" } "1/8" }
theorem fault_DanglingSub_0_0197_ok :
    fault_DanglingSub_0_0197.ok law_D0070201 (some law_D0070201) none = true := by
  decide +kernel

def fault_DanglingSub_0_0198 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0070201",
    srcArt := "2",
    srcLoc := some { artIdx := 2, artNo := "2" },
    targetLaw := some "D0070201",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "2" } "1/9" }
theorem fault_DanglingSub_0_0198_ok :
    fault_DanglingSub_0_0198.ok law_D0070201 (some law_D0070201) none = true := by
  decide +kernel

def fault_DanglingSub_0_0199 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0070201",
    srcArt := "2",
    srcLoc := some { artIdx := 2, artNo := "2" },
    targetLaw := some "D0070201",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "2" } "1/10" }
theorem fault_DanglingSub_0_0199_ok :
    fault_DanglingSub_0_0199.ok law_D0070201 (some law_D0070201) none = true := by
  decide +kernel

def fault_DanglingSub_0_0200 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0070201",
    srcArt := "2",
    srcLoc := some { artIdx := 2, artNo := "2" },
    targetLaw := some "D0070201",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "2" } "1/11" }
theorem fault_DanglingSub_0_0200_ok :
    fault_DanglingSub_0_0200.ok law_D0070201 (some law_D0070201) none = true := by
  decide +kernel

def fault_DanglingSub_0_0201 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0070201",
    srcArt := "2",
    srcLoc := some { artIdx := 2, artNo := "2" },
    targetLaw := some "D0070201",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "2" } "1/12" }
theorem fault_DanglingSub_0_0201_ok :
    fault_DanglingSub_0_0201.ok law_D0070201 (some law_D0070201) none = true := by
  decide +kernel

def fault_DanglingSub_0_0202 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0070221",
    srcArt := "19",
    srcLoc := some { artIdx := 18, artNo := "19" },
    targetLaw := some "D0070221",
    targetArt := some "6",
    evidence := .outOfRangeSub { artIdx := 5, artNo := "6" } "1/1" }
theorem fault_DanglingSub_0_0202_ok :
    fault_DanglingSub_0_0202.ok law_D0070221 (some law_D0070221) none = true := by
  decide +kernel

def fault_DanglingSub_0_0203 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0070221",
    srcArt := "19",
    srcLoc := some { artIdx := 18, artNo := "19" },
    targetLaw := some "D0070221",
    targetArt := some "6",
    evidence := .outOfRangeSub { artIdx := 5, artNo := "6" } "1/2" }
theorem fault_DanglingSub_0_0203_ok :
    fault_DanglingSub_0_0203.ok law_D0070221 (some law_D0070221) none = true := by
  decide +kernel

def fault_DanglingSub_0_0204 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0070221",
    srcArt := "19",
    srcLoc := some { artIdx := 18, artNo := "19" },
    targetLaw := some "D0070221",
    targetArt := some "6",
    evidence := .outOfRangeSub { artIdx := 5, artNo := "6" } "1/3" }
theorem fault_DanglingSub_0_0204_ok :
    fault_DanglingSub_0_0204.ok law_D0070221 (some law_D0070221) none = true := by
  decide +kernel

def fault_DanglingSub_0_0205 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0070221",
    srcArt := "19",
    srcLoc := some { artIdx := 18, artNo := "19" },
    targetLaw := some "D0070221",
    targetArt := some "6",
    evidence := .outOfRangeSub { artIdx := 5, artNo := "6" } "1/5" }
theorem fault_DanglingSub_0_0205_ok :
    fault_DanglingSub_0_0205.ok law_D0070221 (some law_D0070221) none = true := by
  decide +kernel

def fault_DanglingSub_0_0206 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0070221",
    srcArt := "19",
    srcLoc := some { artIdx := 18, artNo := "19" },
    targetLaw := some "D0070221",
    targetArt := some "6",
    evidence := .outOfRangeSub { artIdx := 5, artNo := "6" } "1/7" }
theorem fault_DanglingSub_0_0206_ok :
    fault_DanglingSub_0_0206.ok law_D0070221 (some law_D0070221) none = true := by
  decide +kernel

def fault_DanglingSub_0_0207 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0070221",
    srcArt := "19",
    srcLoc := some { artIdx := 18, artNo := "19" },
    targetLaw := some "D0070221",
    targetArt := some "6",
    evidence := .outOfRangeSub { artIdx := 5, artNo := "6" } "1/9" }
theorem fault_DanglingSub_0_0207_ok :
    fault_DanglingSub_0_0207.ok law_D0070221 (some law_D0070221) none = true := by
  decide +kernel

def fault_DanglingSub_0_0208 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0070258",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "D0070258",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "2/1" }
theorem fault_DanglingSub_0_0208_ok :
    fault_DanglingSub_0_0208.ok law_D0070258 (some law_D0070258) none = true := by
  decide +kernel

def fault_DanglingSub_0_0209 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0080022",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := some "D0080022",
    targetArt := some "8",
    evidence := .outOfRangeSub { artIdx := 7, artNo := "8" } "1/5" }
theorem fault_DanglingSub_0_0209_ok :
    fault_DanglingSub_0_0209.ok law_D0080022 (some law_D0080022) none = true := by
  decide +kernel

def fault_DanglingSub_0_0210 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0080029",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0080029",
    targetArt := some "33",
    evidence := .outOfRangeSub { artIdx := 41, artNo := "33" } "1/3" }
theorem fault_DanglingSub_0_0210_ok :
    fault_DanglingSub_0_0210.ok law_D0080029 (some law_D0080029) none = true := by
  decide +kernel

def fault_DanglingSub_0_0211 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0080029",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0080029",
    targetArt := some "33",
    evidence := .outOfRangeSub { artIdx := 41, artNo := "33" } "1/5" }
theorem fault_DanglingSub_0_0211_ok :
    fault_DanglingSub_0_0211.ok law_D0080029 (some law_D0080029) none = true := by
  decide +kernel

def fault_DanglingSub_0_0212 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0080029",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0080029",
    targetArt := some "33",
    evidence := .outOfRangeSub { artIdx := 41, artNo := "33" } "1/6" }
theorem fault_DanglingSub_0_0212_ok :
    fault_DanglingSub_0_0212.ok law_D0080029 (some law_D0080029) none = true := by
  decide +kernel

def fault_DanglingSub_0_0213 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0080029",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0080029",
    targetArt := some "33",
    evidence := .outOfRangeSub { artIdx := 41, artNo := "33" } "1/8" }
theorem fault_DanglingSub_0_0213_ok :
    fault_DanglingSub_0_0213.ok law_D0080029 (some law_D0080029) none = true := by
  decide +kernel

def fault_DanglingSub_0_0214 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0080029",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0080029",
    targetArt := some "33",
    evidence := .outOfRangeSub { artIdx := 41, artNo := "33" } "1/10" }
theorem fault_DanglingSub_0_0214_ok :
    fault_DanglingSub_0_0214.ok law_D0080029 (some law_D0080029) none = true := by
  decide +kernel

def fault_DanglingSub_0_0215 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0080029",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0080029",
    targetArt := some "33",
    evidence := .outOfRangeSub { artIdx := 41, artNo := "33" } "1/11" }
theorem fault_DanglingSub_0_0215_ok :
    fault_DanglingSub_0_0215.ok law_D0080029 (some law_D0080029) none = true := by
  decide +kernel

def fault_DanglingSub_0_0216 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0080029",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0080029",
    targetArt := some "33",
    evidence := .outOfRangeSub { artIdx := 41, artNo := "33" } "1/12" }
theorem fault_DanglingSub_0_0216_ok :
    fault_DanglingSub_0_0216.ok law_D0080029 (some law_D0080029) none = true := by
  decide +kernel

def fault_DanglingSub_0_0217 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0080029",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0080029",
    targetArt := some "33",
    evidence := .outOfRangeSub { artIdx := 41, artNo := "33" } "1/13" }
theorem fault_DanglingSub_0_0217_ok :
    fault_DanglingSub_0_0217.ok law_D0080029 (some law_D0080029) none = true := by
  decide +kernel

def fault_DanglingSub_0_0218 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0080029",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0080029",
    targetArt := some "33",
    evidence := .outOfRangeSub { artIdx := 41, artNo := "33" } "1/14" }
theorem fault_DanglingSub_0_0218_ok :
    fault_DanglingSub_0_0218.ok law_D0080029 (some law_D0080029) none = true := by
  decide +kernel

def fault_DanglingSub_0_0219 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0080029",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0080029",
    targetArt := some "33",
    evidence := .outOfRangeSub { artIdx := 41, artNo := "33" } "1/15" }
theorem fault_DanglingSub_0_0219_ok :
    fault_DanglingSub_0_0219.ok law_D0080029 (some law_D0080029) none = true := by
  decide +kernel

def fault_DanglingSub_0_0220 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0080029",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0080029",
    targetArt := some "33",
    evidence := .outOfRangeSub { artIdx := 41, artNo := "33" } "1/16" }
theorem fault_DanglingSub_0_0220_ok :
    fault_DanglingSub_0_0220.ok law_D0080029 (some law_D0080029) none = true := by
  decide +kernel

def fault_DanglingSub_0_0221 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0080029",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0080029",
    targetArt := some "47",
    evidence := .outOfRangeSub { artIdx := 56, artNo := "47" } "1/1" }
theorem fault_DanglingSub_0_0221_ok :
    fault_DanglingSub_0_0221.ok law_D0080029 (some law_D0080029) none = true := by
  decide +kernel

def fault_DanglingSub_0_0222 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0080029",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0080029",
    targetArt := some "47",
    evidence := .outOfRangeSub { artIdx := 56, artNo := "47" } "1/2" }
theorem fault_DanglingSub_0_0222_ok :
    fault_DanglingSub_0_0222.ok law_D0080029 (some law_D0080029) none = true := by
  decide +kernel

def fault_DanglingSub_0_0223 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0080029",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0080029",
    targetArt := some "47",
    evidence := .outOfRangeSub { artIdx := 56, artNo := "47" } "1/3" }
theorem fault_DanglingSub_0_0223_ok :
    fault_DanglingSub_0_0223.ok law_D0080029 (some law_D0080029) none = true := by
  decide +kernel

def fault_DanglingSub_0_0224 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0080029",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0080029",
    targetArt := some "55",
    evidence := .outOfRangeSub { artIdx := 64, artNo := "55" } "1/1" }
theorem fault_DanglingSub_0_0224_ok :
    fault_DanglingSub_0_0224.ok law_D0080029 (some law_D0080029) none = true := by
  decide +kernel

def fault_DanglingSub_0_0225 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0080029",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0080029",
    targetArt := some "55",
    evidence := .outOfRangeSub { artIdx := 64, artNo := "55" } "1/4" }
theorem fault_DanglingSub_0_0225_ok :
    fault_DanglingSub_0_0225.ok law_D0080029 (some law_D0080029) none = true := by
  decide +kernel

def fault_DanglingSub_0_0226 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0080029",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0080029",
    targetArt := some "56",
    evidence := .outOfRangeSub { artIdx := 65, artNo := "56" } "1/1" }
theorem fault_DanglingSub_0_0226_ok :
    fault_DanglingSub_0_0226.ok law_D0080029 (some law_D0080029) none = true := by
  decide +kernel

def fault_DanglingSub_0_0227 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0080029",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0080029",
    targetArt := some "30",
    evidence := .outOfRangeSub { artIdx := 38, artNo := "30" } "1/1" }
theorem fault_DanglingSub_0_0227_ok :
    fault_DanglingSub_0_0227.ok law_D0080029 (some law_D0080029) none = true := by
  decide +kernel

def fault_DanglingSub_0_0228 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0080029",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0080029",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 1, artNo := "2" } "1/7" }
theorem fault_DanglingSub_0_0228_ok :
    fault_DanglingSub_0_0228.ok law_D0080029 (some law_D0080029) none = true := by
  decide +kernel

def fault_DanglingSub_0_0229 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0080029",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0080029",
    targetArt := some "33",
    evidence := .outOfRangeSub { artIdx := 41, artNo := "33" } "1/1" }
theorem fault_DanglingSub_0_0229_ok :
    fault_DanglingSub_0_0229.ok law_D0080029 (some law_D0080029) none = true := by
  decide +kernel

def fault_DanglingSub_0_0230 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0080029",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0080029",
    targetArt := some "33",
    evidence := .outOfRangeSub { artIdx := 41, artNo := "33" } "1/2" }
theorem fault_DanglingSub_0_0230_ok :
    fault_DanglingSub_0_0230.ok law_D0080029 (some law_D0080029) none = true := by
  decide +kernel

def fault_DanglingSub_0_0231 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0080029",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0080029",
    targetArt := some "33",
    evidence := .outOfRangeSub { artIdx := 41, artNo := "33" } "1/4" }
theorem fault_DanglingSub_0_0231_ok :
    fault_DanglingSub_0_0231.ok law_D0080029 (some law_D0080029) none = true := by
  decide +kernel

def fault_DanglingSub_0_0232 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0080029",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0080029",
    targetArt := some "33",
    evidence := .outOfRangeSub { artIdx := 41, artNo := "33" } "1/7" }
theorem fault_DanglingSub_0_0232_ok :
    fault_DanglingSub_0_0232.ok law_D0080029 (some law_D0080029) none = true := by
  decide +kernel

def fault_DanglingSub_0_0233 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0080029",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0080029",
    targetArt := some "33",
    evidence := .outOfRangeSub { artIdx := 41, artNo := "33" } "1/9" }
theorem fault_DanglingSub_0_0233_ok :
    fault_DanglingSub_0_0233.ok law_D0080029 (some law_D0080029) none = true := by
  decide +kernel

def fault_DanglingSub_0_0234 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0080070",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "C0000001",
    targetArt := some "38",
    evidence := .outOfRangeSub { artIdx := 39, artNo := "38" } "1/1" }
theorem fault_DanglingSub_0_0234_ok :
    fault_DanglingSub_0_0234.ok law_D0080070 (some law_C0000001) none = true := by
  decide +kernel

def fault_DanglingSub_0_0235 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0080212",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "A0030295",
    targetArt := some "14",
    evidence := .outOfRangeSub { artIdx := 13, artNo := "14" } "1/2" }
theorem fault_DanglingSub_0_0235_ok :
    fault_DanglingSub_0_0235.ok law_D0080212 (some law_A0030295) none = true := by
  decide +kernel

def fault_DanglingSub_0_0236 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0080212",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "A0030295",
    targetArt := some "16",
    evidence := .outOfRangeSub { artIdx := 15, artNo := "16" } "1/1" }
theorem fault_DanglingSub_0_0236_ok :
    fault_DanglingSub_0_0236.ok law_D0080212 (some law_A0030295) none = true := by
  decide +kernel

def fault_DanglingSub_0_0237 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0080219",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "D0080219",
    targetArt := some "6",
    evidence := .outOfRangeSub { artIdx := 5, artNo := "6" } "1/2" }
theorem fault_DanglingSub_0_0237_ok :
    fault_DanglingSub_0_0237.ok law_D0080219 (some law_D0080219) none = true := by
  decide +kernel

def fault_DanglingSub_0_0238 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0090012",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "D0090009",
    targetArt := some "11",
    evidence := .outOfRangeSub { artIdx := 10, artNo := "11" } "2/0" }
theorem fault_DanglingSub_0_0238_ok :
    fault_DanglingSub_0_0238.ok law_D0090012 (some law_D0090009) none = true := by
  decide +kernel

def fault_DanglingSub_0_0239 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0090012",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "D0090009",
    targetArt := some "11",
    evidence := .outOfRangeSub { artIdx := 10, artNo := "11" } "3/1" }
theorem fault_DanglingSub_0_0239_ok :
    fault_DanglingSub_0_0239.ok law_D0090012 (some law_D0090009) none = true := by
  decide +kernel

def fault_DanglingSub_0_0240 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0120025",
    srcArt := "25",
    srcLoc := some { artIdx := 25, artNo := "25" },
    targetLaw := some "D0120025",
    targetArt := some "25",
    evidence := .outOfRangeSub { artIdx := 25, artNo := "25" } "1/7" }
theorem fault_DanglingSub_0_0240_ok :
    fault_DanglingSub_0_0240.ok law_D0120025 (some law_D0120025) none = true := by
  decide +kernel

def fault_DanglingSub_0_0241 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0120025",
    srcArt := "25",
    srcLoc := some { artIdx := 25, artNo := "25" },
    targetLaw := some "D0120025",
    targetArt := some "25",
    evidence := .outOfRangeSub { artIdx := 25, artNo := "25" } "1/9" }
theorem fault_DanglingSub_0_0241_ok :
    fault_DanglingSub_0_0241.ok law_D0120025 (some law_D0120025) none = true := by
  decide +kernel

def fault_DanglingSub_0_0242 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0120025",
    srcArt := "25",
    srcLoc := some { artIdx := 25, artNo := "25" },
    targetLaw := some "D0120025",
    targetArt := some "25",
    evidence := .outOfRangeSub { artIdx := 25, artNo := "25" } "1/10" }
theorem fault_DanglingSub_0_0242_ok :
    fault_DanglingSub_0_0242.ok law_D0120025 (some law_D0120025) none = true := by
  decide +kernel

def fault_DanglingSub_0_0243 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0120025",
    srcArt := "25",
    srcLoc := some { artIdx := 25, artNo := "25" },
    targetLaw := some "D0120025",
    targetArt := some "25",
    evidence := .outOfRangeSub { artIdx := 25, artNo := "25" } "1/11" }
theorem fault_DanglingSub_0_0243_ok :
    fault_DanglingSub_0_0243.ok law_D0120025 (some law_D0120025) none = true := by
  decide +kernel

def fault_DanglingSub_0_0244 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0120025",
    srcArt := "25",
    srcLoc := some { artIdx := 25, artNo := "25" },
    targetLaw := some "D0120025",
    targetArt := some "25",
    evidence := .outOfRangeSub { artIdx := 25, artNo := "25" } "1/12" }
theorem fault_DanglingSub_0_0244_ok :
    fault_DanglingSub_0_0244.ok law_D0120025 (some law_D0120025) none = true := by
  decide +kernel

def fault_DanglingSub_0_0245 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0120025",
    srcArt := "25",
    srcLoc := some { artIdx := 25, artNo := "25" },
    targetLaw := some "D0120025",
    targetArt := some "25",
    evidence := .outOfRangeSub { artIdx := 25, artNo := "25" } "1/13" }
theorem fault_DanglingSub_0_0245_ok :
    fault_DanglingSub_0_0245.ok law_D0120025 (some law_D0120025) none = true := by
  decide +kernel

def fault_DanglingSub_0_0246 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0120029",
    srcArt := "118",
    srcLoc := some { artIdx := 133, artNo := "118" },
    targetLaw := some "D0120029",
    targetArt := some "118",
    evidence := .outOfRangeSub { artIdx := 133, artNo := "118" } "1/1" }
theorem fault_DanglingSub_0_0246_ok :
    fault_DanglingSub_0_0246.ok law_D0120029 (some law_D0120029) none = true := by
  decide +kernel

def fault_DanglingSub_0_0247 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0120029",
    srcArt := "118",
    srcLoc := some { artIdx := 133, artNo := "118" },
    targetLaw := some "D0120029",
    targetArt := some "118",
    evidence := .outOfRangeSub { artIdx := 133, artNo := "118" } "1/2" }
theorem fault_DanglingSub_0_0247_ok :
    fault_DanglingSub_0_0247.ok law_D0120029 (some law_D0120029) none = true := by
  decide +kernel

def fault_DanglingSub_0_0248 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0120029",
    srcArt := "17",
    srcLoc := some { artIdx := 16, artNo := "17" },
    targetLaw := some "D0120029",
    targetArt := some "17",
    evidence := .recorded "「各類場所消防安全設備設置標準」第17條引用「各類場所消防安全設備設置標準」第17條細目 1/2（款／目），但目標條文該項中並無此款／目。" }
theorem fault_DanglingSub_0_0248_ok :
    fault_DanglingSub_0_0248.ok law_D0120029 (some law_D0120029) none = true := by
  decide +kernel

def fault_DanglingSub_0_0249 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0120029",
    srcArt := "17",
    srcLoc := some { artIdx := 16, artNo := "17" },
    targetLaw := some "D0120029",
    targetArt := some "17",
    evidence := .recorded "「各類場所消防安全設備設置標準」第17條引用「各類場所消防安全設備設置標準」第17條細目 1/5（款／目），但目標條文該項中並無此款／目。" }
theorem fault_DanglingSub_0_0249_ok :
    fault_DanglingSub_0_0249.ok law_D0120029 (some law_D0120029) none = true := by
  decide +kernel

def fault_DanglingSub_0_0250 : Fault :=
  { kind := .danglingItem,
    srcLaw := "D0120029",
    srcArt := "19",
    srcLoc := some { artIdx := 18, artNo := "19" },
    targetLaw := some "D0120029",
    targetArt := some "19",
    evidence := .recorded "「各類場所消防安全設備設置標準」第19條引用「各類場所消防安全設備設置標準」第19條細目 1/1（款／目），但目標條文該項中並無此款／目。" }
theorem fault_DanglingSub_0_0250_ok :
    fault_DanglingSub_0_0250.ok law_D0120029 (some law_D0120029) none = true := by
  decide +kernel

end TwLaw.Generated.Faults
