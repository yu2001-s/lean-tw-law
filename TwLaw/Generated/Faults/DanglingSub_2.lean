import TwLaw.Kernel.Basic
import TwLaw.Kernel.Index
import TwLaw.Kernel.Fault
import TwLaw.Generated.Laws.PrefixA_0
import TwLaw.Generated.Laws.PrefixA_2
import TwLaw.Generated.Laws.PrefixA_3
import TwLaw.Generated.Laws.PrefixB_1
import TwLaw.Generated.Laws.PrefixB_2
import TwLaw.Generated.Laws.PrefixD_1
import TwLaw.Generated.Laws.PrefixD_2
import TwLaw.Generated.Laws.PrefixD_3
import TwLaw.Generated.Laws.PrefixD_4
import TwLaw.Generated.Laws.PrefixD_5
import TwLaw.Generated.Laws.PrefixD_6
import TwLaw.Generated.Laws.PrefixF_0
import TwLaw.Generated.Laws.PrefixG_0
import TwLaw.Generated.Laws.PrefixG_1
import TwLaw.Generated.Laws.PrefixG_2
import TwLaw.Generated.Laws.PrefixG_3
import TwLaw.Generated.Laws.PrefixH_0
import TwLaw.Generated.Laws.PrefixH_1
import TwLaw.Generated.Laws.PrefixH_2
import TwLaw.Generated.Laws.PrefixI_0
import TwLaw.Generated.Laws.PrefixI_1
import TwLaw.Generated.Laws.PrefixJ_0
import TwLaw.Generated.Laws.PrefixJ_1
import TwLaw.Generated.Laws.PrefixJ_2
import TwLaw.Generated.Laws.PrefixJ_3
import TwLaw.Generated.Laws.PrefixL_0
import TwLaw.Generated.Laws.PrefixL_1
import TwLaw.Generated.Laws.PrefixL_2
import TwLaw.Generated.Laws.PrefixM_0
import TwLaw.Generated.Laws.PrefixM_1
import TwLaw.Generated.Laws.PrefixN_0
import TwLaw.Generated.Laws.PrefixN_1
import TwLaw.Generated.Laws.PrefixO_0
import TwLaw.Generated.Laws.PrefixP
import TwLaw.Generated.Laws.PrefixR
import TwLaw.Generated.Laws.PrefixS_0

/-! Kernel-proved fault certificates: DanglingSub_2 (250 faults). -/

namespace TwLaw.Generated.Faults
open TwLaw.Generated.Laws

def fault_DanglingSub_2_0001 : Fault :=
  { kind := .danglingItem,
    srcLaw := "L0030079",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "L0030001",
    targetArt := some "80",
    evidence := .outOfRangeSub { artIdx := 113, artNo := "80" } "1/7" }
theorem fault_DanglingSub_2_0001_ok :
    fault_DanglingSub_2_0001.ok law_L0030079 (some law_L0030001) none = true := by
  decide +kernel

def fault_DanglingSub_2_0002 : Fault :=
  { kind := .danglingItem,
    srcLaw := "L0030079",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "L0030001",
    targetArt := some "80",
    evidence := .outOfRangeSub { artIdx := 113, artNo := "80" } "1/7" }
theorem fault_DanglingSub_2_0002_ok :
    fault_DanglingSub_2_0002.ok law_L0030079 (some law_L0030001) none = true := by
  decide +kernel

def fault_DanglingSub_2_0003 : Fault :=
  { kind := .danglingItem,
    srcLaw := "L0030079",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "L0030001",
    targetArt := some "80",
    evidence := .outOfRangeSub { artIdx := 113, artNo := "80" } "1/7" }
theorem fault_DanglingSub_2_0003_ok :
    fault_DanglingSub_2_0003.ok law_L0030079 (some law_L0030001) none = true := by
  decide +kernel

def fault_DanglingSub_2_0004 : Fault :=
  { kind := .danglingItem,
    srcLaw := "L0030079",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "L0030079",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "1/6" }
theorem fault_DanglingSub_2_0004_ok :
    fault_DanglingSub_2_0004.ok law_L0030079 (some law_L0030079) none = true := by
  decide +kernel

def fault_DanglingSub_2_0005 : Fault :=
  { kind := .danglingItem,
    srcLaw := "L0030079",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "L0030001",
    targetArt := some "80",
    evidence := .outOfRangeSub { artIdx := 113, artNo := "80" } "1/7" }
theorem fault_DanglingSub_2_0005_ok :
    fault_DanglingSub_2_0005.ok law_L0030079 (some law_L0030001) none = true := by
  decide +kernel

def fault_DanglingSub_2_0006 : Fault :=
  { kind := .danglingItem,
    srcLaw := "L0030098",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "L0030098",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "5/16" }
theorem fault_DanglingSub_2_0006_ok :
    fault_DanglingSub_2_0006.ok law_L0030098 (some law_L0030098) none = true := by
  decide +kernel

def fault_DanglingSub_2_0007 : Fault :=
  { kind := .danglingItem,
    srcLaw := "L0030126",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "L0030126",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 1, artNo := "2" } "1/4" }
theorem fault_DanglingSub_2_0007_ok :
    fault_DanglingSub_2_0007.ok law_L0030126 (some law_L0030126) none = true := by
  decide +kernel

def fault_DanglingSub_2_0008 : Fault :=
  { kind := .danglingItem,
    srcLaw := "L0030126",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "L0030126",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 1, artNo := "2" } "1/5" }
theorem fault_DanglingSub_2_0008_ok :
    fault_DanglingSub_2_0008.ok law_L0030126 (some law_L0030126) none = true := by
  decide +kernel

def fault_DanglingSub_2_0009 : Fault :=
  { kind := .danglingItem,
    srcLaw := "L0030147",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "L0030147",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 1, artNo := "2" } "1/6" }
theorem fault_DanglingSub_2_0009_ok :
    fault_DanglingSub_2_0009.ok law_L0030147 (some law_L0030147) none = true := by
  decide +kernel

def fault_DanglingSub_2_0010 : Fault :=
  { kind := .danglingItem,
    srcLaw := "L0060038",
    srcArt := "24",
    srcLoc := some { artIdx := 23, artNo := "24" },
    targetLaw := some "L0060038",
    targetArt := some "24",
    evidence := .outOfRangeSub { artIdx := 23, artNo := "24" } "4/2" }
theorem fault_DanglingSub_2_0010_ok :
    fault_DanglingSub_2_0010.ok law_L0060038 (some law_L0060038) none = true := by
  decide +kernel

def fault_DanglingSub_2_0011 : Fault :=
  { kind := .danglingItem,
    srcLaw := "L0070026",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "L0070026",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 1, artNo := "2" } "1/5" }
theorem fault_DanglingSub_2_0011_ok :
    fault_DanglingSub_2_0011.ok law_L0070026 (some law_L0070026) none = true := by
  decide +kernel

def fault_DanglingSub_2_0012 : Fault :=
  { kind := .danglingItem,
    srcLaw := "M0020002",
    srcArt := "8",
    srcLoc := some { artIdx := 8, artNo := "8" },
    targetLaw := some "M0020001",
    targetArt := some "12",
    evidence := .outOfRangeSub { artIdx := 14, artNo := "12" } "3/1" }
theorem fault_DanglingSub_2_0012_ok :
    fault_DanglingSub_2_0012.ok law_M0020002 (some law_M0020001) none = true := by
  decide +kernel

def fault_DanglingSub_2_0013 : Fault :=
  { kind := .danglingItem,
    srcLaw := "M0050063",
    srcArt := "39-1",
    srcLoc := some { artIdx := 42, artNo := "39-1" },
    targetLaw := some "M0050063",
    targetArt := some "39-1",
    evidence := .recorded "「漁船從事魷釣漁撈作業管理辦法」第39-1條引用「漁船從事魷釣漁撈作業管理辦法」第39-1條細目 1/2（款／目），但目標條文該項中並無此款／目。" }
theorem fault_DanglingSub_2_0013_ok :
    fault_DanglingSub_2_0013.ok law_M0050063 (some law_M0050063) none = true := by
  decide +kernel

def fault_DanglingSub_2_0014 : Fault :=
  { kind := .danglingItem,
    srcLaw := "M0050063",
    srcArt := "39-1",
    srcLoc := some { artIdx := 42, artNo := "39-1" },
    targetLaw := some "M0050063",
    targetArt := some "39-1",
    evidence := .recorded "「漁船從事魷釣漁撈作業管理辦法」第39-1條引用「漁船從事魷釣漁撈作業管理辦法」第39-1條細目 1/3（款／目），但目標條文該項中並無此款／目。" }
theorem fault_DanglingSub_2_0014_ok :
    fault_DanglingSub_2_0014.ok law_M0050063 (some law_M0050063) none = true := by
  decide +kernel

def fault_DanglingSub_2_0015 : Fault :=
  { kind := .danglingItem,
    srcLaw := "M0050065",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := some "J0120035",
    targetArt := some "13",
    evidence := .outOfRangeSub { artIdx := 12, artNo := "13" } "1/3" }
theorem fault_DanglingSub_2_0015_ok :
    fault_DanglingSub_2_0015.ok law_M0050065 (some law_J0120035) none = true := by
  decide +kernel

def fault_DanglingSub_2_0016 : Fault :=
  { kind := .danglingItem,
    srcLaw := "M0050065",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := some "J0120035",
    targetArt := some "13",
    evidence := .outOfRangeSub { artIdx := 12, artNo := "13" } "1/4" }
theorem fault_DanglingSub_2_0016_ok :
    fault_DanglingSub_2_0016.ok law_M0050065 (some law_J0120035) none = true := by
  decide +kernel

def fault_DanglingSub_2_0017 : Fault :=
  { kind := .danglingItem,
    srcLaw := "M0050065",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := some "J0120035",
    targetArt := some "13",
    evidence := .outOfRangeSub { artIdx := 12, artNo := "13" } "1/5" }
theorem fault_DanglingSub_2_0017_ok :
    fault_DanglingSub_2_0017.ok law_M0050065 (some law_J0120035) none = true := by
  decide +kernel

def fault_DanglingSub_2_0018 : Fault :=
  { kind := .danglingItem,
    srcLaw := "M0060037",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "M0060037",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 1, artNo := "2" } "1/1" }
theorem fault_DanglingSub_2_0018_ok :
    fault_DanglingSub_2_0018.ok law_M0060037 (some law_M0060037) none = true := by
  decide +kernel

def fault_DanglingSub_2_0019 : Fault :=
  { kind := .danglingItem,
    srcLaw := "M0060037",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "M0060037",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 1, artNo := "2" } "1/5" }
theorem fault_DanglingSub_2_0019_ok :
    fault_DanglingSub_2_0019.ok law_M0060037 (some law_M0060037) none = true := by
  decide +kernel

def fault_DanglingSub_2_0020 : Fault :=
  { kind := .danglingItem,
    srcLaw := "M0060037",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "M0060037",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 1, artNo := "2" } "1/5" }
theorem fault_DanglingSub_2_0020_ok :
    fault_DanglingSub_2_0020.ok law_M0060037 (some law_M0060037) none = true := by
  decide +kernel

def fault_DanglingSub_2_0021 : Fault :=
  { kind := .danglingItem,
    srcLaw := "M0070069",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "I0030047",
    targetArt := some "6",
    evidence := .outOfRangeSub { artIdx := 6, artNo := "6" } "1/4" }
theorem fault_DanglingSub_2_0021_ok :
    fault_DanglingSub_2_0021.ok law_M0070069 (some law_I0030047) none = true := by
  decide +kernel

def fault_DanglingSub_2_0022 : Fault :=
  { kind := .danglingItem,
    srcLaw := "M0090028",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0070031",
    targetArt := some "15",
    evidence := .outOfRangeSub { artIdx := 14, artNo := "15" } "1/7" }
theorem fault_DanglingSub_2_0022_ok :
    fault_DanglingSub_2_0022.ok law_M0090028 (some law_D0070031) none = true := by
  decide +kernel

def fault_DanglingSub_2_0023 : Fault :=
  { kind := .danglingItem,
    srcLaw := "M0090029",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "D0070031",
    targetArt := some "15",
    evidence := .outOfRangeSub { artIdx := 14, artNo := "15" } "1/7" }
theorem fault_DanglingSub_2_0023_ok :
    fault_DanglingSub_2_0023.ok law_M0090029 (some law_D0070031) none = true := by
  decide +kernel

def fault_DanglingSub_2_0024 : Fault :=
  { kind := .danglingItem,
    srcLaw := "M0090030",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "M0090030",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "5/1" }
theorem fault_DanglingSub_2_0024_ok :
    fault_DanglingSub_2_0024.ok law_M0090030 (some law_M0090030) none = true := by
  decide +kernel

def fault_DanglingSub_2_0025 : Fault :=
  { kind := .danglingItem,
    srcLaw := "M0090030",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "M0090030",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "5/2" }
theorem fault_DanglingSub_2_0025_ok :
    fault_DanglingSub_2_0025.ok law_M0090030 (some law_M0090030) none = true := by
  decide +kernel

def fault_DanglingSub_2_0026 : Fault :=
  { kind := .danglingItem,
    srcLaw := "M0130002",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := some "M0130002",
    targetArt := some "10",
    evidence := .outOfRangeSub { artIdx := 9, artNo := "10" } "1/1" }
theorem fault_DanglingSub_2_0026_ok :
    fault_DanglingSub_2_0026.ok law_M0130002 (some law_M0130002) none = true := by
  decide +kernel

def fault_DanglingSub_2_0027 : Fault :=
  { kind := .danglingItem,
    srcLaw := "M0130002",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := some "M0130002",
    targetArt := some "10",
    evidence := .outOfRangeSub { artIdx := 9, artNo := "10" } "1/2" }
theorem fault_DanglingSub_2_0027_ok :
    fault_DanglingSub_2_0027.ok law_M0130002 (some law_M0130002) none = true := by
  decide +kernel

def fault_DanglingSub_2_0028 : Fault :=
  { kind := .danglingItem,
    srcLaw := "M0130004",
    srcArt := "31",
    srcLoc := some { artIdx := 31, artNo := "31" },
    targetLaw := some "M0130004",
    targetArt := some "31",
    evidence := .outOfRangeSub { artIdx := 31, artNo := "31" } "1/3" }
theorem fault_DanglingSub_2_0028_ok :
    fault_DanglingSub_2_0028.ok law_M0130004 (some law_M0130004) none = true := by
  decide +kernel

def fault_DanglingSub_2_0029 : Fault :=
  { kind := .danglingItem,
    srcLaw := "M0130004",
    srcArt := "31",
    srcLoc := some { artIdx := 31, artNo := "31" },
    targetLaw := some "M0130004",
    targetArt := some "31",
    evidence := .outOfRangeSub { artIdx := 31, artNo := "31" } "1/4" }
theorem fault_DanglingSub_2_0029_ok :
    fault_DanglingSub_2_0029.ok law_M0130004 (some law_M0130004) none = true := by
  decide +kernel

def fault_DanglingSub_2_0030 : Fault :=
  { kind := .danglingItem,
    srcLaw := "M0130004",
    srcArt := "31",
    srcLoc := some { artIdx := 31, artNo := "31" },
    targetLaw := some "M0130004",
    targetArt := some "31",
    evidence := .outOfRangeSub { artIdx := 31, artNo := "31" } "1/5" }
theorem fault_DanglingSub_2_0030_ok :
    fault_DanglingSub_2_0030.ok law_M0130004 (some law_M0130004) none = true := by
  decide +kernel

def fault_DanglingSub_2_0031 : Fault :=
  { kind := .danglingItem,
    srcLaw := "M0130004",
    srcArt := "31",
    srcLoc := some { artIdx := 31, artNo := "31" },
    targetLaw := some "M0130004",
    targetArt := some "31",
    evidence := .outOfRangeSub { artIdx := 31, artNo := "31" } "1/6" }
theorem fault_DanglingSub_2_0031_ok :
    fault_DanglingSub_2_0031.ok law_M0130004 (some law_M0130004) none = true := by
  decide +kernel

def fault_DanglingSub_2_0032 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0030021",
    srcArt := "37",
    srcLoc := some { artIdx := 44, artNo := "37" },
    targetLaw := some "N0030021",
    targetArt := some "37",
    evidence := .outOfRangeSub { artIdx := 44, artNo := "37" } "1/3" }
theorem fault_DanglingSub_2_0032_ok :
    fault_DanglingSub_2_0032.ok law_N0030021 (some law_N0030021) none = true := by
  decide +kernel

def fault_DanglingSub_2_0033 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0060010",
    srcArt := "19",
    srcLoc := some { artIdx := 18, artNo := "19" },
    targetLaw := some "N0060010",
    targetArt := some "19",
    evidence := .outOfRangeSub { artIdx := 18, artNo := "19" } "1/6" }
theorem fault_DanglingSub_2_0033_ok :
    fault_DanglingSub_2_0033.ok law_N0060010 (some law_N0060010) none = true := by
  decide +kernel

def fault_DanglingSub_2_0034 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0060010",
    srcArt := "19",
    srcLoc := some { artIdx := 18, artNo := "19" },
    targetLaw := some "N0060010",
    targetArt := some "19",
    evidence := .outOfRangeSub { artIdx := 18, artNo := "19" } "1/7" }
theorem fault_DanglingSub_2_0034_ok :
    fault_DanglingSub_2_0034.ok law_N0060010 (some law_N0060010) none = true := by
  decide +kernel

def fault_DanglingSub_2_0035 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0060010",
    srcArt := "19",
    srcLoc := some { artIdx := 18, artNo := "19" },
    targetLaw := some "N0060010",
    targetArt := some "19",
    evidence := .outOfRangeSub { artIdx := 18, artNo := "19" } "1/8" }
theorem fault_DanglingSub_2_0035_ok :
    fault_DanglingSub_2_0035.ok law_N0060010 (some law_N0060010) none = true := by
  decide +kernel

def fault_DanglingSub_2_0036 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0060010",
    srcArt := "19",
    srcLoc := some { artIdx := 18, artNo := "19" },
    targetLaw := some "N0060010",
    targetArt := some "19",
    evidence := .outOfRangeSub { artIdx := 18, artNo := "19" } "1/9" }
theorem fault_DanglingSub_2_0036_ok :
    fault_DanglingSub_2_0036.ok law_N0060010 (some law_N0060010) none = true := by
  decide +kernel

def fault_DanglingSub_2_0037 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0060010",
    srcArt := "19",
    srcLoc := some { artIdx := 18, artNo := "19" },
    targetLaw := some "N0060010",
    targetArt := some "19",
    evidence := .outOfRangeSub { artIdx := 18, artNo := "19" } "1/10" }
theorem fault_DanglingSub_2_0037_ok :
    fault_DanglingSub_2_0037.ok law_N0060010 (some law_N0060010) none = true := by
  decide +kernel

def fault_DanglingSub_2_0038 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0060010",
    srcArt := "19",
    srcLoc := some { artIdx := 18, artNo := "19" },
    targetLaw := some "N0060010",
    targetArt := some "19",
    evidence := .outOfRangeSub { artIdx := 18, artNo := "19" } "1/11" }
theorem fault_DanglingSub_2_0038_ok :
    fault_DanglingSub_2_0038.ok law_N0060010 (some law_N0060010) none = true := by
  decide +kernel

def fault_DanglingSub_2_0039 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0060010",
    srcArt := "19",
    srcLoc := some { artIdx := 18, artNo := "19" },
    targetLaw := some "N0060010",
    targetArt := some "19",
    evidence := .outOfRangeSub { artIdx := 18, artNo := "19" } "1/12" }
theorem fault_DanglingSub_2_0039_ok :
    fault_DanglingSub_2_0039.ok law_N0060010 (some law_N0060010) none = true := by
  decide +kernel

def fault_DanglingSub_2_0040 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0060010",
    srcArt := "19",
    srcLoc := some { artIdx := 18, artNo := "19" },
    targetLaw := some "N0060010",
    targetArt := some "19",
    evidence := .outOfRangeSub { artIdx := 18, artNo := "19" } "1/13" }
theorem fault_DanglingSub_2_0040_ok :
    fault_DanglingSub_2_0040.ok law_N0060010 (some law_N0060010) none = true := by
  decide +kernel

def fault_DanglingSub_2_0041 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0060030",
    srcArt := "222",
    srcLoc := some { artIdx := 224, artNo := "222" },
    targetLaw := some "N0060030",
    targetArt := some "222",
    evidence := .outOfRangeSub { artIdx := 224, artNo := "222" } "1/1" }
theorem fault_DanglingSub_2_0041_ok :
    fault_DanglingSub_2_0041.ok law_N0060030 (some law_N0060030) none = true := by
  decide +kernel

def fault_DanglingSub_2_0042 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0060030",
    srcArt := "222",
    srcLoc := some { artIdx := 224, artNo := "222" },
    targetLaw := some "N0060030",
    targetArt := some "222",
    evidence := .outOfRangeSub { artIdx := 224, artNo := "222" } "1/2" }
theorem fault_DanglingSub_2_0042_ok :
    fault_DanglingSub_2_0042.ok law_N0060030 (some law_N0060030) none = true := by
  decide +kernel

def fault_DanglingSub_2_0043 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0060030",
    srcArt := "222",
    srcLoc := some { artIdx := 224, artNo := "222" },
    targetLaw := some "N0060030",
    targetArt := some "222",
    evidence := .outOfRangeSub { artIdx := 224, artNo := "222" } "1/3" }
theorem fault_DanglingSub_2_0043_ok :
    fault_DanglingSub_2_0043.ok law_N0060030 (some law_N0060030) none = true := by
  decide +kernel

def fault_DanglingSub_2_0044 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0060030",
    srcArt := "222",
    srcLoc := some { artIdx := 224, artNo := "222" },
    targetLaw := some "N0060030",
    targetArt := some "222",
    evidence := .outOfRangeSub { artIdx := 224, artNo := "222" } "1/4" }
theorem fault_DanglingSub_2_0044_ok :
    fault_DanglingSub_2_0044.ok law_N0060030 (some law_N0060030) none = true := by
  decide +kernel

def fault_DanglingSub_2_0045 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0060030",
    srcArt := "222",
    srcLoc := some { artIdx := 224, artNo := "222" },
    targetLaw := some "N0060030",
    targetArt := some "222",
    evidence := .outOfRangeSub { artIdx := 224, artNo := "222" } "1/5" }
theorem fault_DanglingSub_2_0045_ok :
    fault_DanglingSub_2_0045.ok law_N0060030 (some law_N0060030) none = true := by
  decide +kernel

def fault_DanglingSub_2_0046 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0060030",
    srcArt := "222",
    srcLoc := some { artIdx := 224, artNo := "222" },
    targetLaw := some "N0060030",
    targetArt := some "222",
    evidence := .outOfRangeSub { artIdx := 224, artNo := "222" } "1/6" }
theorem fault_DanglingSub_2_0046_ok :
    fault_DanglingSub_2_0046.ok law_N0060030 (some law_N0060030) none = true := by
  decide +kernel

def fault_DanglingSub_2_0047 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0060030",
    srcArt := "222",
    srcLoc := some { artIdx := 224, artNo := "222" },
    targetLaw := some "N0060030",
    targetArt := some "222",
    evidence := .outOfRangeSub { artIdx := 224, artNo := "222" } "1/7" }
theorem fault_DanglingSub_2_0047_ok :
    fault_DanglingSub_2_0047.ok law_N0060030 (some law_N0060030) none = true := by
  decide +kernel

def fault_DanglingSub_2_0048 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0060030",
    srcArt := "222",
    srcLoc := some { artIdx := 224, artNo := "222" },
    targetLaw := some "N0060030",
    targetArt := some "222",
    evidence := .outOfRangeSub { artIdx := 224, artNo := "222" } "1/8" }
theorem fault_DanglingSub_2_0048_ok :
    fault_DanglingSub_2_0048.ok law_N0060030 (some law_N0060030) none = true := by
  decide +kernel

def fault_DanglingSub_2_0049 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0060030",
    srcArt := "222",
    srcLoc := some { artIdx := 224, artNo := "222" },
    targetLaw := some "N0060030",
    targetArt := some "222",
    evidence := .outOfRangeSub { artIdx := 224, artNo := "222" } "1/9" }
theorem fault_DanglingSub_2_0049_ok :
    fault_DanglingSub_2_0049.ok law_N0060030 (some law_N0060030) none = true := by
  decide +kernel

def fault_DanglingSub_2_0050 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0060030",
    srcArt := "222",
    srcLoc := some { artIdx := 224, artNo := "222" },
    targetLaw := some "N0060030",
    targetArt := some "222",
    evidence := .outOfRangeSub { artIdx := 224, artNo := "222" } "1/10" }
theorem fault_DanglingSub_2_0050_ok :
    fault_DanglingSub_2_0050.ok law_N0060030 (some law_N0060030) none = true := by
  decide +kernel

def fault_DanglingSub_2_0051 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0060030",
    srcArt := "222",
    srcLoc := some { artIdx := 224, artNo := "222" },
    targetLaw := some "N0060030",
    targetArt := some "222",
    evidence := .outOfRangeSub { artIdx := 224, artNo := "222" } "1/11" }
theorem fault_DanglingSub_2_0051_ok :
    fault_DanglingSub_2_0051.ok law_N0060030 (some law_N0060030) none = true := by
  decide +kernel

def fault_DanglingSub_2_0052 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0060030",
    srcArt := "222",
    srcLoc := some { artIdx := 224, artNo := "222" },
    targetLaw := some "N0060030",
    targetArt := some "222",
    evidence := .outOfRangeSub { artIdx := 224, artNo := "222" } "1/12" }
theorem fault_DanglingSub_2_0052_ok :
    fault_DanglingSub_2_0052.ok law_N0060030 (some law_N0060030) none = true := by
  decide +kernel

def fault_DanglingSub_2_0053 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0060030",
    srcArt := "222",
    srcLoc := some { artIdx := 224, artNo := "222" },
    targetLaw := some "N0060030",
    targetArt := some "222",
    evidence := .outOfRangeSub { artIdx := 224, artNo := "222" } "1/13" }
theorem fault_DanglingSub_2_0053_ok :
    fault_DanglingSub_2_0053.ok law_N0060030 (some law_N0060030) none = true := by
  decide +kernel

def fault_DanglingSub_2_0054 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0060030",
    srcArt := "222",
    srcLoc := some { artIdx := 224, artNo := "222" },
    targetLaw := some "N0060030",
    targetArt := some "222",
    evidence := .outOfRangeSub { artIdx := 224, artNo := "222" } "1/14" }
theorem fault_DanglingSub_2_0054_ok :
    fault_DanglingSub_2_0054.ok law_N0060030 (some law_N0060030) none = true := by
  decide +kernel

def fault_DanglingSub_2_0055 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0060030",
    srcArt := "222",
    srcLoc := some { artIdx := 224, artNo := "222" },
    targetLaw := some "N0060030",
    targetArt := some "222",
    evidence := .outOfRangeSub { artIdx := 224, artNo := "222" } "1/15" }
theorem fault_DanglingSub_2_0055_ok :
    fault_DanglingSub_2_0055.ok law_N0060030 (some law_N0060030) none = true := by
  decide +kernel

def fault_DanglingSub_2_0056 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0060030",
    srcArt := "222",
    srcLoc := some { artIdx := 224, artNo := "222" },
    targetLaw := some "N0060030",
    targetArt := some "222",
    evidence := .outOfRangeSub { artIdx := 224, artNo := "222" } "1/16" }
theorem fault_DanglingSub_2_0056_ok :
    fault_DanglingSub_2_0056.ok law_N0060030 (some law_N0060030) none = true := by
  decide +kernel

def fault_DanglingSub_2_0057 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0060030",
    srcArt := "222",
    srcLoc := some { artIdx := 224, artNo := "222" },
    targetLaw := some "N0060030",
    targetArt := some "222",
    evidence := .outOfRangeSub { artIdx := 224, artNo := "222" } "1/17" }
theorem fault_DanglingSub_2_0057_ok :
    fault_DanglingSub_2_0057.ok law_N0060030 (some law_N0060030) none = true := by
  decide +kernel

def fault_DanglingSub_2_0058 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0060030",
    srcArt := "222",
    srcLoc := some { artIdx := 224, artNo := "222" },
    targetLaw := some "N0060030",
    targetArt := some "222",
    evidence := .outOfRangeSub { artIdx := 224, artNo := "222" } "1/18" }
theorem fault_DanglingSub_2_0058_ok :
    fault_DanglingSub_2_0058.ok law_N0060030 (some law_N0060030) none = true := by
  decide +kernel

def fault_DanglingSub_2_0059 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0060030",
    srcArt := "223",
    srcLoc := some { artIdx := 225, artNo := "223" },
    targetLaw := some "N0060030",
    targetArt := some "223",
    evidence := .outOfRangeSub { artIdx := 225, artNo := "223" } "1/4" }
theorem fault_DanglingSub_2_0059_ok :
    fault_DanglingSub_2_0059.ok law_N0060030 (some law_N0060030) none = true := by
  decide +kernel

def fault_DanglingSub_2_0060 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0060030",
    srcArt := "223",
    srcLoc := some { artIdx := 225, artNo := "223" },
    targetLaw := some "N0060030",
    targetArt := some "223",
    evidence := .outOfRangeSub { artIdx := 225, artNo := "223" } "1/5" }
theorem fault_DanglingSub_2_0060_ok :
    fault_DanglingSub_2_0060.ok law_N0060030 (some law_N0060030) none = true := by
  decide +kernel

def fault_DanglingSub_2_0061 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0060030",
    srcArt := "223",
    srcLoc := some { artIdx := 225, artNo := "223" },
    targetLaw := some "N0060030",
    targetArt := some "223",
    evidence := .outOfRangeSub { artIdx := 225, artNo := "223" } "1/6" }
theorem fault_DanglingSub_2_0061_ok :
    fault_DanglingSub_2_0061.ok law_N0060030 (some law_N0060030) none = true := by
  decide +kernel

def fault_DanglingSub_2_0062 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0060030",
    srcArt := "223",
    srcLoc := some { artIdx := 225, artNo := "223" },
    targetLaw := some "N0060030",
    targetArt := some "223",
    evidence := .outOfRangeSub { artIdx := 225, artNo := "223" } "1/7" }
theorem fault_DanglingSub_2_0062_ok :
    fault_DanglingSub_2_0062.ok law_N0060030 (some law_N0060030) none = true := by
  decide +kernel

def fault_DanglingSub_2_0063 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0060030",
    srcArt := "223",
    srcLoc := some { artIdx := 225, artNo := "223" },
    targetLaw := some "N0060030",
    targetArt := some "223",
    evidence := .outOfRangeSub { artIdx := 225, artNo := "223" } "1/8" }
theorem fault_DanglingSub_2_0063_ok :
    fault_DanglingSub_2_0063.ok law_N0060030 (some law_N0060030) none = true := by
  decide +kernel

def fault_DanglingSub_2_0064 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0060030",
    srcArt := "223",
    srcLoc := some { artIdx := 225, artNo := "223" },
    targetLaw := some "N0060030",
    targetArt := some "223",
    evidence := .outOfRangeSub { artIdx := 225, artNo := "223" } "1/9" }
theorem fault_DanglingSub_2_0064_ok :
    fault_DanglingSub_2_0064.ok law_N0060030 (some law_N0060030) none = true := by
  decide +kernel

def fault_DanglingSub_2_0065 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0060030",
    srcArt := "223",
    srcLoc := some { artIdx := 225, artNo := "223" },
    targetLaw := some "N0060030",
    targetArt := some "223",
    evidence := .outOfRangeSub { artIdx := 225, artNo := "223" } "1/10" }
theorem fault_DanglingSub_2_0065_ok :
    fault_DanglingSub_2_0065.ok law_N0060030 (some law_N0060030) none = true := by
  decide +kernel

def fault_DanglingSub_2_0066 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0060030",
    srcArt := "223",
    srcLoc := some { artIdx := 225, artNo := "223" },
    targetLaw := some "N0060030",
    targetArt := some "223",
    evidence := .outOfRangeSub { artIdx := 225, artNo := "223" } "1/11" }
theorem fault_DanglingSub_2_0066_ok :
    fault_DanglingSub_2_0066.ok law_N0060030 (some law_N0060030) none = true := by
  decide +kernel

def fault_DanglingSub_2_0067 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0060030",
    srcArt := "223",
    srcLoc := some { artIdx := 225, artNo := "223" },
    targetLaw := some "N0060030",
    targetArt := some "223",
    evidence := .outOfRangeSub { artIdx := 225, artNo := "223" } "1/12" }
theorem fault_DanglingSub_2_0067_ok :
    fault_DanglingSub_2_0067.ok law_N0060030 (some law_N0060030) none = true := by
  decide +kernel

def fault_DanglingSub_2_0068 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0060030",
    srcArt := "223",
    srcLoc := some { artIdx := 225, artNo := "223" },
    targetLaw := some "N0060030",
    targetArt := some "223",
    evidence := .outOfRangeSub { artIdx := 225, artNo := "223" } "1/13" }
theorem fault_DanglingSub_2_0068_ok :
    fault_DanglingSub_2_0068.ok law_N0060030 (some law_N0060030) none = true := by
  decide +kernel

def fault_DanglingSub_2_0069 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0060030",
    srcArt := "223",
    srcLoc := some { artIdx := 225, artNo := "223" },
    targetLaw := some "N0060030",
    targetArt := some "223",
    evidence := .outOfRangeSub { artIdx := 225, artNo := "223" } "1/14" }
theorem fault_DanglingSub_2_0069_ok :
    fault_DanglingSub_2_0069.ok law_N0060030 (some law_N0060030) none = true := by
  decide +kernel

def fault_DanglingSub_2_0070 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0060030",
    srcArt := "223",
    srcLoc := some { artIdx := 225, artNo := "223" },
    targetLaw := some "N0060030",
    targetArt := some "223",
    evidence := .outOfRangeSub { artIdx := 225, artNo := "223" } "1/15" }
theorem fault_DanglingSub_2_0070_ok :
    fault_DanglingSub_2_0070.ok law_N0060030 (some law_N0060030) none = true := by
  decide +kernel

def fault_DanglingSub_2_0071 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0060030",
    srcArt := "223",
    srcLoc := some { artIdx := 225, artNo := "223" },
    targetLaw := some "N0060030",
    targetArt := some "223",
    evidence := .outOfRangeSub { artIdx := 225, artNo := "223" } "1/16" }
theorem fault_DanglingSub_2_0071_ok :
    fault_DanglingSub_2_0071.ok law_N0060030 (some law_N0060030) none = true := by
  decide +kernel

def fault_DanglingSub_2_0072 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0060030",
    srcArt := "223",
    srcLoc := some { artIdx := 225, artNo := "223" },
    targetLaw := some "N0060030",
    targetArt := some "223",
    evidence := .outOfRangeSub { artIdx := 225, artNo := "223" } "1/17" }
theorem fault_DanglingSub_2_0072_ok :
    fault_DanglingSub_2_0072.ok law_N0060030 (some law_N0060030) none = true := by
  decide +kernel

def fault_DanglingSub_2_0073 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0060030",
    srcArt := "223",
    srcLoc := some { artIdx := 225, artNo := "223" },
    targetLaw := some "N0060030",
    targetArt := some "223",
    evidence := .outOfRangeSub { artIdx := 225, artNo := "223" } "1/18" }
theorem fault_DanglingSub_2_0073_ok :
    fault_DanglingSub_2_0073.ok law_N0060030 (some law_N0060030) none = true := by
  decide +kernel

def fault_DanglingSub_2_0074 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0060033",
    srcArt := "33",
    srcLoc := some { artIdx := 32, artNo := "33" },
    targetLaw := some "N0060033",
    targetArt := some "6",
    evidence := .recorded "「勞工作業環境監測實施辦法」第33條引用「勞工作業環境監測實施辦法」第6條細目 1/2（款／目），但目標條文該項中並無此款／目。" }
theorem fault_DanglingSub_2_0074_ok :
    fault_DanglingSub_2_0074.ok law_N0060033 (some law_N0060033) none = true := by
  decide +kernel

def fault_DanglingSub_2_0075 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0060033",
    srcArt := "33",
    srcLoc := some { artIdx := 32, artNo := "33" },
    targetLaw := some "N0060033",
    targetArt := some "33",
    evidence := .outOfRangeSub { artIdx := 32, artNo := "33" } "1/3" }
theorem fault_DanglingSub_2_0075_ok :
    fault_DanglingSub_2_0075.ok law_N0060033 (some law_N0060033) none = true := by
  decide +kernel

def fault_DanglingSub_2_0076 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0060033",
    srcArt := "33",
    srcLoc := some { artIdx := 32, artNo := "33" },
    targetLaw := some "N0060033",
    targetArt := some "33",
    evidence := .outOfRangeSub { artIdx := 32, artNo := "33" } "1/4" }
theorem fault_DanglingSub_2_0076_ok :
    fault_DanglingSub_2_0076.ok law_N0060033 (some law_N0060033) none = true := by
  decide +kernel

def fault_DanglingSub_2_0077 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0060055",
    srcArt := "75",
    srcLoc := some { artIdx := 74, artNo := "75" },
    targetLaw := some "N0060055",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "1/4" }
theorem fault_DanglingSub_2_0077_ok :
    fault_DanglingSub_2_0077.ok law_N0060055 (some law_N0060055) none = true := by
  decide +kernel

def fault_DanglingSub_2_0078 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0090023",
    srcArt := "19",
    srcLoc := some { artIdx := 18, artNo := "19" },
    targetLaw := some "N0090023",
    targetArt := some "19",
    evidence := .outOfRangeSub { artIdx := 18, artNo := "19" } "1/4" }
theorem fault_DanglingSub_2_0078_ok :
    fault_DanglingSub_2_0078.ok law_N0090023 (some law_N0090023) none = true := by
  decide +kernel

def fault_DanglingSub_2_0079 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0090023",
    srcArt := "19",
    srcLoc := some { artIdx := 18, artNo := "19" },
    targetLaw := some "N0090023",
    targetArt := some "19",
    evidence := .outOfRangeSub { artIdx := 18, artNo := "19" } "1/5" }
theorem fault_DanglingSub_2_0079_ok :
    fault_DanglingSub_2_0079.ok law_N0090023 (some law_N0090023) none = true := by
  decide +kernel

def fault_DanglingSub_2_0080 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0090023",
    srcArt := "19",
    srcLoc := some { artIdx := 18, artNo := "19" },
    targetLaw := some "N0090023",
    targetArt := some "19",
    evidence := .outOfRangeSub { artIdx := 18, artNo := "19" } "1/6" }
theorem fault_DanglingSub_2_0080_ok :
    fault_DanglingSub_2_0080.ok law_N0090023 (some law_N0090023) none = true := by
  decide +kernel

def fault_DanglingSub_2_0081 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0090064",
    srcArt := "31",
    srcLoc := some { artIdx := 30, artNo := "31" },
    targetLaw := some "N0090001",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "1/10" }
theorem fault_DanglingSub_2_0081_ok :
    fault_DanglingSub_2_0081.ok law_N0090064 (some law_N0090001) none = true := by
  decide +kernel

def fault_DanglingSub_2_0082 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0090064",
    srcArt := "33",
    srcLoc := some { artIdx := 32, artNo := "33" },
    targetLaw := some "N0090001",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "1/10" }
theorem fault_DanglingSub_2_0082_ok :
    fault_DanglingSub_2_0082.ok law_N0090064 (some law_N0090001) none = true := by
  decide +kernel

def fault_DanglingSub_2_0083 : Fault :=
  { kind := .danglingItem,
    srcLaw := "N0090064",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := some "N0090064",
    targetArt := some "8",
    evidence := .outOfRangeSub { artIdx := 7, artNo := "8" } "1/10" }
theorem fault_DanglingSub_2_0083_ok :
    fault_DanglingSub_2_0083.ok law_N0090064 (some law_N0090064) none = true := by
  decide +kernel

def fault_DanglingSub_2_0084 : Fault :=
  { kind := .danglingItem,
    srcLaw := "O0020068",
    srcArt := "28",
    srcLoc := some { artIdx := 27, artNo := "28" },
    targetLaw := some "O0020068",
    targetArt := some "28",
    evidence := .recorded "「固定污染源空氣污染物連續自動監測設施管理辦法」第28條引用「固定污染源空氣污染物連續自動監測設施管理辦法」第28條細目 1/2（款／目），但目標條文該項中並無此款／目。" }
theorem fault_DanglingSub_2_0084_ok :
    fault_DanglingSub_2_0084.ok law_O0020068 (some law_O0020068) none = true := by
  decide +kernel

def fault_DanglingSub_2_0085 : Fault :=
  { kind := .danglingItem,
    srcLaw := "O0020074",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "O0020074",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "2/2" }
theorem fault_DanglingSub_2_0085_ok :
    fault_DanglingSub_2_0085.ok law_O0020074 (some law_O0020074) none = true := by
  decide +kernel

def fault_DanglingSub_2_0086 : Fault :=
  { kind := .danglingItem,
    srcLaw := "O0020127",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "O0020127",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "1/1" }
theorem fault_DanglingSub_2_0086_ok :
    fault_DanglingSub_2_0086.ok law_O0020127 (some law_O0020127) none = true := by
  decide +kernel

def fault_DanglingSub_2_0087 : Fault :=
  { kind := .danglingItem,
    srcLaw := "O0040054",
    srcArt := "49-6",
    srcLoc := some { artIdx := 56, artNo := "49-6" },
    targetLaw := some "O0040054",
    targetArt := some "49-6",
    evidence := .outOfRangeSub { artIdx := 56, artNo := "49-6" } "1/5" }
theorem fault_DanglingSub_2_0087_ok :
    fault_DanglingSub_2_0087.ok law_O0040054 (some law_O0040054) none = true := by
  decide +kernel

def fault_DanglingSub_2_0088 : Fault :=
  { kind := .danglingItem,
    srcLaw := "O0050057",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := some "O0050057",
    targetArt := some "7",
    evidence := .outOfRangeSub { artIdx := 6, artNo := "7" } "3/9" }
theorem fault_DanglingSub_2_0088_ok :
    fault_DanglingSub_2_0088.ok law_O0050057 (some law_O0050057) none = true := by
  decide +kernel

def fault_DanglingSub_2_0089 : Fault :=
  { kind := .danglingItem,
    srcLaw := "O0050076",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "O0050076",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 1, artNo := "2" } "1/3" }
theorem fault_DanglingSub_2_0089_ok :
    fault_DanglingSub_2_0089.ok law_O0050076 (some law_O0050076) none = true := by
  decide +kernel

def fault_DanglingSub_2_0090 : Fault :=
  { kind := .danglingItem,
    srcLaw := "O0050076",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "O0050076",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 1, artNo := "2" } "1/4" }
theorem fault_DanglingSub_2_0090_ok :
    fault_DanglingSub_2_0090.ok law_O0050076 (some law_O0050076) none = true := by
  decide +kernel

def fault_DanglingSub_2_0091 : Fault :=
  { kind := .danglingItem,
    srcLaw := "P0010003",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "P0050008",
    targetArt := some "9",
    evidence := .outOfRangeSub { artIdx := 8, artNo := "9" } "1/1" }
theorem fault_DanglingSub_2_0091_ok :
    fault_DanglingSub_2_0091.ok law_P0010003 (some law_P0050008) none = true := by
  decide +kernel

def fault_DanglingSub_2_0092 : Fault :=
  { kind := .danglingItem,
    srcLaw := "P0050051",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "P0050051",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 1, artNo := "2" } "1/10" }
theorem fault_DanglingSub_2_0092_ok :
    fault_DanglingSub_2_0092.ok law_P0050051 (some law_P0050051) none = true := by
  decide +kernel

def fault_DanglingSub_2_0093 : Fault :=
  { kind := .danglingItem,
    srcLaw := "P0050051",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "P0050051",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 1, artNo := "2" } "1/11" }
theorem fault_DanglingSub_2_0093_ok :
    fault_DanglingSub_2_0093.ok law_P0050051 (some law_P0050051) none = true := by
  decide +kernel

def fault_DanglingSub_2_0094 : Fault :=
  { kind := .danglingItem,
    srcLaw := "R0030036",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := some "R0030036",
    targetArt := some "9",
    evidence := .outOfRangeSub { artIdx := 8, artNo := "9" } "1/4" }
theorem fault_DanglingSub_2_0094_ok :
    fault_DanglingSub_2_0094.ok law_R0030036 (some law_R0030036) none = true := by
  decide +kernel

def fault_DanglingSub_2_0095 : Fault :=
  { kind := .danglingItem,
    srcLaw := "R0030036",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := some "R0030036",
    targetArt := some "9",
    evidence := .outOfRangeSub { artIdx := 8, artNo := "9" } "1/5" }
theorem fault_DanglingSub_2_0095_ok :
    fault_DanglingSub_2_0095.ok law_R0030036 (some law_R0030036) none = true := by
  decide +kernel

def fault_DanglingSub_2_0096 : Fault :=
  { kind := .danglingItem,
    srcLaw := "R0040044",
    srcArt := "13",
    srcLoc := some { artIdx := 12, artNo := "13" },
    targetLaw := some "R0040044",
    targetArt := some "13",
    evidence := .outOfRangeSub { artIdx := 12, artNo := "13" } "1/1" }
theorem fault_DanglingSub_2_0096_ok :
    fault_DanglingSub_2_0096.ok law_R0040044 (some law_R0040044) none = true := by
  decide +kernel

def fault_DanglingSub_2_0097 : Fault :=
  { kind := .danglingItem,
    srcLaw := "R0040044",
    srcArt := "13",
    srcLoc := some { artIdx := 12, artNo := "13" },
    targetLaw := some "R0040044",
    targetArt := some "13",
    evidence := .outOfRangeSub { artIdx := 12, artNo := "13" } "1/2" }
theorem fault_DanglingSub_2_0097_ok :
    fault_DanglingSub_2_0097.ok law_R0040044 (some law_R0040044) none = true := by
  decide +kernel

def fault_DanglingSub_2_0098 : Fault :=
  { kind := .danglingItem,
    srcLaw := "R0040049",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := some "R0040049",
    targetArt := some "11",
    evidence := .outOfRangeSub { artIdx := 10, artNo := "11" } "1/1" }
theorem fault_DanglingSub_2_0098_ok :
    fault_DanglingSub_2_0098.ok law_R0040049 (some law_R0040049) none = true := by
  decide +kernel

def fault_DanglingSub_2_0099 : Fault :=
  { kind := .danglingItem,
    srcLaw := "R0040049",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := some "R0040049",
    targetArt := some "11",
    evidence := .outOfRangeSub { artIdx := 10, artNo := "11" } "1/2" }
theorem fault_DanglingSub_2_0099_ok :
    fault_DanglingSub_2_0099.ok law_R0040049 (some law_R0040049) none = true := by
  decide +kernel

def fault_DanglingSub_2_0100 : Fault :=
  { kind := .danglingItem,
    srcLaw := "R0040049",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := some "R0040049",
    targetArt := some "9",
    evidence := .outOfRangeSub { artIdx := 8, artNo := "9" } "1/1" }
theorem fault_DanglingSub_2_0100_ok :
    fault_DanglingSub_2_0100.ok law_R0040049 (some law_R0040049) none = true := by
  decide +kernel

def fault_DanglingSub_2_0101 : Fault :=
  { kind := .danglingItem,
    srcLaw := "R0040049",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := some "R0040049",
    targetArt := some "9",
    evidence := .outOfRangeSub { artIdx := 8, artNo := "9" } "1/2" }
theorem fault_DanglingSub_2_0101_ok :
    fault_DanglingSub_2_0101.ok law_R0040049 (some law_R0040049) none = true := by
  decide +kernel

def fault_DanglingSub_2_0102 : Fault :=
  { kind := .danglingItem,
    srcLaw := "R0040049",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := some "R0040049",
    targetArt := some "9",
    evidence := .outOfRangeSub { artIdx := 8, artNo := "9" } "1/3" }
theorem fault_DanglingSub_2_0102_ok :
    fault_DanglingSub_2_0102.ok law_R0040049 (some law_R0040049) none = true := by
  decide +kernel

def fault_DanglingSub_2_0103 : Fault :=
  { kind := .danglingItem,
    srcLaw := "R0040054",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := some "R0040054",
    targetArt := some "9",
    evidence := .outOfRangeSub { artIdx := 8, artNo := "9" } "1/1" }
theorem fault_DanglingSub_2_0103_ok :
    fault_DanglingSub_2_0103.ok law_R0040054 (some law_R0040054) none = true := by
  decide +kernel

def fault_DanglingSub_2_0104 : Fault :=
  { kind := .danglingItem,
    srcLaw := "R0040054",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := some "R0040054",
    targetArt := some "9",
    evidence := .outOfRangeSub { artIdx := 8, artNo := "9" } "1/2" }
theorem fault_DanglingSub_2_0104_ok :
    fault_DanglingSub_2_0104.ok law_R0040054 (some law_R0040054) none = true := by
  decide +kernel

def fault_DanglingSub_2_0105 : Fault :=
  { kind := .danglingItem,
    srcLaw := "R0040065",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "R0040065",
    targetArt := some "6",
    evidence := .outOfRangeSub { artIdx := 5, artNo := "6" } "1/1" }
theorem fault_DanglingSub_2_0105_ok :
    fault_DanglingSub_2_0105.ok law_R0040065 (some law_R0040065) none = true := by
  decide +kernel

def fault_DanglingSub_2_0106 : Fault :=
  { kind := .danglingItem,
    srcLaw := "R0040065",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "R0040065",
    targetArt := some "6",
    evidence := .outOfRangeSub { artIdx := 5, artNo := "6" } "1/2" }
theorem fault_DanglingSub_2_0106_ok :
    fault_DanglingSub_2_0106.ok law_R0040065 (some law_R0040065) none = true := by
  decide +kernel

def fault_DanglingSub_2_0107 : Fault :=
  { kind := .danglingItem,
    srcLaw := "R0040065",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "R0040065",
    targetArt := some "6",
    evidence := .outOfRangeSub { artIdx := 5, artNo := "6" } "1/3" }
theorem fault_DanglingSub_2_0107_ok :
    fault_DanglingSub_2_0107.ok law_R0040065 (some law_R0040065) none = true := by
  decide +kernel

def fault_DanglingSub_2_0108 : Fault :=
  { kind := .danglingItem,
    srcLaw := "R0040065",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "R0040065",
    targetArt := some "6",
    evidence := .outOfRangeSub { artIdx := 5, artNo := "6" } "1/4" }
theorem fault_DanglingSub_2_0108_ok :
    fault_DanglingSub_2_0108.ok law_R0040065 (some law_R0040065) none = true := by
  decide +kernel

def fault_DanglingSub_2_0109 : Fault :=
  { kind := .danglingItem,
    srcLaw := "S0020006",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "S0020006",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "1/2" }
theorem fault_DanglingSub_2_0109_ok :
    fault_DanglingSub_2_0109.ok law_S0020006 (some law_S0020006) none = true := by
  decide +kernel

def fault_DanglingSub_2_0110 : Fault :=
  { kind := .danglingItem,
    srcLaw := "S0020037",
    srcArt := "19",
    srcLoc := some { artIdx := 20, artNo := "19" },
    targetLaw := some "S0020037",
    targetArt := some "19",
    evidence := .outOfRangeSub { artIdx := 20, artNo := "19" } "1/4" }
theorem fault_DanglingSub_2_0110_ok :
    fault_DanglingSub_2_0110.ok law_S0020037 (some law_S0020037) none = true := by
  decide +kernel

def fault_DanglingSub_2_0111 : Fault :=
  { kind := .danglingItem,
    srcLaw := "S0020037",
    srcArt := "19",
    srcLoc := some { artIdx := 20, artNo := "19" },
    targetLaw := some "S0020037",
    targetArt := some "19",
    evidence := .outOfRangeSub { artIdx := 20, artNo := "19" } "1/5" }
theorem fault_DanglingSub_2_0111_ok :
    fault_DanglingSub_2_0111.ok law_S0020037 (some law_S0020037) none = true := by
  decide +kernel

def fault_DanglingSub_2_0112 : Fault :=
  { kind := .danglingItem,
    srcLaw := "S0020037",
    srcArt := "19",
    srcLoc := some { artIdx := 20, artNo := "19" },
    targetLaw := some "S0020037",
    targetArt := some "19",
    evidence := .outOfRangeSub { artIdx := 20, artNo := "19" } "1/6" }
theorem fault_DanglingSub_2_0112_ok :
    fault_DanglingSub_2_0112.ok law_S0020037 (some law_S0020037) none = true := by
  decide +kernel

def fault_DanglingSub_2_0113 : Fault :=
  { kind := .danglingItem,
    srcLaw := "S0020037",
    srcArt := "19",
    srcLoc := some { artIdx := 20, artNo := "19" },
    targetLaw := some "S0020037",
    targetArt := some "19",
    evidence := .outOfRangeSub { artIdx := 20, artNo := "19" } "1/7" }
theorem fault_DanglingSub_2_0113_ok :
    fault_DanglingSub_2_0113.ok law_S0020037 (some law_S0020037) none = true := by
  decide +kernel

def fault_DanglingSub_2_0114 : Fault :=
  { kind := .danglingItem,
    srcLaw := "S0020037",
    srcArt := "19",
    srcLoc := some { artIdx := 20, artNo := "19" },
    targetLaw := some "S0020037",
    targetArt := some "19",
    evidence := .outOfRangeSub { artIdx := 20, artNo := "19" } "1/8" }
theorem fault_DanglingSub_2_0114_ok :
    fault_DanglingSub_2_0114.ok law_S0020037 (some law_S0020037) none = true := by
  decide +kernel

def fault_DanglingSub_2_0115 : Fault :=
  { kind := .danglingItem,
    srcLaw := "S0020040",
    srcArt := "19",
    srcLoc := some { artIdx := 20, artNo := "19" },
    targetLaw := some "S0020040",
    targetArt := some "19",
    evidence := .outOfRangeSub { artIdx := 20, artNo := "19" } "1/4" }
theorem fault_DanglingSub_2_0115_ok :
    fault_DanglingSub_2_0115.ok law_S0020040 (some law_S0020040) none = true := by
  decide +kernel

def fault_DanglingSub_2_0116 : Fault :=
  { kind := .danglingItem,
    srcLaw := "S0020040",
    srcArt := "19",
    srcLoc := some { artIdx := 20, artNo := "19" },
    targetLaw := some "S0020040",
    targetArt := some "19",
    evidence := .outOfRangeSub { artIdx := 20, artNo := "19" } "1/5" }
theorem fault_DanglingSub_2_0116_ok :
    fault_DanglingSub_2_0116.ok law_S0020040 (some law_S0020040) none = true := by
  decide +kernel

def fault_DanglingSub_2_0117 : Fault :=
  { kind := .danglingItem,
    srcLaw := "S0020040",
    srcArt := "19",
    srcLoc := some { artIdx := 20, artNo := "19" },
    targetLaw := some "S0020040",
    targetArt := some "19",
    evidence := .outOfRangeSub { artIdx := 20, artNo := "19" } "1/6" }
theorem fault_DanglingSub_2_0117_ok :
    fault_DanglingSub_2_0117.ok law_S0020040 (some law_S0020040) none = true := by
  decide +kernel

def fault_DanglingSub_2_0118 : Fault :=
  { kind := .danglingItem,
    srcLaw := "S0020040",
    srcArt := "19",
    srcLoc := some { artIdx := 20, artNo := "19" },
    targetLaw := some "S0020040",
    targetArt := some "19",
    evidence := .outOfRangeSub { artIdx := 20, artNo := "19" } "1/7" }
theorem fault_DanglingSub_2_0118_ok :
    fault_DanglingSub_2_0118.ok law_S0020040 (some law_S0020040) none = true := by
  decide +kernel

def fault_DanglingSub_2_0119 : Fault :=
  { kind := .danglingItem,
    srcLaw := "S0020040",
    srcArt := "19",
    srcLoc := some { artIdx := 20, artNo := "19" },
    targetLaw := some "S0020040",
    targetArt := some "19",
    evidence := .outOfRangeSub { artIdx := 20, artNo := "19" } "1/8" }
theorem fault_DanglingSub_2_0119_ok :
    fault_DanglingSub_2_0119.ok law_S0020040 (some law_S0020040) none = true := by
  decide +kernel

def fault_DanglingSub_2_0120 : Fault :=
  { kind := .danglingItem,
    srcLaw := "S0020041",
    srcArt := "19",
    srcLoc := some { artIdx := 20, artNo := "19" },
    targetLaw := some "S0020041",
    targetArt := some "19",
    evidence := .outOfRangeSub { artIdx := 20, artNo := "19" } "1/4" }
theorem fault_DanglingSub_2_0120_ok :
    fault_DanglingSub_2_0120.ok law_S0020041 (some law_S0020041) none = true := by
  decide +kernel

def fault_DanglingSub_2_0121 : Fault :=
  { kind := .danglingItem,
    srcLaw := "S0020041",
    srcArt := "19",
    srcLoc := some { artIdx := 20, artNo := "19" },
    targetLaw := some "S0020041",
    targetArt := some "19",
    evidence := .outOfRangeSub { artIdx := 20, artNo := "19" } "1/5" }
theorem fault_DanglingSub_2_0121_ok :
    fault_DanglingSub_2_0121.ok law_S0020041 (some law_S0020041) none = true := by
  decide +kernel

def fault_DanglingSub_2_0122 : Fault :=
  { kind := .danglingItem,
    srcLaw := "S0020041",
    srcArt := "19",
    srcLoc := some { artIdx := 20, artNo := "19" },
    targetLaw := some "S0020041",
    targetArt := some "19",
    evidence := .outOfRangeSub { artIdx := 20, artNo := "19" } "1/6" }
theorem fault_DanglingSub_2_0122_ok :
    fault_DanglingSub_2_0122.ok law_S0020041 (some law_S0020041) none = true := by
  decide +kernel

def fault_DanglingSub_2_0123 : Fault :=
  { kind := .danglingItem,
    srcLaw := "S0020041",
    srcArt := "19",
    srcLoc := some { artIdx := 20, artNo := "19" },
    targetLaw := some "S0020041",
    targetArt := some "19",
    evidence := .outOfRangeSub { artIdx := 20, artNo := "19" } "1/7" }
theorem fault_DanglingSub_2_0123_ok :
    fault_DanglingSub_2_0123.ok law_S0020041 (some law_S0020041) none = true := by
  decide +kernel

def fault_DanglingSub_2_0124 : Fault :=
  { kind := .danglingItem,
    srcLaw := "S0020041",
    srcArt := "19",
    srcLoc := some { artIdx := 20, artNo := "19" },
    targetLaw := some "S0020041",
    targetArt := some "19",
    evidence := .outOfRangeSub { artIdx := 20, artNo := "19" } "1/8" }
theorem fault_DanglingSub_2_0124_ok :
    fault_DanglingSub_2_0124.ok law_S0020041 (some law_S0020041) none = true := by
  decide +kernel

def fault_DanglingSub_2_0125 : Fault :=
  { kind := .danglingItem,
    srcLaw := "S0020044",
    srcArt := "19",
    srcLoc := some { artIdx := 20, artNo := "19" },
    targetLaw := some "S0020044",
    targetArt := some "19",
    evidence := .outOfRangeSub { artIdx := 20, artNo := "19" } "1/4" }
theorem fault_DanglingSub_2_0125_ok :
    fault_DanglingSub_2_0125.ok law_S0020044 (some law_S0020044) none = true := by
  decide +kernel

def fault_DanglingSub_2_0126 : Fault :=
  { kind := .danglingItem,
    srcLaw := "S0020044",
    srcArt := "19",
    srcLoc := some { artIdx := 20, artNo := "19" },
    targetLaw := some "S0020044",
    targetArt := some "19",
    evidence := .outOfRangeSub { artIdx := 20, artNo := "19" } "1/5" }
theorem fault_DanglingSub_2_0126_ok :
    fault_DanglingSub_2_0126.ok law_S0020044 (some law_S0020044) none = true := by
  decide +kernel

def fault_DanglingSub_2_0127 : Fault :=
  { kind := .danglingItem,
    srcLaw := "S0020044",
    srcArt := "19",
    srcLoc := some { artIdx := 20, artNo := "19" },
    targetLaw := some "S0020044",
    targetArt := some "19",
    evidence := .outOfRangeSub { artIdx := 20, artNo := "19" } "1/6" }
theorem fault_DanglingSub_2_0127_ok :
    fault_DanglingSub_2_0127.ok law_S0020044 (some law_S0020044) none = true := by
  decide +kernel

def fault_DanglingSub_2_0128 : Fault :=
  { kind := .danglingItem,
    srcLaw := "S0020044",
    srcArt := "19",
    srcLoc := some { artIdx := 20, artNo := "19" },
    targetLaw := some "S0020044",
    targetArt := some "19",
    evidence := .outOfRangeSub { artIdx := 20, artNo := "19" } "1/7" }
theorem fault_DanglingSub_2_0128_ok :
    fault_DanglingSub_2_0128.ok law_S0020044 (some law_S0020044) none = true := by
  decide +kernel

def fault_DanglingSub_2_0129 : Fault :=
  { kind := .danglingItem,
    srcLaw := "S0020044",
    srcArt := "19",
    srcLoc := some { artIdx := 20, artNo := "19" },
    targetLaw := some "S0020044",
    targetArt := some "19",
    evidence := .outOfRangeSub { artIdx := 20, artNo := "19" } "1/8" }
theorem fault_DanglingSub_2_0129_ok :
    fault_DanglingSub_2_0129.ok law_S0020044 (some law_S0020044) none = true := by
  decide +kernel

def fault_DanglingSub_2_0130 : Fault :=
  { kind := .danglingItem,
    srcLaw := "S0020056",
    srcArt := "19",
    srcLoc := some { artIdx := 20, artNo := "19" },
    targetLaw := some "S0020056",
    targetArt := some "19",
    evidence := .outOfRangeSub { artIdx := 20, artNo := "19" } "1/4" }
theorem fault_DanglingSub_2_0130_ok :
    fault_DanglingSub_2_0130.ok law_S0020056 (some law_S0020056) none = true := by
  decide +kernel

def fault_DanglingSub_2_0131 : Fault :=
  { kind := .danglingItem,
    srcLaw := "S0020056",
    srcArt := "19",
    srcLoc := some { artIdx := 20, artNo := "19" },
    targetLaw := some "S0020056",
    targetArt := some "19",
    evidence := .outOfRangeSub { artIdx := 20, artNo := "19" } "1/5" }
theorem fault_DanglingSub_2_0131_ok :
    fault_DanglingSub_2_0131.ok law_S0020056 (some law_S0020056) none = true := by
  decide +kernel

def fault_DanglingSub_2_0132 : Fault :=
  { kind := .danglingItem,
    srcLaw := "S0020056",
    srcArt := "19",
    srcLoc := some { artIdx := 20, artNo := "19" },
    targetLaw := some "S0020056",
    targetArt := some "19",
    evidence := .outOfRangeSub { artIdx := 20, artNo := "19" } "1/6" }
theorem fault_DanglingSub_2_0132_ok :
    fault_DanglingSub_2_0132.ok law_S0020056 (some law_S0020056) none = true := by
  decide +kernel

def fault_DanglingSub_2_0133 : Fault :=
  { kind := .danglingItem,
    srcLaw := "S0020056",
    srcArt := "19",
    srcLoc := some { artIdx := 20, artNo := "19" },
    targetLaw := some "S0020056",
    targetArt := some "19",
    evidence := .outOfRangeSub { artIdx := 20, artNo := "19" } "1/7" }
theorem fault_DanglingSub_2_0133_ok :
    fault_DanglingSub_2_0133.ok law_S0020056 (some law_S0020056) none = true := by
  decide +kernel

def fault_DanglingSub_2_0134 : Fault :=
  { kind := .danglingItem,
    srcLaw := "S0020056",
    srcArt := "19",
    srcLoc := some { artIdx := 20, artNo := "19" },
    targetLaw := some "S0020056",
    targetArt := some "19",
    evidence := .outOfRangeSub { artIdx := 20, artNo := "19" } "1/8" }
theorem fault_DanglingSub_2_0134_ok :
    fault_DanglingSub_2_0134.ok law_S0020056 (some law_S0020056) none = true := by
  decide +kernel

def fault_DanglingSub_2_0135 : Fault :=
  { kind := .danglingItem,
    srcLaw := "S0040002",
    srcArt := "13",
    srcLoc := some { artIdx := 13, artNo := "13" },
    targetLaw := some "S0040001",
    targetArt := some "12",
    evidence := .outOfRangeSub { artIdx := 11, artNo := "12" } "1/1" }
theorem fault_DanglingSub_2_0135_ok :
    fault_DanglingSub_2_0135.ok law_S0040002 (some law_S0040001) none = true := by
  decide +kernel

def fault_DanglingSub_2_0136 : Fault :=
  { kind := .danglingItem,
    srcLaw := "S0040002",
    srcArt := "14",
    srcLoc := some { artIdx := 14, artNo := "14" },
    targetLaw := some "S0040001",
    targetArt := some "12",
    evidence := .outOfRangeSub { artIdx := 11, artNo := "12" } "1/2" }
theorem fault_DanglingSub_2_0136_ok :
    fault_DanglingSub_2_0136.ok law_S0040002 (some law_S0040001) none = true := by
  decide +kernel

def fault_DanglingSub_2_0137 : Fault :=
  { kind := .danglingItem,
    srcLaw := "S0040002",
    srcArt := "15",
    srcLoc := some { artIdx := 15, artNo := "15" },
    targetLaw := some "S0040001",
    targetArt := some "12",
    evidence := .outOfRangeSub { artIdx := 11, artNo := "12" } "1/1" }
theorem fault_DanglingSub_2_0137_ok :
    fault_DanglingSub_2_0137.ok law_S0040002 (some law_S0040001) none = true := by
  decide +kernel

def fault_DanglingSub_2_0138 : Fault :=
  { kind := .danglingItem,
    srcLaw := "S0070002",
    srcArt := "82-1",
    srcLoc := some { artIdx := 82, artNo := "82-1" },
    targetLaw := some "S0070002",
    targetArt := some "82-1",
    evidence := .outOfRangeSub { artIdx := 82, artNo := "82-1" } "1/2" }
theorem fault_DanglingSub_2_0138_ok :
    fault_DanglingSub_2_0138.ok law_S0070002 (some law_S0070002) none = true := by
  decide +kernel

def fault_DanglingSub_2_0139 : Fault :=
  { kind := .danglingItem,
    srcLaw := "S0080020",
    srcArt := "55",
    srcLoc := some { artIdx := 54, artNo := "55" },
    targetLaw := some "S0080020",
    targetArt := some "55",
    evidence := .recorded "「政務人員退職撫卹條例施行細則」第55條引用「政務人員退職撫卹條例施行細則」第55條細目 1/4（款／目），但目標條文該項中並無此款／目。" }
theorem fault_DanglingSub_2_0139_ok :
    fault_DanglingSub_2_0139.ok law_S0080020 (some law_S0080020) none = true := by
  decide +kernel

def fault_DanglingSub_2_0140 : Fault :=
  { kind := .danglingItem,
    srcLaw := "S0080032",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "A0030268",
    targetArt := some "32",
    evidence := .outOfRangeSub { artIdx := 31, artNo := "32" } "1/3" }
theorem fault_DanglingSub_2_0140_ok :
    fault_DanglingSub_2_0140.ok law_S0080032 (some law_A0030268) none = true := by
  decide +kernel

def fault_DanglingSub_2_0141 : Fault :=
  { kind := .danglingItem,
    srcLaw := "S0080032",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "A0030268",
    targetArt := some "32",
    evidence := .outOfRangeSub { artIdx := 31, artNo := "32" } "1/4" }
theorem fault_DanglingSub_2_0141_ok :
    fault_DanglingSub_2_0141.ok law_S0080032 (some law_A0030268) none = true := by
  decide +kernel

def fault_DanglingSub_2_0142 : Fault :=
  { kind := .danglingItem,
    srcLaw := "S0080032",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "A0030268",
    targetArt := some "32",
    evidence := .outOfRangeSub { artIdx := 31, artNo := "32" } "1/5" }
theorem fault_DanglingSub_2_0142_ok :
    fault_DanglingSub_2_0142.ok law_S0080032 (some law_A0030268) none = true := by
  decide +kernel

def fault_DanglingSub_2_0143 : Fault :=
  { kind := .danglingItem,
    srcLaw := "S0080035",
    srcArt := "108",
    srcLoc := some { artIdx := 108, artNo := "108" },
    targetLaw := some "S0080035",
    targetArt := some "108",
    evidence := .outOfRangeSub { artIdx := 108, artNo := "108" } "1/2" }
theorem fault_DanglingSub_2_0143_ok :
    fault_DanglingSub_2_0143.ok law_S0080035 (some law_S0080035) none = true := by
  decide +kernel

def fault_DanglingSub_2_0144 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "A0010074",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0010074",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 1, artNo := "2" } "3" }
theorem fault_DanglingSub_2_0144_ok :
    fault_DanglingSub_2_0144.ok law_A0010074 (some law_A0010074) none = true := by
  decide +kernel

def fault_DanglingSub_2_0145 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "A0010078",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0010078",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 1, artNo := "2" } "3" }
theorem fault_DanglingSub_2_0145_ok :
    fault_DanglingSub_2_0145.ok law_A0010078 (some law_A0010078) none = true := by
  decide +kernel

def fault_DanglingSub_2_0146 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "A0020011",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0000002",
    targetArt := some "1",
    evidence := .outOfRangeSub { artIdx := 0, artNo := "1" } "5" }
theorem fault_DanglingSub_2_0146_ok :
    fault_DanglingSub_2_0146.ok law_A0020011 (some law_A0000002) none = true := by
  decide +kernel

def fault_DanglingSub_2_0147 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "A0020011",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0000002",
    targetArt := some "1",
    evidence := .outOfRangeSub { artIdx := 0, artNo := "1" } "8" }
theorem fault_DanglingSub_2_0147_ok :
    fault_DanglingSub_2_0147.ok law_A0020011 (some law_A0000002) none = true := by
  decide +kernel

def fault_DanglingSub_2_0148 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "A0020015",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0020015",
    targetArt := some "1",
    evidence := .outOfRangeSub { artIdx := 0, artNo := "1" } "4" }
theorem fault_DanglingSub_2_0148_ok :
    fault_DanglingSub_2_0148.ok law_A0020015 (some law_A0020015) none = true := by
  decide +kernel

def fault_DanglingSub_2_0149 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "A0020016",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0000002",
    targetArt := some "1",
    evidence := .outOfRangeSub { artIdx := 0, artNo := "1" } "7" }
theorem fault_DanglingSub_2_0149_ok :
    fault_DanglingSub_2_0149.ok law_A0020016 (some law_A0000002) none = true := by
  decide +kernel

def fault_DanglingSub_2_0150 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "A0020016",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0000002",
    targetArt := some "1",
    evidence := .outOfRangeSub { artIdx := 0, artNo := "1" } "8" }
theorem fault_DanglingSub_2_0150_ok :
    fault_DanglingSub_2_0150.ok law_A0020016 (some law_A0000002) none = true := by
  decide +kernel

def fault_DanglingSub_2_0151 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "A0020018",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0000002",
    targetArt := some "1",
    evidence := .outOfRangeSub { artIdx := 0, artNo := "1" } "3" }
theorem fault_DanglingSub_2_0151_ok :
    fault_DanglingSub_2_0151.ok law_A0020018 (some law_A0000002) none = true := by
  decide +kernel

def fault_DanglingSub_2_0152 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "A0020018",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0000002",
    targetArt := some "1",
    evidence := .outOfRangeSub { artIdx := 0, artNo := "1" } "8" }
theorem fault_DanglingSub_2_0152_ok :
    fault_DanglingSub_2_0152.ok law_A0020018 (some law_A0000002) none = true := by
  decide +kernel

def fault_DanglingSub_2_0153 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "A0020020",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0000002",
    targetArt := some "1",
    evidence := .outOfRangeSub { artIdx := 0, artNo := "1" } "3" }
theorem fault_DanglingSub_2_0153_ok :
    fault_DanglingSub_2_0153.ok law_A0020020 (some law_A0000002) none = true := by
  decide +kernel

def fault_DanglingSub_2_0154 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "A0020020",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0000002",
    targetArt := some "1",
    evidence := .outOfRangeSub { artIdx := 0, artNo := "1" } "8" }
theorem fault_DanglingSub_2_0154_ok :
    fault_DanglingSub_2_0154.ok law_A0020020 (some law_A0000002) none = true := by
  decide +kernel

def fault_DanglingSub_2_0155 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "A0020027",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0000002",
    targetArt := some "1",
    evidence := .outOfRangeSub { artIdx := 0, artNo := "1" } "8" }
theorem fault_DanglingSub_2_0155_ok :
    fault_DanglingSub_2_0155.ok law_A0020027 (some law_A0000002) none = true := by
  decide +kernel

def fault_DanglingSub_2_0156 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "A0030222",
    srcArt := "47",
    srcLoc := some { artIdx := 46, artNo := "47" },
    targetLaw := some "A0030222",
    targetArt := some "47",
    evidence := .outOfRangeSub { artIdx := 46, artNo := "47" } "3" }
theorem fault_DanglingSub_2_0156_ok :
    fault_DanglingSub_2_0156.ok law_A0030222 (some law_A0030222) none = true := by
  decide +kernel

def fault_DanglingSub_2_0157 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "A0030222",
    srcArt := "48",
    srcLoc := some { artIdx := 47, artNo := "48" },
    targetLaw := some "A0030222",
    targetArt := some "48",
    evidence := .outOfRangeSub { artIdx := 47, artNo := "48" } "3" }
theorem fault_DanglingSub_2_0157_ok :
    fault_DanglingSub_2_0157.ok law_A0030222 (some law_A0030222) none = true := by
  decide +kernel

def fault_DanglingSub_2_0158 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "A0030236",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0010055",
    targetArt := some "10",
    evidence := .outOfRangeSub { artIdx := 9, artNo := "10" } "9" }
theorem fault_DanglingSub_2_0158_ok :
    fault_DanglingSub_2_0158.ok law_A0030236 (some law_A0010055) none = true := by
  decide +kernel

def fault_DanglingSub_2_0159 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "A0030249",
    srcArt := "3",
    srcLoc := some { artIdx := 3, artNo := "3" },
    targetLaw := some "A0030249",
    targetArt := some "2-1",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "2-1" } "3" }
theorem fault_DanglingSub_2_0159_ok :
    fault_DanglingSub_2_0159.ok law_A0030249 (some law_A0030249) none = true := by
  decide +kernel

def fault_DanglingSub_2_0160 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "B0010024",
    srcArt := "14",
    srcLoc := some { artIdx := 13, artNo := "14" },
    targetLaw := some "B0010024",
    targetArt := some "8",
    evidence := .outOfRangeSub { artIdx := 7, artNo := "8" } "2" }
theorem fault_DanglingSub_2_0160_ok :
    fault_DanglingSub_2_0160.ok law_B0010024 (some law_B0010024) none = true := by
  decide +kernel

def fault_DanglingSub_2_0161 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "B0010045",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "B0010045",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "2" }
theorem fault_DanglingSub_2_0161_ok :
    fault_DanglingSub_2_0161.ok law_B0010045 (some law_B0010045) none = true := by
  decide +kernel

def fault_DanglingSub_2_0162 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "B0010057",
    srcArt := "157",
    srcLoc := some { artIdx := 163, artNo := "157" },
    targetLaw := some "L0020030",
    targetArt := some "42",
    evidence := .outOfRangeSub { artIdx := 41, artNo := "42" } "3" }
theorem fault_DanglingSub_2_0162_ok :
    fault_DanglingSub_2_0162.ok law_B0010057 (some law_L0020030) none = true := by
  decide +kernel

def fault_DanglingSub_2_0163 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "B0010057",
    srcArt := "157",
    srcLoc := some { artIdx := 163, artNo := "157" },
    targetLaw := some "L0020030",
    targetArt := some "42",
    evidence := .outOfRangeSub { artIdx := 41, artNo := "42" } "4" }
theorem fault_DanglingSub_2_0163_ok :
    fault_DanglingSub_2_0163.ok law_B0010057 (some law_L0020030) none = true := by
  decide +kernel

def fault_DanglingSub_2_0164 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "D0050034",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "D0050034",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "2" }
theorem fault_DanglingSub_2_0164_ok :
    fault_DanglingSub_2_0164.ok law_D0050034 (some law_D0050034) none = true := by
  decide +kernel

def fault_DanglingSub_2_0165 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "D0050101",
    srcArt := "43",
    srcLoc := some { artIdx := 42, artNo := "43" },
    targetLaw := some "D0050101",
    targetArt := some "43",
    evidence := .outOfRangeSub { artIdx := 42, artNo := "43" } "4" }
theorem fault_DanglingSub_2_0165_ok :
    fault_DanglingSub_2_0165.ok law_D0050101 (some law_D0050101) none = true := by
  decide +kernel

def fault_DanglingSub_2_0166 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "D0050104",
    srcArt := "49",
    srcLoc := some { artIdx := 48, artNo := "49" },
    targetLaw := some "D0050104",
    targetArt := some "49",
    evidence := .outOfRangeSub { artIdx := 48, artNo := "49" } "4" }
theorem fault_DanglingSub_2_0166_ok :
    fault_DanglingSub_2_0166.ok law_D0050104 (some law_D0050104) none = true := by
  decide +kernel

def fault_DanglingSub_2_0167 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "D0050151",
    srcArt := "13",
    srcLoc := some { artIdx := 12, artNo := "13" },
    targetLaw := some "R0040058",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "4" }
theorem fault_DanglingSub_2_0167_ok :
    fault_DanglingSub_2_0167.ok law_D0050151 (some law_R0040058) none = true := by
  decide +kernel

def fault_DanglingSub_2_0168 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "D0050165",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0050164",
    targetArt := some "6",
    evidence := .outOfRangeSub { artIdx := 5, artNo := "6" } "3" }
theorem fault_DanglingSub_2_0168_ok :
    fault_DanglingSub_2_0168.ok law_D0050165 (some law_D0050164) none = true := by
  decide +kernel

def fault_DanglingSub_2_0169 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "D0060045",
    srcArt := "30",
    srcLoc := some { artIdx := 30, artNo := "30" },
    targetLaw := some "D0060045",
    targetArt := some "30",
    evidence := .outOfRangeSub { artIdx := 30, artNo := "30" } "2" }
theorem fault_DanglingSub_2_0169_ok :
    fault_DanglingSub_2_0169.ok law_D0060045 (some law_D0060045) none = true := by
  decide +kernel

def fault_DanglingSub_2_0170 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "D0070107",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := some "J0020001",
    targetArt := some "81",
    evidence := .outOfRangeSub { artIdx := 80, artNo := "81" } "3" }
theorem fault_DanglingSub_2_0170_ok :
    fault_DanglingSub_2_0170.ok law_D0070107 (some law_J0020001) none = true := by
  decide +kernel

def fault_DanglingSub_2_0171 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "D0070107",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := some "J0020001",
    targetArt := some "81",
    evidence := .outOfRangeSub { artIdx := 80, artNo := "81" } "3" }
theorem fault_DanglingSub_2_0171_ok :
    fault_DanglingSub_2_0171.ok law_D0070107 (some law_J0020001) none = true := by
  decide +kernel

def fault_DanglingSub_2_0172 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "D0070113",
    srcArt := "5",
    srcLoc := some { artIdx := 5, artNo := "5" },
    targetLaw := some "D0060003",
    targetArt := some "70",
    evidence := .outOfRangeSub { artIdx := 70, artNo := "70" } "2" }
theorem fault_DanglingSub_2_0172_ok :
    fault_DanglingSub_2_0172.ok law_D0070113 (some law_D0060003) none = true := by
  decide +kernel

def fault_DanglingSub_2_0173 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "D0070169",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := some "D0070058",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "2" }
theorem fault_DanglingSub_2_0173_ok :
    fault_DanglingSub_2_0173.ok law_D0070169 (some law_D0070058) none = true := by
  decide +kernel

def fault_DanglingSub_2_0174 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "D0070169",
    srcArt := "19",
    srcLoc := some { artIdx := 18, artNo := "19" },
    targetLaw := some "D0070058",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "2" }
theorem fault_DanglingSub_2_0174_ok :
    fault_DanglingSub_2_0174.ok law_D0070169 (some law_D0070058) none = true := by
  decide +kernel

def fault_DanglingSub_2_0175 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "D0070169",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := some "D0070058",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "2" }
theorem fault_DanglingSub_2_0175_ok :
    fault_DanglingSub_2_0175.ok law_D0070169 (some law_D0070058) none = true := by
  decide +kernel

def fault_DanglingSub_2_0176 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "D0070310",
    srcArt := "40",
    srcLoc := some { artIdx := 39, artNo := "40" },
    targetLaw := some "D0070310",
    targetArt := some "27",
    evidence := .outOfRangeSub { artIdx := 26, artNo := "27" } "2" }
theorem fault_DanglingSub_2_0176_ok :
    fault_DanglingSub_2_0176.ok law_D0070310 (some law_D0070310) none = true := by
  decide +kernel

def fault_DanglingSub_2_0177 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "D0080029",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0080029",
    targetArt := some "56",
    evidence := .outOfRangeSub { artIdx := 65, artNo := "56" } "2" }
theorem fault_DanglingSub_2_0177_ok :
    fault_DanglingSub_2_0177.ok law_D0080029 (some law_D0080029) none = true := by
  decide +kernel

def fault_DanglingSub_2_0178 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "D0080029",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0080029",
    targetArt := some "60",
    evidence := .outOfRangeSub { artIdx := 69, artNo := "60" } "2" }
theorem fault_DanglingSub_2_0178_ok :
    fault_DanglingSub_2_0178.ok law_D0080029 (some law_D0080029) none = true := by
  decide +kernel

def fault_DanglingSub_2_0179 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "D0080212",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0030295",
    targetArt := some "14",
    evidence := .outOfRangeSub { artIdx := 13, artNo := "14" } "6" }
theorem fault_DanglingSub_2_0179_ok :
    fault_DanglingSub_2_0179.ok law_D0080212 (some law_A0030295) none = true := by
  decide +kernel

def fault_DanglingSub_2_0180 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "D0120006",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "D0120006",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "2" }
theorem fault_DanglingSub_2_0180_ok :
    fault_DanglingSub_2_0180.ok law_D0120006 (some law_D0120006) none = true := by
  decide +kernel

def fault_DanglingSub_2_0181 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "D0120029",
    srcArt := "61",
    srcLoc := some { artIdx := 62, artNo := "61" },
    targetLaw := some "D0120029",
    targetArt := some "61",
    evidence := .outOfRangeSub { artIdx := 62, artNo := "61" } "3" }
theorem fault_DanglingSub_2_0181_ok :
    fault_DanglingSub_2_0181.ok law_D0120029 (some law_D0120029) none = true := by
  decide +kernel

def fault_DanglingSub_2_0182 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "D0120029",
    srcArt := "61",
    srcLoc := some { artIdx := 62, artNo := "61" },
    targetLaw := some "D0120029",
    targetArt := some "61",
    evidence := .outOfRangeSub { artIdx := 62, artNo := "61" } "4" }
theorem fault_DanglingSub_2_0182_ok :
    fault_DanglingSub_2_0182.ok law_D0120029 (some law_D0120029) none = true := by
  decide +kernel

def fault_DanglingSub_2_0183 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "F0010073",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0030297",
    targetArt := some "16",
    evidence := .outOfRangeSub { artIdx := 15, artNo := "16" } "6" }
theorem fault_DanglingSub_2_0183_ok :
    fault_DanglingSub_2_0183.ok law_F0010073 (some law_A0030297) none = true := by
  decide +kernel

def fault_DanglingSub_2_0184 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0330012",
    srcArt := "17",
    srcLoc := some { artIdx := 16, artNo := "17" },
    targetLaw := some "G0330012",
    targetArt := some "16",
    evidence := .outOfRangeSub { artIdx := 15, artNo := "16" } "2" }
theorem fault_DanglingSub_2_0184_ok :
    fault_DanglingSub_2_0184.ok law_G0330012 (some law_G0330012) none = true := by
  decide +kernel

def fault_DanglingSub_2_0185 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0340017",
    srcArt := "90",
    srcLoc := some { artIdx := 93, artNo := "90" },
    targetLaw := some "G0340017",
    targetArt := some "7",
    evidence := .outOfRangeSub { artIdx := 6, artNo := "7" } "5" }
theorem fault_DanglingSub_2_0185_ok :
    fault_DanglingSub_2_0185.ok law_G0340017 (some law_G0340017) none = true := by
  decide +kernel

def fault_DanglingSub_2_0186 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0340028",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "J0040051",
    targetArt := some "23-1",
    evidence := .outOfRangeSub { artIdx := 29, artNo := "23-1" } "13" }
theorem fault_DanglingSub_2_0186_ok :
    fault_DanglingSub_2_0186.ok law_G0340028 (some law_J0040051) none = true := by
  decide +kernel

def fault_DanglingSub_2_0187 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0340040",
    srcArt := "3",
    srcLoc := some { artIdx := 4, artNo := "3" },
    targetLaw := some "G0340040",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "3" } "5" }
theorem fault_DanglingSub_2_0187_ok :
    fault_DanglingSub_2_0187.ok law_G0340040 (some law_G0340040) none = true := by
  decide +kernel

def fault_DanglingSub_2_0188 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0340140",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "G0340140",
    targetArt := some "1",
    evidence := .outOfRangeSub { artIdx := 0, artNo := "1" } "7" }
theorem fault_DanglingSub_2_0188_ok :
    fault_DanglingSub_2_0188.ok law_G0340140 (some law_G0340140) none = true := by
  decide +kernel

def fault_DanglingSub_2_0189 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0340140",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "G0340140",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 1, artNo := "2" } "3" }
theorem fault_DanglingSub_2_0189_ok :
    fault_DanglingSub_2_0189.ok law_G0340140 (some law_G0340140) none = true := by
  decide +kernel

def fault_DanglingSub_2_0190 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0340140",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "G0340140",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 1, artNo := "2" } "4" }
theorem fault_DanglingSub_2_0190_ok :
    fault_DanglingSub_2_0190.ok law_G0340140 (some law_G0340140) none = true := by
  decide +kernel

def fault_DanglingSub_2_0191 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0340140",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "G0340140",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 1, artNo := "2" } "5" }
theorem fault_DanglingSub_2_0191_ok :
    fault_DanglingSub_2_0191.ok law_G0340140 (some law_G0340140) none = true := by
  decide +kernel

def fault_DanglingSub_2_0192 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0340140",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "G0340140",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "4" }
theorem fault_DanglingSub_2_0192_ok :
    fault_DanglingSub_2_0192.ok law_G0340140 (some law_G0340140) none = true := by
  decide +kernel

def fault_DanglingSub_2_0193 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0340140",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "G0340140",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "5" }
theorem fault_DanglingSub_2_0193_ok :
    fault_DanglingSub_2_0193.ok law_G0340140 (some law_G0340140) none = true := by
  decide +kernel

def fault_DanglingSub_2_0194 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0340149",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "G0340149",
    targetArt := some "1",
    evidence := .outOfRangeSub { artIdx := 0, artNo := "1" } "2" }
theorem fault_DanglingSub_2_0194_ok :
    fault_DanglingSub_2_0194.ok law_G0340149 (some law_G0340149) none = true := by
  decide +kernel

def fault_DanglingSub_2_0195 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0340153",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "G0340153",
    targetArt := some "1",
    evidence := .outOfRangeSub { artIdx := 0, artNo := "1" } "3" }
theorem fault_DanglingSub_2_0195_ok :
    fault_DanglingSub_2_0195.ok law_G0340153 (some law_G0340153) none = true := by
  decide +kernel

def fault_DanglingSub_2_0196 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0380121",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "G0380121",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "4" }
theorem fault_DanglingSub_2_0196_ok :
    fault_DanglingSub_2_0196.ok law_G0380121 (some law_G0380121) none = true := by
  decide +kernel

def fault_DanglingSub_2_0197 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0380212",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "G0380212",
    targetArt := some "1",
    evidence := .outOfRangeSub { artIdx := 0, artNo := "1" } "6" }
theorem fault_DanglingSub_2_0197_ok :
    fault_DanglingSub_2_0197.ok law_G0380212 (some law_G0380212) none = true := by
  decide +kernel

def fault_DanglingSub_2_0198 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0380252",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "G0380131",
    targetArt := some "9",
    evidence := .outOfRangeSub { artIdx := 8, artNo := "9" } "3" }
theorem fault_DanglingSub_2_0198_ok :
    fault_DanglingSub_2_0198.ok law_G0380252 (some law_G0380131) none = true := by
  decide +kernel

def fault_DanglingSub_2_0199 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0380259",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "G0380131",
    targetArt := some "9",
    evidence := .outOfRangeSub { artIdx := 8, artNo := "9" } "3" }
theorem fault_DanglingSub_2_0199_ok :
    fault_DanglingSub_2_0199.ok law_G0380259 (some law_G0380131) none = true := by
  decide +kernel

def fault_DanglingSub_2_0200 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0380265",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0030297",
    targetArt := some "16",
    evidence := .outOfRangeSub { artIdx := 15, artNo := "16" } "6" }
theorem fault_DanglingSub_2_0200_ok :
    fault_DanglingSub_2_0200.ok law_G0380265 (some law_A0030297) none = true := by
  decide +kernel

def fault_DanglingSub_2_0201 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0380270",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "G0380270",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "2" }
theorem fault_DanglingSub_2_0201_ok :
    fault_DanglingSub_2_0201.ok law_G0380270 (some law_G0380270) none = true := by
  decide +kernel

def fault_DanglingSub_2_0202 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0380270",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "G0380270",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "3" }
theorem fault_DanglingSub_2_0202_ok :
    fault_DanglingSub_2_0202.ok law_G0380270 (some law_G0380270) none = true := by
  decide +kernel

def fault_DanglingSub_2_0203 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0380270",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "G0380270",
    targetArt := some "3",
    evidence := .outOfRangeSub { artIdx := 2, artNo := "3" } "4" }
theorem fault_DanglingSub_2_0203_ok :
    fault_DanglingSub_2_0203.ok law_G0380270 (some law_G0380270) none = true := by
  decide +kernel

def fault_DanglingSub_2_0204 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0390020",
    srcArt := "13-3",
    srcLoc := some { artIdx := 20, artNo := "13-3" },
    targetLaw := some "G0390020",
    targetArt := some "13-3",
    evidence := .outOfRangeSub { artIdx := 20, artNo := "13-3" } "2" }
theorem fault_DanglingSub_2_0204_ok :
    fault_DanglingSub_2_0204.ok law_G0390020 (some law_G0390020) none = true := by
  decide +kernel

def fault_DanglingSub_2_0205 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0390020",
    srcArt := "13-3",
    srcLoc := some { artIdx := 20, artNo := "13-3" },
    targetLaw := some "G0390020",
    targetArt := some "13-3",
    evidence := .outOfRangeSub { artIdx := 20, artNo := "13-3" } "3" }
theorem fault_DanglingSub_2_0205_ok :
    fault_DanglingSub_2_0205.ok law_G0390020 (some law_G0390020) none = true := by
  decide +kernel

def fault_DanglingSub_2_0206 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0390020",
    srcArt := "13-3",
    srcLoc := some { artIdx := 20, artNo := "13-3" },
    targetLaw := some "G0390020",
    targetArt := some "13-3",
    evidence := .outOfRangeSub { artIdx := 20, artNo := "13-3" } "4" }
theorem fault_DanglingSub_2_0206_ok :
    fault_DanglingSub_2_0206.ok law_G0390020 (some law_G0390020) none = true := by
  decide +kernel

def fault_DanglingSub_2_0207 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0390020",
    srcArt := "13-3",
    srcLoc := some { artIdx := 20, artNo := "13-3" },
    targetLaw := some "G0390020",
    targetArt := some "13-3",
    evidence := .outOfRangeSub { artIdx := 20, artNo := "13-3" } "5" }
theorem fault_DanglingSub_2_0207_ok :
    fault_DanglingSub_2_0207.ok law_G0390020 (some law_G0390020) none = true := by
  decide +kernel

def fault_DanglingSub_2_0208 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0390020",
    srcArt := "13-3",
    srcLoc := some { artIdx := 20, artNo := "13-3" },
    targetLaw := some "G0390020",
    targetArt := some "13-3",
    evidence := .outOfRangeSub { artIdx := 20, artNo := "13-3" } "6" }
theorem fault_DanglingSub_2_0208_ok :
    fault_DanglingSub_2_0208.ok law_G0390020 (some law_G0390020) none = true := by
  decide +kernel

def fault_DanglingSub_2_0209 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0390020",
    srcArt := "13-3",
    srcLoc := some { artIdx := 20, artNo := "13-3" },
    targetLaw := some "G0390020",
    targetArt := some "13-3",
    evidence := .outOfRangeSub { artIdx := 20, artNo := "13-3" } "7" }
theorem fault_DanglingSub_2_0209_ok :
    fault_DanglingSub_2_0209.ok law_G0390020 (some law_G0390020) none = true := by
  decide +kernel

def fault_DanglingSub_2_0210 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0390020",
    srcArt := "13-3",
    srcLoc := some { artIdx := 20, artNo := "13-3" },
    targetLaw := some "G0390020",
    targetArt := some "13-3",
    evidence := .outOfRangeSub { artIdx := 20, artNo := "13-3" } "8" }
theorem fault_DanglingSub_2_0210_ok :
    fault_DanglingSub_2_0210.ok law_G0390020 (some law_G0390020) none = true := by
  decide +kernel

def fault_DanglingSub_2_0211 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0390020",
    srcArt := "13-3",
    srcLoc := some { artIdx := 20, artNo := "13-3" },
    targetLaw := some "G0390020",
    targetArt := some "13-3",
    evidence := .outOfRangeSub { artIdx := 20, artNo := "13-3" } "9" }
theorem fault_DanglingSub_2_0211_ok :
    fault_DanglingSub_2_0211.ok law_G0390020 (some law_G0390020) none = true := by
  decide +kernel

def fault_DanglingSub_2_0212 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0390020",
    srcArt := "13-3",
    srcLoc := some { artIdx := 20, artNo := "13-3" },
    targetLaw := some "G0390020",
    targetArt := some "13-3",
    evidence := .outOfRangeSub { artIdx := 20, artNo := "13-3" } "10" }
theorem fault_DanglingSub_2_0212_ok :
    fault_DanglingSub_2_0212.ok law_G0390020 (some law_G0390020) none = true := by
  decide +kernel

def fault_DanglingSub_2_0213 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0390020",
    srcArt := "13-3",
    srcLoc := some { artIdx := 20, artNo := "13-3" },
    targetLaw := some "G0390020",
    targetArt := some "13-3",
    evidence := .outOfRangeSub { artIdx := 20, artNo := "13-3" } "11" }
theorem fault_DanglingSub_2_0213_ok :
    fault_DanglingSub_2_0213.ok law_G0390020 (some law_G0390020) none = true := by
  decide +kernel

def fault_DanglingSub_2_0214 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0390051",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "G0390051",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "3" }
theorem fault_DanglingSub_2_0214_ok :
    fault_DanglingSub_2_0214.ok law_G0390051 (some law_G0390051) none = true := by
  decide +kernel

def fault_DanglingSub_2_0215 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0390054",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "G0390054",
    targetArt := some "5",
    evidence := .outOfRangeSub { artIdx := 4, artNo := "5" } "4" }
theorem fault_DanglingSub_2_0215_ok :
    fault_DanglingSub_2_0215.ok law_G0390054 (some law_G0390054) none = true := by
  decide +kernel

def fault_DanglingSub_2_0216 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0390069",
    srcArt := "37",
    srcLoc := some { artIdx := 36, artNo := "37" },
    targetLaw := some "G0390069",
    targetArt := some "8",
    evidence := .outOfRangeSub { artIdx := 7, artNo := "8" } "2" }
theorem fault_DanglingSub_2_0216_ok :
    fault_DanglingSub_2_0216.ok law_G0390069 (some law_G0390069) none = true := by
  decide +kernel

def fault_DanglingSub_2_0217 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "G0390085",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := some "G0390002",
    targetArt := some "143",
    evidence := .outOfRangeSub { artIdx := 166, artNo := "143" } "3" }
theorem fault_DanglingSub_2_0217_ok :
    fault_DanglingSub_2_0217.ok law_G0390085 (some law_G0390002) none = true := by
  decide +kernel

def fault_DanglingSub_2_0218 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "H0010069",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "H0020008",
    targetArt := some "10",
    evidence := .outOfRangeSub { artIdx := 9, artNo := "10" } "2" }
theorem fault_DanglingSub_2_0218_ok :
    fault_DanglingSub_2_0218.ok law_H0010069 (some law_H0020008) none = true := by
  decide +kernel

def fault_DanglingSub_2_0219 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "H0010069",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "H0020008",
    targetArt := some "10",
    evidence := .outOfRangeSub { artIdx := 9, artNo := "10" } "5" }
theorem fault_DanglingSub_2_0219_ok :
    fault_DanglingSub_2_0219.ok law_H0010069 (some law_H0020008) none = true := by
  decide +kernel

def fault_DanglingSub_2_0220 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "H0060029",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := some "H0110001",
    targetArt := some "19",
    evidence := .outOfRangeSub { artIdx := 19, artNo := "19" } "4" }
theorem fault_DanglingSub_2_0220_ok :
    fault_DanglingSub_2_0220.ok law_H0060029 (some law_H0110001) none = true := by
  decide +kernel

def fault_DanglingSub_2_0221 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "H0060032",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "H0060032",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "3" }
theorem fault_DanglingSub_2_0221_ok :
    fault_DanglingSub_2_0221.ok law_H0060032 (some law_H0060032) none = true := by
  decide +kernel

def fault_DanglingSub_2_0222 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "H0120053",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := some "H0120053",
    targetArt := some "11",
    evidence := .outOfRangeSub { artIdx := 10, artNo := "11" } "2" }
theorem fault_DanglingSub_2_0222_ok :
    fault_DanglingSub_2_0222.ok law_H0120053 (some law_H0120053) none = true := by
  decide +kernel

def fault_DanglingSub_2_0223 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "H0130004",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "D0050023",
    targetArt := some "22",
    evidence := .outOfRangeSub { artIdx := 22, artNo := "22" } "5" }
theorem fault_DanglingSub_2_0223_ok :
    fault_DanglingSub_2_0223.ok law_H0130004 (some law_D0050023) none = true := by
  decide +kernel

def fault_DanglingSub_2_0224 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "H0160046",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "H0160046",
    targetArt := some "6",
    evidence := .outOfRangeSub { artIdx := 5, artNo := "6" } "4" }
theorem fault_DanglingSub_2_0224_ok :
    fault_DanglingSub_2_0224.ok law_H0160046 (some law_H0160046) none = true := by
  decide +kernel

def fault_DanglingSub_2_0225 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "H0160073",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0030297",
    targetArt := some "16",
    evidence := .outOfRangeSub { artIdx := 15, artNo := "16" } "6" }
theorem fault_DanglingSub_2_0225_ok :
    fault_DanglingSub_2_0225.ok law_H0160073 (some law_A0030297) none = true := by
  decide +kernel

def fault_DanglingSub_2_0226 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "I0020012",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "I0020006",
    targetArt := some "7",
    evidence := .outOfRangeSub { artIdx := 6, artNo := "7" } "3" }
theorem fault_DanglingSub_2_0226_ok :
    fault_DanglingSub_2_0226.ok law_I0020012 (some law_I0020006) none = true := by
  decide +kernel

def fault_DanglingSub_2_0227 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "I0030046",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "I0030046",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "2" }
theorem fault_DanglingSub_2_0227_ok :
    fault_DanglingSub_2_0227.ok law_I0030046 (some law_I0030046) none = true := by
  decide +kernel

def fault_DanglingSub_2_0228 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "I0030046",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "I0030046",
    targetArt := some "4",
    evidence := .outOfRangeSub { artIdx := 3, artNo := "4" } "2" }
theorem fault_DanglingSub_2_0228_ok :
    fault_DanglingSub_2_0228.ok law_I0030046 (some law_I0030046) none = true := by
  decide +kernel

def fault_DanglingSub_2_0229 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "I0030051",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "I0030051",
    targetArt := some "6",
    evidence := .outOfRangeSub { artIdx := 5, artNo := "6" } "2" }
theorem fault_DanglingSub_2_0229_ok :
    fault_DanglingSub_2_0229.ok law_I0030051 (some law_I0030051) none = true := by
  decide +kernel

def fault_DanglingSub_2_0230 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "I0030051",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "I0030051",
    targetArt := some "6",
    evidence := .outOfRangeSub { artIdx := 5, artNo := "6" } "3" }
theorem fault_DanglingSub_2_0230_ok :
    fault_DanglingSub_2_0230.ok law_I0030051 (some law_I0030051) none = true := by
  decide +kernel

def fault_DanglingSub_2_0231 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "I0030064",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "I0030064",
    targetArt := some "2",
    evidence := .outOfRangeSub { artIdx := 1, artNo := "2" } "29" }
theorem fault_DanglingSub_2_0231_ok :
    fault_DanglingSub_2_0231.ok law_I0030064 (some law_I0030064) none = true := by
  decide +kernel

def fault_DanglingSub_2_0232 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "I0050027",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "I0050021",
    targetArt := some "19",
    evidence := .outOfRangeSub { artIdx := 20, artNo := "19" } "3" }
theorem fault_DanglingSub_2_0232_ok :
    fault_DanglingSub_2_0232.ok law_I0050027 (some law_I0050021) none = true := by
  decide +kernel

def fault_DanglingSub_2_0233 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "I0050027",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "I0050021",
    targetArt := some "20",
    evidence := .outOfRangeSub { artIdx := 21, artNo := "20" } "5" }
theorem fault_DanglingSub_2_0233_ok :
    fault_DanglingSub_2_0233.ok law_I0050027 (some law_I0050021) none = true := by
  decide +kernel

def fault_DanglingSub_2_0234 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "I0050027",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "I0050021",
    targetArt := some "26",
    evidence := .outOfRangeSub { artIdx := 33, artNo := "26" } "2" }
theorem fault_DanglingSub_2_0234_ok :
    fault_DanglingSub_2_0234.ok law_I0050027 (some law_I0050021) none = true := by
  decide +kernel

def fault_DanglingSub_2_0235 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030083",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := some "J0030079",
    targetArt := some "9",
    evidence := .outOfRangeSub { artIdx := 8, artNo := "9" } "2" }
theorem fault_DanglingSub_2_0235_ok :
    fault_DanglingSub_2_0235.ok law_J0030083 (some law_J0030079) none = true := by
  decide +kernel

def fault_DanglingSub_2_0236 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030084",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "J0030079",
    targetArt := some "9",
    evidence := .outOfRangeSub { artIdx := 8, artNo := "9" } "2" }
theorem fault_DanglingSub_2_0236_ok :
    fault_DanglingSub_2_0236.ok law_J0030084 (some law_J0030079) none = true := by
  decide +kernel

def fault_DanglingSub_2_0237 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "18",
    srcLoc := some { artIdx := 17, artNo := "18" },
    targetLaw := some "J0030152",
    targetArt := some "18",
    evidence := .outOfRangeSub { artIdx := 17, artNo := "18" } "7" }
theorem fault_DanglingSub_2_0237_ok :
    fault_DanglingSub_2_0237.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_2_0238 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "18",
    srcLoc := some { artIdx := 17, artNo := "18" },
    targetLaw := some "J0030152",
    targetArt := some "18",
    evidence := .outOfRangeSub { artIdx := 17, artNo := "18" } "8" }
theorem fault_DanglingSub_2_0238_ok :
    fault_DanglingSub_2_0238.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_2_0239 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "18",
    srcLoc := some { artIdx := 17, artNo := "18" },
    targetLaw := some "J0030152",
    targetArt := some "18",
    evidence := .outOfRangeSub { artIdx := 17, artNo := "18" } "9" }
theorem fault_DanglingSub_2_0239_ok :
    fault_DanglingSub_2_0239.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_2_0240 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "18",
    srcLoc := some { artIdx := 17, artNo := "18" },
    targetLaw := some "J0030152",
    targetArt := some "18",
    evidence := .outOfRangeSub { artIdx := 17, artNo := "18" } "10" }
theorem fault_DanglingSub_2_0240_ok :
    fault_DanglingSub_2_0240.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_2_0241 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "18",
    srcLoc := some { artIdx := 17, artNo := "18" },
    targetLaw := some "J0030152",
    targetArt := some "18",
    evidence := .outOfRangeSub { artIdx := 17, artNo := "18" } "11" }
theorem fault_DanglingSub_2_0241_ok :
    fault_DanglingSub_2_0241.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_2_0242 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "18",
    srcLoc := some { artIdx := 17, artNo := "18" },
    targetLaw := some "J0030152",
    targetArt := some "18",
    evidence := .outOfRangeSub { artIdx := 17, artNo := "18" } "12" }
theorem fault_DanglingSub_2_0242_ok :
    fault_DanglingSub_2_0242.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_2_0243 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "18",
    srcLoc := some { artIdx := 17, artNo := "18" },
    targetLaw := some "J0030152",
    targetArt := some "18",
    evidence := .outOfRangeSub { artIdx := 17, artNo := "18" } "13" }
theorem fault_DanglingSub_2_0243_ok :
    fault_DanglingSub_2_0243.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_2_0244 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "18",
    srcLoc := some { artIdx := 17, artNo := "18" },
    targetLaw := some "J0030152",
    targetArt := some "18",
    evidence := .outOfRangeSub { artIdx := 17, artNo := "18" } "14" }
theorem fault_DanglingSub_2_0244_ok :
    fault_DanglingSub_2_0244.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_2_0245 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "18",
    srcLoc := some { artIdx := 17, artNo := "18" },
    targetLaw := some "J0030152",
    targetArt := some "18",
    evidence := .outOfRangeSub { artIdx := 17, artNo := "18" } "15" }
theorem fault_DanglingSub_2_0245_ok :
    fault_DanglingSub_2_0245.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_2_0246 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "18",
    srcLoc := some { artIdx := 17, artNo := "18" },
    targetLaw := some "J0030152",
    targetArt := some "18",
    evidence := .outOfRangeSub { artIdx := 17, artNo := "18" } "16" }
theorem fault_DanglingSub_2_0246_ok :
    fault_DanglingSub_2_0246.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_2_0247 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "18",
    srcLoc := some { artIdx := 17, artNo := "18" },
    targetLaw := some "J0030152",
    targetArt := some "18",
    evidence := .outOfRangeSub { artIdx := 17, artNo := "18" } "17" }
theorem fault_DanglingSub_2_0247_ok :
    fault_DanglingSub_2_0247.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_2_0248 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "18",
    srcLoc := some { artIdx := 17, artNo := "18" },
    targetLaw := some "J0030152",
    targetArt := some "18",
    evidence := .outOfRangeSub { artIdx := 17, artNo := "18" } "18" }
theorem fault_DanglingSub_2_0248_ok :
    fault_DanglingSub_2_0248.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_2_0249 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "18",
    srcLoc := some { artIdx := 17, artNo := "18" },
    targetLaw := some "J0030152",
    targetArt := some "18",
    evidence := .outOfRangeSub { artIdx := 17, artNo := "18" } "19" }
theorem fault_DanglingSub_2_0249_ok :
    fault_DanglingSub_2_0249.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

def fault_DanglingSub_2_0250 : Fault :=
  { kind := .danglingParagraph,
    srcLaw := "J0030152",
    srcArt := "18",
    srcLoc := some { artIdx := 17, artNo := "18" },
    targetLaw := some "J0030152",
    targetArt := some "18",
    evidence := .outOfRangeSub { artIdx := 17, artNo := "18" } "20" }
theorem fault_DanglingSub_2_0250_ok :
    fault_DanglingSub_2_0250.ok law_J0030152 (some law_J0030152) none = true := by
  decide +kernel

end TwLaw.Generated.Faults
