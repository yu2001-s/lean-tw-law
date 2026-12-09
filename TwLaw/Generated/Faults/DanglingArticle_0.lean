import TwLaw.Kernel.Basic
import TwLaw.Kernel.Index
import TwLaw.Kernel.Fault
import TwLaw.Generated.Laws.PrefixA_0
import TwLaw.Generated.Laws.PrefixA_1
import TwLaw.Generated.Laws.PrefixA_2
import TwLaw.Generated.Laws.PrefixC_0
import TwLaw.Generated.Laws.PrefixC_1
import TwLaw.Generated.Laws.PrefixD_0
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
import TwLaw.Generated.Laws.PrefixG_2
import TwLaw.Generated.Laws.PrefixG_3
import TwLaw.Generated.Laws.PrefixG_4
import TwLaw.Generated.Laws.PrefixH_0
import TwLaw.Generated.Laws.PrefixH_1
import TwLaw.Generated.Laws.PrefixH_2
import TwLaw.Generated.Laws.PrefixI_0
import TwLaw.Generated.Laws.PrefixI_1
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
import TwLaw.Generated.Laws.PrefixL_1
import TwLaw.Generated.Laws.PrefixL_2
import TwLaw.Generated.Laws.PrefixM_0
import TwLaw.Generated.Laws.PrefixM_1
import TwLaw.Generated.Laws.PrefixN_1
import TwLaw.Generated.Laws.PrefixO_0
import TwLaw.Generated.Laws.PrefixP

/-! Kernel-proved fault certificates: DanglingArticle_0 (250 faults). -/

namespace TwLaw.Generated.Faults
open TwLaw.Generated.Laws

def fault_DanglingArticle_0_0001 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "A0010058",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0010051",
    targetArt := some "22-1",
    evidence := .notInLaw "22-1" }
theorem fault_DanglingArticle_0_0001_ok :
    fault_DanglingArticle_0_0001.ok law_A0010058 (some law_A0010051) (some idx_A0010051) = true := by
  decide +kernel

def fault_DanglingArticle_0_0002 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "A0020002",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "A0000002",
    targetArt := some "13",
    evidence := .notInLaw "13" }
theorem fault_DanglingArticle_0_0002_ok :
    fault_DanglingArticle_0_0002.ok law_A0020002 (some law_A0000002) (some idx_A0000002) = true := by
  decide +kernel

def fault_DanglingArticle_0_0003 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "A0020002",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "A0000002",
    targetArt := some "14",
    evidence := .notInLaw "14" }
theorem fault_DanglingArticle_0_0003_ok :
    fault_DanglingArticle_0_0003.ok law_A0020002 (some law_A0000002) (some idx_A0000002) = true := by
  decide +kernel

def fault_DanglingArticle_0_0004 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "A0020002",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "A0000002",
    targetArt := some "15",
    evidence := .notInLaw "15" }
theorem fault_DanglingArticle_0_0004_ok :
    fault_DanglingArticle_0_0004.ok law_A0020002 (some law_A0000002) (some idx_A0000002) = true := by
  decide +kernel

def fault_DanglingArticle_0_0005 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "A0030161",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0020010",
    targetArt := some "90-1",
    evidence := .notInLaw "90-1" }
theorem fault_DanglingArticle_0_0005_ok :
    fault_DanglingArticle_0_0005.ok law_A0030161 (some law_D0020010) (some idx_D0020010) = true := by
  decide +kernel

def fault_DanglingArticle_0_0006 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "A0030161",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0020010",
    targetArt := some "91-1",
    evidence := .notInLaw "91-1" }
theorem fault_DanglingArticle_0_0006_ok :
    fault_DanglingArticle_0_0006.ok law_A0030161 (some law_D0020010) (some idx_D0020010) = true := by
  decide +kernel

def fault_DanglingArticle_0_0007 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "C0010001",
    srcArt := "284-1",
    srcLoc := some { artIdx := 414, artNo := "284-1" },
    targetLaw := some "G0380131",
    targetArt := some "15-1",
    evidence := .notInLaw "15-1" }
theorem fault_DanglingArticle_0_0007_ok :
    fault_DanglingArticle_0_0007.ok law_C0010001 (some law_G0380131) (some idx_G0380131) = true := by
  decide +kernel

def fault_DanglingArticle_0_0008 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "C0010006",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "C0010006",
    targetArt := some "14",
    evidence := .notInLaw "14" }
theorem fault_DanglingArticle_0_0008_ok :
    fault_DanglingArticle_0_0008.ok law_C0010006 (some law_C0010006) (some idx_C0010006) = true := by
  decide +kernel

def fault_DanglingArticle_0_0009 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "C0010006",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "C0010006",
    targetArt := some "15",
    evidence := .notInLaw "15" }
theorem fault_DanglingArticle_0_0009_ok :
    fault_DanglingArticle_0_0009.ok law_C0010006 (some law_C0010006) (some idx_C0010006) = true := by
  decide +kernel

def fault_DanglingArticle_0_0010 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "C0010007",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "F0120001",
    targetArt := some "84",
    evidence := .notInLaw "84" }
theorem fault_DanglingArticle_0_0010_ok :
    fault_DanglingArticle_0_0010.ok law_C0010007 (some law_F0120001) (some idx_F0120001) = true := by
  decide +kernel

def fault_DanglingArticle_0_0011 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "C0010017",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "F0120001",
    targetArt := some "84",
    evidence := .notInLaw "84" }
theorem fault_DanglingArticle_0_0011_ok :
    fault_DanglingArticle_0_0011.ok law_C0010017 (some law_F0120001) (some idx_F0120001) = true := by
  decide +kernel

def fault_DanglingArticle_0_0012 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "C0010018",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "C0010018",
    targetArt := some "72",
    evidence := .notInLaw "72" }
theorem fault_DanglingArticle_0_0012_ok :
    fault_DanglingArticle_0_0012.ok law_C0010018 (some law_C0010018) (some idx_C0010018) = true := by
  decide +kernel

def fault_DanglingArticle_0_0013 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "C0010018",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "C0010018",
    targetArt := some "73",
    evidence := .notInLaw "73" }
theorem fault_DanglingArticle_0_0013_ok :
    fault_DanglingArticle_0_0013.ok law_C0010018 (some law_C0010018) (some idx_C0010018) = true := by
  decide +kernel

def fault_DanglingArticle_0_0014 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "C0010018",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "C0010018",
    targetArt := some "13-1",
    evidence := .notInLaw "13-1" }
theorem fault_DanglingArticle_0_0014_ok :
    fault_DanglingArticle_0_0014.ok law_C0010018 (some law_C0010018) (some idx_C0010018) = true := by
  decide +kernel

def fault_DanglingArticle_0_0015 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "C0010018",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "F0120001",
    targetArt := some "84",
    evidence := .notInLaw "84" }
theorem fault_DanglingArticle_0_0015_ok :
    fault_DanglingArticle_0_0015.ok law_C0010018 (some law_F0120001) (some idx_F0120001) = true := by
  decide +kernel

def fault_DanglingArticle_0_0016 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "C0010022",
    srcArt := "15",
    srcLoc := some { artIdx := 14, artNo := "15" },
    targetLaw := some "I0040001",
    targetArt := some "26-1",
    evidence := .notInLaw "26-1" }
theorem fault_DanglingArticle_0_0016_ok :
    fault_DanglingArticle_0_0016.ok law_C0010022 (some law_I0040001) (some idx_I0040001) = true := by
  decide +kernel

def fault_DanglingArticle_0_0017 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "C0010026",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "D0020010",
    targetArt := some "87-1",
    evidence := .notInLaw "87-1" }
theorem fault_DanglingArticle_0_0017_ok :
    fault_DanglingArticle_0_0017.ok law_C0010026 (some law_D0020010) (some idx_D0020010) = true := by
  decide +kernel

def fault_DanglingArticle_0_0018 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "C0010026",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "D0020010",
    targetArt := some "87-2",
    evidence := .notInLaw "87-2" }
theorem fault_DanglingArticle_0_0018_ok :
    fault_DanglingArticle_0_0018.ok law_C0010026 (some law_D0020010) (some idx_D0020010) = true := by
  decide +kernel

def fault_DanglingArticle_0_0019 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "C0010026",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "D0020010",
    targetArt := some "90-1",
    evidence := .notInLaw "90-1" }
theorem fault_DanglingArticle_0_0019_ok :
    fault_DanglingArticle_0_0019.ok law_C0010026 (some law_D0020010) (some idx_D0020010) = true := by
  decide +kernel

def fault_DanglingArticle_0_0020 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "C0010026",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "D0020010",
    targetArt := some "90-2",
    evidence := .notInLaw "90-2" }
theorem fault_DanglingArticle_0_0020_ok :
    fault_DanglingArticle_0_0020.ok law_C0010026 (some law_D0020010) (some idx_D0020010) = true := by
  decide +kernel

def fault_DanglingArticle_0_0021 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "C0010026",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "D0020010",
    targetArt := some "91-1",
    evidence := .notInLaw "91-1" }
theorem fault_DanglingArticle_0_0021_ok :
    fault_DanglingArticle_0_0021.ok law_C0010026 (some law_D0020010) (some idx_D0020010) = true := by
  decide +kernel

def fault_DanglingArticle_0_0022 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "C0010026",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "C0010026",
    targetArt := some "23",
    evidence := .notInLaw "23" }
theorem fault_DanglingArticle_0_0022_ok :
    fault_DanglingArticle_0_0022.ok law_C0010026 (some law_C0010026) (some idx_C0010026) = true := by
  decide +kernel

def fault_DanglingArticle_0_0023 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "C0010026",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "C0010026",
    targetArt := some "26",
    evidence := .notInLaw "26" }
theorem fault_DanglingArticle_0_0023_ok :
    fault_DanglingArticle_0_0023.ok law_C0010026 (some law_C0010026) (some idx_C0010026) = true := by
  decide +kernel

def fault_DanglingArticle_0_0024 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "C0010026",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "C0010026",
    targetArt := some "27",
    evidence := .notInLaw "27" }
theorem fault_DanglingArticle_0_0024_ok :
    fault_DanglingArticle_0_0024.ok law_C0010026 (some law_C0010026) (some idx_C0010026) = true := by
  decide +kernel

def fault_DanglingArticle_0_0025 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "C0010026",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "C0010026",
    targetArt := some "30",
    evidence := .notInLaw "30" }
theorem fault_DanglingArticle_0_0025_ok :
    fault_DanglingArticle_0_0025.ok law_C0010026 (some law_C0010026) (some idx_C0010026) = true := by
  decide +kernel

def fault_DanglingArticle_0_0026 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "C0010026",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "C0010026",
    targetArt := some "31",
    evidence := .notInLaw "31" }
theorem fault_DanglingArticle_0_0026_ok :
    fault_DanglingArticle_0_0026.ok law_C0010026 (some law_C0010026) (some idx_C0010026) = true := by
  decide +kernel

def fault_DanglingArticle_0_0027 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "C0010026",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "C0010026",
    targetArt := some "87",
    evidence := .notInLaw "87" }
theorem fault_DanglingArticle_0_0027_ok :
    fault_DanglingArticle_0_0027.ok law_C0010026 (some law_C0010026) (some idx_C0010026) = true := by
  decide +kernel

def fault_DanglingArticle_0_0028 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "D0000022",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "D0000001",
    targetArt := some "8",
    evidence := .notInLaw "8" }
theorem fault_DanglingArticle_0_0028_ok :
    fault_DanglingArticle_0_0028.ok law_D0000022 (some law_D0000001) (some idx_D0000001) = true := by
  decide +kernel

def fault_DanglingArticle_0_0029 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "D0000069",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "D0000001",
    targetArt := some "5-1",
    evidence := .notInLaw "5-1" }
theorem fault_DanglingArticle_0_0029_ok :
    fault_DanglingArticle_0_0029.ok law_D0000069 (some law_D0000001) (some idx_D0000001) = true := by
  decide +kernel

def fault_DanglingArticle_0_0030 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "F0040020",
    srcArt := "24",
    srcLoc := some { artIdx := 23, artNo := "24" },
    targetLaw := some "A0030028",
    targetArt := some "5-1",
    evidence := .notInLaw "5-1" }
theorem fault_DanglingArticle_0_0030_ok :
    fault_DanglingArticle_0_0030.ok law_F0040020 (some law_A0030028) (some idx_A0030028) = true := by
  decide +kernel

def fault_DanglingArticle_0_0031 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "F0110024",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "A0030028",
    targetArt := some "5-1",
    evidence := .notInLaw "5-1" }
theorem fault_DanglingArticle_0_0031_ok :
    fault_DanglingArticle_0_0031.ok law_F0110024 (some law_A0030028) (some idx_A0030028) = true := by
  decide +kernel

def fault_DanglingArticle_0_0032 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "G0380021",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := some "G0380021",
    targetArt := some "12",
    evidence := .notInLaw "12" }
theorem fault_DanglingArticle_0_0032_ok :
    fault_DanglingArticle_0_0032.ok law_G0380021 (some law_G0380021) (some idx_G0380021) = true := by
  decide +kernel

def fault_DanglingArticle_0_0033 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "G0380117",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := some "G0380098",
    targetArt := some "17",
    evidence := .notInLaw "17" }
theorem fault_DanglingArticle_0_0033_ok :
    fault_DanglingArticle_0_0033.ok law_G0380117 (some law_G0380098) (some idx_G0380098) = true := by
  decide +kernel

def fault_DanglingArticle_0_0034 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "G0380117",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := some "G0380098",
    targetArt := some "18",
    evidence := .notInLaw "18" }
theorem fault_DanglingArticle_0_0034_ok :
    fault_DanglingArticle_0_0034.ok law_G0380117 (some law_G0380098) (some idx_G0380098) = true := by
  decide +kernel

def fault_DanglingArticle_0_0035 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "G0380117",
    srcArt := "13",
    srcLoc := some { artIdx := 12, artNo := "13" },
    targetLaw := some "G0380039",
    targetArt := some "15-1",
    evidence := .notInLaw "15-1" }
theorem fault_DanglingArticle_0_0035_ok :
    fault_DanglingArticle_0_0035.ok law_G0380117 (some law_G0380039) (some idx_G0380039) = true := by
  decide +kernel

def fault_DanglingArticle_0_0036 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "G0380122",
    srcArt := "61",
    srcLoc := some { artIdx := 60, artNo := "61" },
    targetLaw := some "G0380122",
    targetArt := some "157",
    evidence := .notInLaw "157" }
theorem fault_DanglingArticle_0_0036_ok :
    fault_DanglingArticle_0_0036.ok law_G0380122 (some law_G0380122) (some idx_G0380122) = true := by
  decide +kernel

def fault_DanglingArticle_0_0037 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "G0380122",
    srcArt := "61",
    srcLoc := some { artIdx := 60, artNo := "61" },
    targetLaw := some "G0380122",
    targetArt := some "169",
    evidence := .notInLaw "169" }
theorem fault_DanglingArticle_0_0037_ok :
    fault_DanglingArticle_0_0037.ok law_G0380122 (some law_G0380122) (some idx_G0380122) = true := by
  decide +kernel

def fault_DanglingArticle_0_0038 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "G0380185",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := some "G0380185",
    targetArt := some "3-3",
    evidence := .notInLaw "3-3" }
theorem fault_DanglingArticle_0_0038_ok :
    fault_DanglingArticle_0_0038.ok law_G0380185 (some law_G0380185) (some idx_G0380185) = true := by
  decide +kernel

def fault_DanglingArticle_0_0039 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "H0070031",
    srcArt := "25",
    srcLoc := some { artIdx := 24, artNo := "25" },
    targetLaw := some "H0080067",
    targetArt := some "27-1",
    evidence := .notInLaw "27-1" }
theorem fault_DanglingArticle_0_0039_ok :
    fault_DanglingArticle_0_0039.ok law_H0070031 (some law_H0080067) (some idx_H0080067) = true := by
  decide +kernel

def fault_DanglingArticle_0_0040 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "H0070062",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "H0070001",
    targetArt := some "8-2",
    evidence := .notInLaw "8-2" }
theorem fault_DanglingArticle_0_0040_ok :
    fault_DanglingArticle_0_0040.ok law_H0070062 (some law_H0070001) (some idx_H0070001) = true := by
  decide +kernel

def fault_DanglingArticle_0_0041 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "H0070071",
    srcArt := "14",
    srcLoc := some { artIdx := 13, artNo := "14" },
    targetLaw := some "H0080067",
    targetArt := some "27-1",
    evidence := .notInLaw "27-1" }
theorem fault_DanglingArticle_0_0041_ok :
    fault_DanglingArticle_0_0041.ok law_H0070071 (some law_H0080067) (some idx_H0080067) = true := by
  decide +kernel

def fault_DanglingArticle_0_0042 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "I0030047",
    srcArt := "8",
    srcLoc := some { artIdx := 8, artNo := "8" },
    targetLaw := some "I0030047",
    targetArt := some "358",
    evidence := .notInLaw "358" }
theorem fault_DanglingArticle_0_0042_ok :
    fault_DanglingArticle_0_0042.ok law_I0030047 (some law_I0030047) (some idx_I0030047) = true := by
  decide +kernel

def fault_DanglingArticle_0_0043 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "I0030047",
    srcArt := "8",
    srcLoc := some { artIdx := 8, artNo := "8" },
    targetLaw := some "I0030047",
    targetArt := some "360",
    evidence := .notInLaw "360" }
theorem fault_DanglingArticle_0_0043_ok :
    fault_DanglingArticle_0_0043.ok law_I0030047 (some law_I0030047) (some idx_I0030047) = true := by
  decide +kernel

def fault_DanglingArticle_0_0044 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "I0040001",
    srcArt := "140",
    srcLoc := some { artIdx := 139, artNo := "140" },
    targetLaw := some "D0080079",
    targetArt := some "22-1",
    evidence := .notInLaw "22-1" }
theorem fault_DanglingArticle_0_0044_ok :
    fault_DanglingArticle_0_0044.ok law_I0040001 (some law_D0080079) (some idx_D0080079) = true := by
  decide +kernel

def fault_DanglingArticle_0_0045 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "J0000019",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "J0000001",
    targetArt := some "13",
    evidence := .notInLaw "13" }
theorem fault_DanglingArticle_0_0045_ok :
    fault_DanglingArticle_0_0045.ok law_J0000019 (some law_J0000001) (some idx_J0000001) = true := by
  decide +kernel

def fault_DanglingArticle_0_0046 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "J0000036",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "J0000001",
    targetArt := some "12",
    evidence := .notInLaw "12" }
theorem fault_DanglingArticle_0_0046_ok :
    fault_DanglingArticle_0_0046.ok law_J0000036 (some law_J0000001) (some idx_J0000001) = true := by
  decide +kernel

def fault_DanglingArticle_0_0047 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "J0000062",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "J0000001",
    targetArt := some "11",
    evidence := .notInLaw "11" }
theorem fault_DanglingArticle_0_0047_ok :
    fault_DanglingArticle_0_0047.ok law_J0000062 (some law_J0000001) (some idx_J0000001) = true := by
  decide +kernel

def fault_DanglingArticle_0_0048 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "K0000019",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "K0000001",
    targetArt := some "14",
    evidence := .notInLaw "14" }
theorem fault_DanglingArticle_0_0048_ok :
    fault_DanglingArticle_0_0048.ok law_K0000019 (some law_K0000001) (some idx_K0000001) = true := by
  decide +kernel

def fault_DanglingArticle_0_0049 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "K0000025",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "K0000001",
    targetArt := some "15",
    evidence := .notInLaw "15" }
theorem fault_DanglingArticle_0_0049_ok :
    fault_DanglingArticle_0_0049.ok law_K0000025 (some law_K0000001) (some idx_K0000001) = true := by
  decide +kernel

def fault_DanglingArticle_0_0050 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "K0000026",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "K0000026",
    targetArt := some "14",
    evidence := .notInLaw "14" }
theorem fault_DanglingArticle_0_0050_ok :
    fault_DanglingArticle_0_0050.ok law_K0000026 (some law_K0000026) (some idx_K0000026) = true := by
  decide +kernel

def fault_DanglingArticle_0_0051 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "K0000033",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "K0000001",
    targetArt := some "18",
    evidence := .notInLaw "18" }
theorem fault_DanglingArticle_0_0051_ok :
    fault_DanglingArticle_0_0051.ok law_K0000033 (some law_K0000001) (some idx_K0000001) = true := by
  decide +kernel

def fault_DanglingArticle_0_0052 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "K0000058",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "K0000001",
    targetArt := some "11",
    evidence := .notInLaw "11" }
theorem fault_DanglingArticle_0_0052_ok :
    fault_DanglingArticle_0_0052.ok law_K0000058 (some law_K0000001) (some idx_K0000001) = true := by
  decide +kernel

def fault_DanglingArticle_0_0053 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "K0000106",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "K0000001",
    targetArt := some "26-1",
    evidence := .notInLaw "26-1" }
theorem fault_DanglingArticle_0_0053_ok :
    fault_DanglingArticle_0_0053.ok law_K0000106 (some law_K0000001) (some idx_K0000001) = true := by
  decide +kernel

def fault_DanglingArticle_0_0054 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "K0060044",
    srcArt := "5",
    srcLoc := some { artIdx := 5, artNo := "5" },
    targetLaw := some "K0060044",
    targetArt := some "121",
    evidence := .notInLaw "121" }
theorem fault_DanglingArticle_0_0054_ok :
    fault_DanglingArticle_0_0054.ok law_K0060044 (some law_K0060044) (some idx_K0060044) = true := by
  decide +kernel

def fault_DanglingArticle_0_0055 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "K0060044",
    srcArt := "5",
    srcLoc := some { artIdx := 5, artNo := "5" },
    targetLaw := some "K0060044",
    targetArt := some "122",
    evidence := .notInLaw "122" }
theorem fault_DanglingArticle_0_0055_ok :
    fault_DanglingArticle_0_0055.ok law_K0060044 (some law_K0060044) (some idx_K0060044) = true := by
  decide +kernel

def fault_DanglingArticle_0_0056 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "K0060044",
    srcArt := "5",
    srcLoc := some { artIdx := 5, artNo := "5" },
    targetLaw := some "K0060044",
    targetArt := some "131",
    evidence := .notInLaw "131" }
theorem fault_DanglingArticle_0_0056_ok :
    fault_DanglingArticle_0_0056.ok law_K0060044 (some law_K0060044) (some idx_K0060044) = true := by
  decide +kernel

def fault_DanglingArticle_0_0057 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "K0060044",
    srcArt := "5",
    srcLoc := some { artIdx := 5, artNo := "5" },
    targetLaw := some "K0060044",
    targetArt := some "142",
    evidence := .notInLaw "142" }
theorem fault_DanglingArticle_0_0057_ok :
    fault_DanglingArticle_0_0057.ok law_K0060044 (some law_K0060044) (some idx_K0060044) = true := by
  decide +kernel

def fault_DanglingArticle_0_0058 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "K0060044",
    srcArt := "5",
    srcLoc := some { artIdx := 5, artNo := "5" },
    targetLaw := some "K0060044",
    targetArt := some "143",
    evidence := .notInLaw "143" }
theorem fault_DanglingArticle_0_0058_ok :
    fault_DanglingArticle_0_0058.ok law_K0060044 (some law_K0060044) (some idx_K0060044) = true := by
  decide +kernel

def fault_DanglingArticle_0_0059 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "K0060044",
    srcArt := "5",
    srcLoc := some { artIdx := 5, artNo := "5" },
    targetLaw := some "K0060044",
    targetArt := some "144",
    evidence := .notInLaw "144" }
theorem fault_DanglingArticle_0_0059_ok :
    fault_DanglingArticle_0_0059.ok law_K0060044 (some law_K0060044) (some idx_K0060044) = true := by
  decide +kernel

def fault_DanglingArticle_0_0060 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "K0060044",
    srcArt := "5",
    srcLoc := some { artIdx := 5, artNo := "5" },
    targetLaw := some "K0060044",
    targetArt := some "145",
    evidence := .notInLaw "145" }
theorem fault_DanglingArticle_0_0060_ok :
    fault_DanglingArticle_0_0060.ok law_K0060044 (some law_K0060044) (some idx_K0060044) = true := by
  decide +kernel

def fault_DanglingArticle_0_0061 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "K0060044",
    srcArt := "5",
    srcLoc := some { artIdx := 5, artNo := "5" },
    targetLaw := some "K0060044",
    targetArt := some "201-1",
    evidence := .notInLaw "201-1" }
theorem fault_DanglingArticle_0_0061_ok :
    fault_DanglingArticle_0_0061.ok law_K0060044 (some law_K0060044) (some idx_K0060044) = true := by
  decide +kernel

def fault_DanglingArticle_0_0062 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "K0060044",
    srcArt := "5",
    srcLoc := some { artIdx := 5, artNo := "5" },
    targetLaw := some "K0060044",
    targetArt := some "256",
    evidence := .notInLaw "256" }
theorem fault_DanglingArticle_0_0062_ok :
    fault_DanglingArticle_0_0062.ok law_K0060044 (some law_K0060044) (some idx_K0060044) = true := by
  decide +kernel

def fault_DanglingArticle_0_0063 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "K0060044",
    srcArt := "5",
    srcLoc := some { artIdx := 5, artNo := "5" },
    targetLaw := some "K0060044",
    targetArt := some "58",
    evidence := .notInLaw "58" }
theorem fault_DanglingArticle_0_0063_ok :
    fault_DanglingArticle_0_0063.ok law_K0060044 (some law_K0060044) (some idx_K0060044) = true := by
  decide +kernel

def fault_DanglingArticle_0_0064 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "K0060044",
    srcArt := "5",
    srcLoc := some { artIdx := 5, artNo := "5" },
    targetLaw := some "K0060044",
    targetArt := some "63",
    evidence := .notInLaw "63" }
theorem fault_DanglingArticle_0_0064_ok :
    fault_DanglingArticle_0_0064.ok law_K0060044 (some law_K0060044) (some idx_K0060044) = true := by
  decide +kernel

def fault_DanglingArticle_0_0065 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "A0020029",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "A0020029",
    targetArt := some "10",
    evidence := .notInLaw "10" }
theorem fault_DanglingArticle_0_0065_ok :
    fault_DanglingArticle_0_0065.ok law_A0020029 (some law_A0020029) (some idx_A0020029) = true := by
  decide +kernel

def fault_DanglingArticle_0_0066 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "A0020048",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0020048",
    targetArt := some "17",
    evidence := .notInLaw "17" }
theorem fault_DanglingArticle_0_0066_ok :
    fault_DanglingArticle_0_0066.ok law_A0020048 (some law_A0020048) (some idx_A0020048) = true := by
  decide +kernel

def fault_DanglingArticle_0_0067 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "A0020061",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := some "A0020061",
    targetArt := some "74",
    evidence := .notInLaw "74" }
theorem fault_DanglingArticle_0_0067_ok :
    fault_DanglingArticle_0_0067.ok law_A0020061 (some law_A0020061) (some idx_A0020061) = true := by
  decide +kernel

def fault_DanglingArticle_0_0068 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "A0020207",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "A0020207",
    targetArt := some "34",
    evidence := .notInLaw "34" }
theorem fault_DanglingArticle_0_0068_ok :
    fault_DanglingArticle_0_0068.ok law_A0020207 (some law_A0020207) (some idx_A0020207) = true := by
  decide +kernel

def fault_DanglingArticle_0_0069 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "A0030071",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "A0030071",
    targetArt := some "102",
    evidence := .notInLaw "102" }
theorem fault_DanglingArticle_0_0069_ok :
    fault_DanglingArticle_0_0069.ok law_A0030071 (some law_A0030071) (some idx_A0030071) = true := by
  decide +kernel

def fault_DanglingArticle_0_0070 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "A0030072",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "A0030072",
    targetArt := some "21",
    evidence := .notInLaw "21" }
theorem fault_DanglingArticle_0_0070_ok :
    fault_DanglingArticle_0_0070.ok law_A0030072 (some law_A0030072) (some idx_A0030072) = true := by
  decide +kernel

def fault_DanglingArticle_0_0071 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "A0030072",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "A0030072",
    targetArt := some "37",
    evidence := .notInLaw "37" }
theorem fault_DanglingArticle_0_0071_ok :
    fault_DanglingArticle_0_0071.ok law_A0030072 (some law_A0030072) (some idx_A0030072) = true := by
  decide +kernel

def fault_DanglingArticle_0_0072 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "A0030072",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "A0030072",
    targetArt := some "57",
    evidence := .notInLaw "57" }
theorem fault_DanglingArticle_0_0072_ok :
    fault_DanglingArticle_0_0072.ok law_A0030072 (some law_A0030072) (some idx_A0030072) = true := by
  decide +kernel

def fault_DanglingArticle_0_0073 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "C0010030",
    srcArt := "19",
    srcLoc := some { artIdx := 18, artNo := "19" },
    targetLaw := some "C0010030",
    targetArt := some "119-1",
    evidence := .notInLaw "119-1" }
theorem fault_DanglingArticle_0_0073_ok :
    fault_DanglingArticle_0_0073.ok law_C0010030 (some law_C0010030) (some idx_C0010030) = true := by
  decide +kernel

def fault_DanglingArticle_0_0074 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "C0010050",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "C0010050",
    targetArt := some "153-1",
    evidence := .notInLaw "153-1" }
theorem fault_DanglingArticle_0_0074_ok :
    fault_DanglingArticle_0_0074.ok law_C0010050 (some law_C0010050) (some idx_C0010050) = true := by
  decide +kernel

def fault_DanglingArticle_0_0075 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "C0010050",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "C0010050",
    targetArt := some "153-3",
    evidence := .notInLaw "153-3" }
theorem fault_DanglingArticle_0_0075_ok :
    fault_DanglingArticle_0_0075.ok law_C0010050 (some law_C0010050) (some idx_C0010050) = true := by
  decide +kernel

def fault_DanglingArticle_0_0076 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "C0010050",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "C0010050",
    targetArt := some "153-6",
    evidence := .notInLaw "153-6" }
theorem fault_DanglingArticle_0_0076_ok :
    fault_DanglingArticle_0_0076.ok law_C0010050 (some law_C0010050) (some idx_C0010050) = true := by
  decide +kernel

def fault_DanglingArticle_0_0077 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "D0000077",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0000077",
    targetArt := some "30",
    evidence := .notInLaw "30" }
theorem fault_DanglingArticle_0_0077_ok :
    fault_DanglingArticle_0_0077.ok law_D0000077 (some law_D0000077) (some idx_D0000077) = true := by
  decide +kernel

def fault_DanglingArticle_0_0078 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "D0010002",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "D0010001",
    targetArt := some "25",
    evidence := .notInLaw "25" }
theorem fault_DanglingArticle_0_0078_ok :
    fault_DanglingArticle_0_0078.ok law_D0010002 (some law_D0010001) (some idx_D0010001) = true := by
  decide +kernel

def fault_DanglingArticle_0_0079 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "D0050090",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "D0050090",
    targetArt := some "44",
    evidence := .notInLaw "44" }
theorem fault_DanglingArticle_0_0079_ok :
    fault_DanglingArticle_0_0079.ok law_D0050090 (some law_D0050090) (some idx_D0050090) = true := by
  decide +kernel

def fault_DanglingArticle_0_0080 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "D0050195",
    srcArt := "20-1",
    srcLoc := some { artIdx := 22, artNo := "20-1" },
    targetLaw := some "D0050195",
    targetArt := some "23",
    evidence := .notInLaw "23" }
theorem fault_DanglingArticle_0_0080_ok :
    fault_DanglingArticle_0_0080.ok law_D0050195 (some law_D0050195) (some idx_D0050195) = true := by
  decide +kernel

def fault_DanglingArticle_0_0081 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "D0060011",
    srcArt := "46",
    srcLoc := some { artIdx := 47, artNo := "46" },
    targetLaw := some "D0060011",
    targetArt := some "89",
    evidence := .notInLaw "89" }
theorem fault_DanglingArticle_0_0081_ok :
    fault_DanglingArticle_0_0081.ok law_D0060011 (some law_D0060011) (some idx_D0060011) = true := by
  decide +kernel

def fault_DanglingArticle_0_0082 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "D0060011",
    srcArt := "46",
    srcLoc := some { artIdx := 47, artNo := "46" },
    targetLaw := some "D0060011",
    targetArt := some "90",
    evidence := .notInLaw "90" }
theorem fault_DanglingArticle_0_0082_ok :
    fault_DanglingArticle_0_0082.ok law_D0060011 (some law_D0060011) (some idx_D0060011) = true := by
  decide +kernel

def fault_DanglingArticle_0_0083 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "D0060011",
    srcArt := "49",
    srcLoc := some { artIdx := 50, artNo := "49" },
    targetLaw := some "D0060011",
    targetArt := some "91",
    evidence := .notInLaw "91" }
theorem fault_DanglingArticle_0_0083_ok :
    fault_DanglingArticle_0_0083.ok law_D0060011 (some law_D0060011) (some idx_D0060011) = true := by
  decide +kernel

def fault_DanglingArticle_0_0084 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "D0060011",
    srcArt := "49",
    srcLoc := some { artIdx := 50, artNo := "49" },
    targetLaw := some "D0060011",
    targetArt := some "92",
    evidence := .notInLaw "92" }
theorem fault_DanglingArticle_0_0084_ok :
    fault_DanglingArticle_0_0084.ok law_D0060011 (some law_D0060011) (some idx_D0060011) = true := by
  decide +kernel

def fault_DanglingArticle_0_0085 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "D0060116",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "A0030121",
    targetArt := some "14-1",
    evidence := .notInLaw "14-1" }
theorem fault_DanglingArticle_0_0085_ok :
    fault_DanglingArticle_0_0085.ok law_D0060116 (some law_A0030121) (some idx_A0030121) = true := by
  decide +kernel

def fault_DanglingArticle_0_0086 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "D0060139",
    srcArt := "13",
    srcLoc := some { artIdx := 12, artNo := "13" },
    targetLaw := some "D0060139",
    targetArt := some "81-4",
    evidence := .notInLaw "81-4" }
theorem fault_DanglingArticle_0_0086_ok :
    fault_DanglingArticle_0_0086.ok law_D0060139 (some law_D0060139) (some idx_D0060139) = true := by
  decide +kernel

def fault_DanglingArticle_0_0087 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "D0060140",
    srcArt := "16",
    srcLoc := some { artIdx := 15, artNo := "16" },
    targetLaw := some "D0060140",
    targetArt := some "79-1",
    evidence := .notInLaw "79-1" }
theorem fault_DanglingArticle_0_0087_ok :
    fault_DanglingArticle_0_0087.ok law_D0060140 (some law_D0060140) (some idx_D0060140) = true := by
  decide +kernel

def fault_DanglingArticle_0_0088 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "D0060141",
    srcArt := "15",
    srcLoc := some { artIdx := 14, artNo := "15" },
    targetLaw := some "D0060141",
    targetArt := some "47-4",
    evidence := .notInLaw "47-4" }
theorem fault_DanglingArticle_0_0088_ok :
    fault_DanglingArticle_0_0088.ok law_D0060141 (some law_D0060141) (some idx_D0060141) = true := by
  decide +kernel

def fault_DanglingArticle_0_0089 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "D0070114",
    srcArt := "3-2",
    srcLoc := some { artIdx := 4, artNo := "3-2" },
    targetLaw := some "D0070114",
    targetArt := some "164-1",
    evidence := .notInLaw "164-1" }
theorem fault_DanglingArticle_0_0089_ok :
    fault_DanglingArticle_0_0089.ok law_D0070114 (some law_D0070114) (some idx_D0070114) = true := by
  decide +kernel

def fault_DanglingArticle_0_0090 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "D0070117",
    srcArt := "138-1",
    srcLoc := some { artIdx := 152, artNo := "138-1" },
    targetLaw := some "D0070117",
    targetArt := some "162",
    evidence := .notInLaw "162" }
theorem fault_DanglingArticle_0_0090_ok :
    fault_DanglingArticle_0_0090.ok law_D0070117 (some law_D0070117) (some idx_D0070117) = true := by
  decide +kernel

def fault_DanglingArticle_0_0091 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "D0070117",
    srcArt := "138-1",
    srcLoc := some { artIdx := 152, artNo := "138-1" },
    targetLaw := some "D0070117",
    targetArt := some "182",
    evidence := .notInLaw "182" }
theorem fault_DanglingArticle_0_0091_ok :
    fault_DanglingArticle_0_0091.ok law_D0070117 (some law_D0070117) (some idx_D0070117) = true := by
  decide +kernel

def fault_DanglingArticle_0_0092 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "D0070117",
    srcArt := "138-1",
    srcLoc := some { artIdx := 152, artNo := "138-1" },
    targetLaw := some "D0070117",
    targetArt := some "259",
    evidence := .notInLaw "259" }
theorem fault_DanglingArticle_0_0092_ok :
    fault_DanglingArticle_0_0092.ok law_D0070117 (some law_D0070117) (some idx_D0070117) = true := by
  decide +kernel

def fault_DanglingArticle_0_0093 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "D0070117",
    srcArt := "3",
    srcLoc := some { artIdx := 4, artNo := "3" },
    targetLaw := some "D0070117",
    targetArt := some "116-2",
    evidence := .notInLaw "116-2" }
theorem fault_DanglingArticle_0_0093_ok :
    fault_DanglingArticle_0_0093.ok law_D0070117 (some law_D0070117) (some idx_D0070117) = true := by
  decide +kernel

def fault_DanglingArticle_0_0094 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "D0070124",
    srcArt := "11-1",
    srcLoc := some { artIdx := 11, artNo := "11-1" },
    targetLaw := some "D0070124",
    targetArt := some "99",
    evidence := .notInLaw "99" }
theorem fault_DanglingArticle_0_0094_ok :
    fault_DanglingArticle_0_0094.ok law_D0070124 (some law_D0070124) (some idx_D0070124) = true := by
  decide +kernel

def fault_DanglingArticle_0_0095 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "D0070143",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "D0070143",
    targetArt := some "15",
    evidence := .notInLaw "15" }
theorem fault_DanglingArticle_0_0095_ok :
    fault_DanglingArticle_0_0095.ok law_D0070143 (some law_D0070143) (some idx_D0070143) = true := by
  decide +kernel

def fault_DanglingArticle_0_0096 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "D0070143",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "D0070143",
    targetArt := some "15",
    evidence := .notInLaw "15" }
theorem fault_DanglingArticle_0_0096_ok :
    fault_DanglingArticle_0_0096.ok law_D0070143 (some law_D0070143) (some idx_D0070143) = true := by
  decide +kernel

def fault_DanglingArticle_0_0097 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "D0070185",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0070185",
    targetArt := some "15",
    evidence := .notInLaw "15" }
theorem fault_DanglingArticle_0_0097_ok :
    fault_DanglingArticle_0_0097.ok law_D0070185 (some law_D0070185) (some idx_D0070185) = true := by
  decide +kernel

def fault_DanglingArticle_0_0098 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "D0070237",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "D0070237",
    targetArt := some "15-1",
    evidence := .notInLaw "15-1" }
theorem fault_DanglingArticle_0_0098_ok :
    fault_DanglingArticle_0_0098.ok law_D0070237 (some law_D0070237) (some idx_D0070237) = true := by
  decide +kernel

def fault_DanglingArticle_0_0099 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "D0080029",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0080029",
    targetArt := some "30-1",
    evidence := .notInLaw "30-1" }
theorem fault_DanglingArticle_0_0099_ok :
    fault_DanglingArticle_0_0099.ok law_D0080029 (some law_D0080029) (some idx_D0080029) = true := by
  decide +kernel

def fault_DanglingArticle_0_0100 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "D0080029",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0080029",
    targetArt := some "31-1",
    evidence := .notInLaw "31-1" }
theorem fault_DanglingArticle_0_0100_ok :
    fault_DanglingArticle_0_0100.ok law_D0080029 (some law_D0080029) (some idx_D0080029) = true := by
  decide +kernel

def fault_DanglingArticle_0_0101 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "D0080029",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0080029",
    targetArt := some "56-1",
    evidence := .notInLaw "56-1" }
theorem fault_DanglingArticle_0_0101_ok :
    fault_DanglingArticle_0_0101.ok law_D0080029 (some law_D0080029) (some idx_D0080029) = true := by
  decide +kernel

def fault_DanglingArticle_0_0102 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "D0080029",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0080029",
    targetArt := some "92",
    evidence := .notInLaw "92" }
theorem fault_DanglingArticle_0_0102_ok :
    fault_DanglingArticle_0_0102.ok law_D0080029 (some law_D0080029) (some idx_D0080029) = true := by
  decide +kernel

def fault_DanglingArticle_0_0103 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "D0080029",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0080029",
    targetArt := some "29-2",
    evidence := .notInLaw "29-2" }
theorem fault_DanglingArticle_0_0103_ok :
    fault_DanglingArticle_0_0103.ok law_D0080029 (some law_D0080029) (some idx_D0080029) = true := by
  decide +kernel

def fault_DanglingArticle_0_0104 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "D0080029",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0080029",
    targetArt := some "35-1",
    evidence := .notInLaw "35-1" }
theorem fault_DanglingArticle_0_0104_ok :
    fault_DanglingArticle_0_0104.ok law_D0080029 (some law_D0080029) (some idx_D0080029) = true := by
  decide +kernel

def fault_DanglingArticle_0_0105 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "D0080029",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0080029",
    targetArt := some "53-1",
    evidence := .notInLaw "53-1" }
theorem fault_DanglingArticle_0_0105_ok :
    fault_DanglingArticle_0_0105.ok law_D0080029 (some law_D0080029) (some idx_D0080029) = true := by
  decide +kernel

def fault_DanglingArticle_0_0106 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "D0080029",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := some "D0080029",
    targetArt := some "92",
    evidence := .notInLaw "92" }
theorem fault_DanglingArticle_0_0106_ok :
    fault_DanglingArticle_0_0106.ok law_D0080029 (some law_D0080029) (some idx_D0080029) = true := by
  decide +kernel

def fault_DanglingArticle_0_0107 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "D0080029",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := some "D0080029",
    targetArt := some "90-1",
    evidence := .notInLaw "90-1" }
theorem fault_DanglingArticle_0_0107_ok :
    fault_DanglingArticle_0_0107.ok law_D0080029 (some law_D0080029) (some idx_D0080029) = true := by
  decide +kernel

def fault_DanglingArticle_0_0108 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "D0080056",
    srcArt := "34",
    srcLoc := some { artIdx := 33, artNo := "34" },
    targetLaw := some "D0080056",
    targetArt := some "13-1",
    evidence := .notInLaw "13-1" }
theorem fault_DanglingArticle_0_0108_ok :
    fault_DanglingArticle_0_0108.ok law_D0080056 (some law_D0080056) (some idx_D0080056) = true := by
  decide +kernel

def fault_DanglingArticle_0_0109 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "D0080208",
    srcArt := "22",
    srcLoc := some { artIdx := 21, artNo := "22" },
    targetLaw := some "D0080208",
    targetArt := some "20-2",
    evidence := .notInLaw "20-2" }
theorem fault_DanglingArticle_0_0109_ok :
    fault_DanglingArticle_0_0109.ok law_D0080208 (some law_D0080208) (some idx_D0080208) = true := by
  decide +kernel

def fault_DanglingArticle_0_0110 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "D0130023",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "D0130023",
    targetArt := some "11",
    evidence := .notInLaw "11" }
theorem fault_DanglingArticle_0_0110_ok :
    fault_DanglingArticle_0_0110.ok law_D0130023 (some law_D0130023) (some idx_D0130023) = true := by
  decide +kernel

def fault_DanglingArticle_0_0111 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "D0130023",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "D0130023",
    targetArt := some "11",
    evidence := .notInLaw "11" }
theorem fault_DanglingArticle_0_0111_ok :
    fault_DanglingArticle_0_0111.ok law_D0130023 (some law_D0130023) (some idx_D0130023) = true := by
  decide +kernel

def fault_DanglingArticle_0_0112 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "D0130023",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "D0130023",
    targetArt := some "11",
    evidence := .notInLaw "11" }
theorem fault_DanglingArticle_0_0112_ok :
    fault_DanglingArticle_0_0112.ok law_D0130023 (some law_D0130023) (some idx_D0130023) = true := by
  decide +kernel

def fault_DanglingArticle_0_0113 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "D0130035",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "D0130035",
    targetArt := some "9",
    evidence := .notInLaw "9" }
theorem fault_DanglingArticle_0_0113_ok :
    fault_DanglingArticle_0_0113.ok law_D0130035 (some law_D0130035) (some idx_D0130035) = true := by
  decide +kernel

def fault_DanglingArticle_0_0114 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "E0010016",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "E0010016",
    targetArt := some "15",
    evidence := .notInLaw "15" }
theorem fault_DanglingArticle_0_0114_ok :
    fault_DanglingArticle_0_0114.ok law_E0010016 (some law_E0010016) (some idx_E0010016) = true := by
  decide +kernel

def fault_DanglingArticle_0_0115 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "E0020009",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "E0020009",
    targetArt := some "17",
    evidence := .notInLaw "17" }
theorem fault_DanglingArticle_0_0115_ok :
    fault_DanglingArticle_0_0115.ok law_E0020009 (some law_E0020009) (some idx_E0020009) = true := by
  decide +kernel

def fault_DanglingArticle_0_0116 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "E0020010",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "E0020010",
    targetArt := some "17",
    evidence := .notInLaw "17" }
theorem fault_DanglingArticle_0_0116_ok :
    fault_DanglingArticle_0_0116.ok law_E0020010 (some law_E0020010) (some idx_E0020010) = true := by
  decide +kernel

def fault_DanglingArticle_0_0117 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "E0020012",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "E0020012",
    targetArt := some "17",
    evidence := .notInLaw "17" }
theorem fault_DanglingArticle_0_0117_ok :
    fault_DanglingArticle_0_0117.ok law_E0020012 (some law_E0020012) (some idx_E0020012) = true := by
  decide +kernel

def fault_DanglingArticle_0_0118 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "E0020028",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "E0020028",
    targetArt := some "18-1",
    evidence := .notInLaw "18-1" }
theorem fault_DanglingArticle_0_0118_ok :
    fault_DanglingArticle_0_0118.ok law_E0020028 (some law_E0020028) (some idx_E0020028) = true := by
  decide +kernel

def fault_DanglingArticle_0_0119 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "E0020028",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := some "E0020028",
    targetArt := some "18-1",
    evidence := .notInLaw "18-1" }
theorem fault_DanglingArticle_0_0119_ok :
    fault_DanglingArticle_0_0119.ok law_E0020028 (some law_E0020028) (some idx_E0020028) = true := by
  decide +kernel

def fault_DanglingArticle_0_0120 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "F0000034",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "F0000034",
    targetArt := some "11",
    evidence := .notInLaw "11" }
theorem fault_DanglingArticle_0_0120_ok :
    fault_DanglingArticle_0_0120.ok law_F0000034 (some law_F0000034) (some idx_F0000034) = true := by
  decide +kernel

def fault_DanglingArticle_0_0121 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "F0000035",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "F0000035",
    targetArt := some "16",
    evidence := .notInLaw "16" }
theorem fault_DanglingArticle_0_0121_ok :
    fault_DanglingArticle_0_0121.ok law_F0000035 (some law_F0000035) (some idx_F0000035) = true := by
  decide +kernel

def fault_DanglingArticle_0_0122 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "F0000035",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "F0000035",
    targetArt := some "33",
    evidence := .notInLaw "33" }
theorem fault_DanglingArticle_0_0122_ok :
    fault_DanglingArticle_0_0122.ok law_F0000035 (some law_F0000035) (some idx_F0000035) = true := by
  decide +kernel

def fault_DanglingArticle_0_0123 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "G0330012",
    srcArt := "23",
    srcLoc := some { artIdx := 22, artNo := "23" },
    targetLaw := some "G0330012",
    targetArt := some "56",
    evidence := .notInLaw "56" }
theorem fault_DanglingArticle_0_0123_ok :
    fault_DanglingArticle_0_0123.ok law_G0330012 (some law_G0330012) (some idx_G0330012) = true := by
  decide +kernel

def fault_DanglingArticle_0_0124 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "G0330015",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "G0330015",
    targetArt := some "23",
    evidence := .notInLaw "23" }
theorem fault_DanglingArticle_0_0124_ok :
    fault_DanglingArticle_0_0124.ok law_G0330015 (some law_G0330015) (some idx_G0330015) = true := by
  decide +kernel

def fault_DanglingArticle_0_0125 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "G0340034",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "G0340034",
    targetArt := some "63",
    evidence := .notInLaw "63" }
theorem fault_DanglingArticle_0_0125_ok :
    fault_DanglingArticle_0_0125.ok law_G0340034 (some law_G0340034) (some idx_G0340034) = true := by
  decide +kernel

def fault_DanglingArticle_0_0126 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "G0340034",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "G0340034",
    targetArt := some "55",
    evidence := .notInLaw "55" }
theorem fault_DanglingArticle_0_0126_ok :
    fault_DanglingArticle_0_0126.ok law_G0340034 (some law_G0340034) (some idx_G0340034) = true := by
  decide +kernel

def fault_DanglingArticle_0_0127 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "G0340116",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "G0340116",
    targetArt := some "23",
    evidence := .notInLaw "23" }
theorem fault_DanglingArticle_0_0127_ok :
    fault_DanglingArticle_0_0127.ok law_G0340116 (some law_G0340116) (some idx_G0340116) = true := by
  decide +kernel

def fault_DanglingArticle_0_0128 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "G0340120",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "G0340120",
    targetArt := some "23",
    evidence := .notInLaw "23" }
theorem fault_DanglingArticle_0_0128_ok :
    fault_DanglingArticle_0_0128.ok law_G0340120 (some law_G0340120) (some idx_G0340120) = true := by
  decide +kernel

def fault_DanglingArticle_0_0129 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "G0340120",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "G0340120",
    targetArt := some "15",
    evidence := .notInLaw "15" }
theorem fault_DanglingArticle_0_0129_ok :
    fault_DanglingArticle_0_0129.ok law_G0340120 (some law_G0340120) (some idx_G0340120) = true := by
  decide +kernel

def fault_DanglingArticle_0_0130 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "G0340160",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := some "G0340160",
    targetArt := some "63",
    evidence := .notInLaw "63" }
theorem fault_DanglingArticle_0_0130_ok :
    fault_DanglingArticle_0_0130.ok law_G0340160 (some law_G0340160) (some idx_G0340160) = true := by
  decide +kernel

def fault_DanglingArticle_0_0131 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "G0340160",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := some "G0340160",
    targetArt := some "55",
    evidence := .notInLaw "55" }
theorem fault_DanglingArticle_0_0131_ok :
    fault_DanglingArticle_0_0131.ok law_G0340160 (some law_G0340160) (some idx_G0340160) = true := by
  decide +kernel

def fault_DanglingArticle_0_0132 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "G0350046",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "G0350001",
    targetArt := some "5-1",
    evidence := .notInLaw "5-1" }
theorem fault_DanglingArticle_0_0132_ok :
    fault_DanglingArticle_0_0132.ok law_G0350046 (some law_G0350001) (some idx_G0350001) = true := by
  decide +kernel

def fault_DanglingArticle_0_0133 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "G0380111",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "G0380098",
    targetArt := some "18",
    evidence := .notInLaw "18" }
theorem fault_DanglingArticle_0_0133_ok :
    fault_DanglingArticle_0_0133.ok law_G0380111 (some law_G0380098) (some idx_G0380098) = true := by
  decide +kernel

def fault_DanglingArticle_0_0134 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "G0380111",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "G0380098",
    targetArt := some "17",
    evidence := .notInLaw "17" }
theorem fault_DanglingArticle_0_0134_ok :
    fault_DanglingArticle_0_0134.ok law_G0380111 (some law_G0380098) (some idx_G0380098) = true := by
  decide +kernel

def fault_DanglingArticle_0_0135 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "G0380171",
    srcArt := "13",
    srcLoc := some { artIdx := 12, artNo := "13" },
    targetLaw := some "G0380171",
    targetArt := some "56",
    evidence := .notInLaw "56" }
theorem fault_DanglingArticle_0_0135_ok :
    fault_DanglingArticle_0_0135.ok law_G0380171 (some law_G0380171) (some idx_G0380171) = true := by
  decide +kernel

def fault_DanglingArticle_0_0136 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "G0380179",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "G0300035",
    targetArt := some "25",
    evidence := .notInLaw "25" }
theorem fault_DanglingArticle_0_0136_ok :
    fault_DanglingArticle_0_0136.ok law_G0380179 (some law_G0300035) (some idx_G0300035) = true := by
  decide +kernel

def fault_DanglingArticle_0_0137 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "G0380179",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "G0300035",
    targetArt := some "25",
    evidence := .notInLaw "25" }
theorem fault_DanglingArticle_0_0137_ok :
    fault_DanglingArticle_0_0137.ok law_G0380179 (some law_G0300035) (some idx_G0300035) = true := by
  decide +kernel

def fault_DanglingArticle_0_0138 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "G0380251",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "G0380251",
    targetArt := some "7",
    evidence := .notInLaw "7" }
theorem fault_DanglingArticle_0_0138_ok :
    fault_DanglingArticle_0_0138.ok law_G0380251 (some law_G0380251) (some idx_G0380251) = true := by
  decide +kernel

def fault_DanglingArticle_0_0139 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "G0390015",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "G0390015",
    targetArt := some "15",
    evidence := .notInLaw "15" }
theorem fault_DanglingArticle_0_0139_ok :
    fault_DanglingArticle_0_0139.ok law_G0390015 (some law_G0390015) (some idx_G0390015) = true := by
  decide +kernel

def fault_DanglingArticle_0_0140 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "G0400022",
    srcArt := "16",
    srcLoc := some { artIdx := 16, artNo := "16" },
    targetLaw := some "G0400022",
    targetArt := some "3-1",
    evidence := .notInLaw "3-1" }
theorem fault_DanglingArticle_0_0140_ok :
    fault_DanglingArticle_0_0140.ok law_G0400022 (some law_G0400022) (some idx_G0400022) = true := by
  decide +kernel

def fault_DanglingArticle_0_0141 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "G0400054",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "G0400054",
    targetArt := some "21",
    evidence := .notInLaw "21" }
theorem fault_DanglingArticle_0_0141_ok :
    fault_DanglingArticle_0_0141.ok law_G0400054 (some law_G0400054) (some idx_G0400054) = true := by
  decide +kernel

def fault_DanglingArticle_0_0142 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "G0400054",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "G0400054",
    targetArt := some "21",
    evidence := .notInLaw "21" }
theorem fault_DanglingArticle_0_0142_ok :
    fault_DanglingArticle_0_0142.ok law_G0400054 (some law_G0400054) (some idx_G0400054) = true := by
  decide +kernel

def fault_DanglingArticle_0_0143 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "G0400054",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "G0400054",
    targetArt := some "21",
    evidence := .notInLaw "21" }
theorem fault_DanglingArticle_0_0143_ok :
    fault_DanglingArticle_0_0143.ok law_G0400054 (some law_G0400054) (some idx_G0400054) = true := by
  decide +kernel

def fault_DanglingArticle_0_0144 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "G0400054",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "G0400054",
    targetArt := some "21",
    evidence := .notInLaw "21" }
theorem fault_DanglingArticle_0_0144_ok :
    fault_DanglingArticle_0_0144.ok law_G0400054 (some law_G0400054) (some idx_G0400054) = true := by
  decide +kernel

def fault_DanglingArticle_0_0145 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "G0400054",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "G0400054",
    targetArt := some "21",
    evidence := .notInLaw "21" }
theorem fault_DanglingArticle_0_0145_ok :
    fault_DanglingArticle_0_0145.ok law_G0400054 (some law_G0400054) (some idx_G0400054) = true := by
  decide +kernel

def fault_DanglingArticle_0_0146 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "G0400054",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := some "G0400054",
    targetArt := some "21",
    evidence := .notInLaw "21" }
theorem fault_DanglingArticle_0_0146_ok :
    fault_DanglingArticle_0_0146.ok law_G0400054 (some law_G0400054) (some idx_G0400054) = true := by
  decide +kernel

def fault_DanglingArticle_0_0147 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "G0400129",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "J0080023",
    targetArt := some "2-1",
    evidence := .notInLaw "2-1" }
theorem fault_DanglingArticle_0_0147_ok :
    fault_DanglingArticle_0_0147.ok law_G0400129 (some law_J0080023) (some idx_J0080023) = true := by
  decide +kernel

def fault_DanglingArticle_0_0148 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "G0400148",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := some "G0400148",
    targetArt := some "53",
    evidence := .notInLaw "53" }
theorem fault_DanglingArticle_0_0148_ok :
    fault_DanglingArticle_0_0148.ok law_G0400148 (some law_G0400148) (some idx_G0400148) = true := by
  decide +kernel

def fault_DanglingArticle_0_0149 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "G0400148",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := some "G0400148",
    targetArt := some "66",
    evidence := .notInLaw "66" }
theorem fault_DanglingArticle_0_0149_ok :
    fault_DanglingArticle_0_0149.ok law_G0400148 (some law_G0400148) (some idx_G0400148) = true := by
  decide +kernel

def fault_DanglingArticle_0_0150 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "G0400148",
    srcArt := "14",
    srcLoc := some { artIdx := 13, artNo := "14" },
    targetLaw := some "G0400148",
    targetArt := some "53",
    evidence := .notInLaw "53" }
theorem fault_DanglingArticle_0_0150_ok :
    fault_DanglingArticle_0_0150.ok law_G0400148 (some law_G0400148) (some idx_G0400148) = true := by
  decide +kernel

def fault_DanglingArticle_0_0151 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "G0400148",
    srcArt := "17",
    srcLoc := some { artIdx := 16, artNo := "17" },
    targetLaw := some "G0400148",
    targetArt := some "53",
    evidence := .notInLaw "53" }
theorem fault_DanglingArticle_0_0151_ok :
    fault_DanglingArticle_0_0151.ok law_G0400148 (some law_G0400148) (some idx_G0400148) = true := by
  decide +kernel

def fault_DanglingArticle_0_0152 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "G0400148",
    srcArt := "18",
    srcLoc := some { artIdx := 17, artNo := "18" },
    targetLaw := some "G0400148",
    targetArt := some "53",
    evidence := .notInLaw "53" }
theorem fault_DanglingArticle_0_0152_ok :
    fault_DanglingArticle_0_0152.ok law_G0400148 (some law_G0400148) (some idx_G0400148) = true := by
  decide +kernel

def fault_DanglingArticle_0_0153 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "G0400148",
    srcArt := "31",
    srcLoc := some { artIdx := 30, artNo := "31" },
    targetLaw := some "G0400148",
    targetArt := some "53",
    evidence := .notInLaw "53" }
theorem fault_DanglingArticle_0_0153_ok :
    fault_DanglingArticle_0_0153.ok law_G0400148 (some law_G0400148) (some idx_G0400148) = true := by
  decide +kernel

def fault_DanglingArticle_0_0154 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "G0400148",
    srcArt := "31",
    srcLoc := some { artIdx := 30, artNo := "31" },
    targetLaw := some "G0400148",
    targetArt := some "54",
    evidence := .notInLaw "54" }
theorem fault_DanglingArticle_0_0154_ok :
    fault_DanglingArticle_0_0154.ok law_G0400148 (some law_G0400148) (some idx_G0400148) = true := by
  decide +kernel

def fault_DanglingArticle_0_0155 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "H0040036",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "H0080067",
    targetArt := some "27-1",
    evidence := .notInLaw "27-1" }
theorem fault_DanglingArticle_0_0155_ok :
    fault_DanglingArticle_0_0155.ok law_H0040036 (some law_H0080067) (some idx_H0080067) = true := by
  decide +kernel

def fault_DanglingArticle_0_0156 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "H0060032",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "H0060032",
    targetArt := some "56",
    evidence := .notInLaw "56" }
theorem fault_DanglingArticle_0_0156_ok :
    fault_DanglingArticle_0_0156.ok law_H0060032 (some law_H0060032) (some idx_H0060032) = true := by
  decide +kernel

def fault_DanglingArticle_0_0157 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "H0060071",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := some "H0080067",
    targetArt := some "27-1",
    evidence := .notInLaw "27-1" }
theorem fault_DanglingArticle_0_0157_ok :
    fault_DanglingArticle_0_0157.ok law_H0060071 (some law_H0080067) (some idx_H0080067) = true := by
  decide +kernel

def fault_DanglingArticle_0_0158 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "H0070030",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "H0070030",
    targetArt := some "66",
    evidence := .notInLaw "66" }
theorem fault_DanglingArticle_0_0158_ok :
    fault_DanglingArticle_0_0158.ok law_H0070030 (some law_H0070030) (some idx_H0070030) = true := by
  decide +kernel

def fault_DanglingArticle_0_0159 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "H0070081",
    srcArt := "14-3",
    srcLoc := some { artIdx := 16, artNo := "14-3" },
    targetLaw := some "H0080067",
    targetArt := some "27-1",
    evidence := .notInLaw "27-1" }
theorem fault_DanglingArticle_0_0159_ok :
    fault_DanglingArticle_0_0159.ok law_H0070081 (some law_H0080067) (some idx_H0080067) = true := by
  decide +kernel

def fault_DanglingArticle_0_0160 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "H0080095",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := some "H0080067",
    targetArt := some "27-1",
    evidence := .notInLaw "27-1" }
theorem fault_DanglingArticle_0_0160_ok :
    fault_DanglingArticle_0_0160.ok law_H0080095 (some law_H0080067) (some idx_H0080067) = true := by
  decide +kernel

def fault_DanglingArticle_0_0161 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "H0120071",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := some "H0080067",
    targetArt := some "27-1",
    evidence := .notInLaw "27-1" }
theorem fault_DanglingArticle_0_0161_ok :
    fault_DanglingArticle_0_0161.ok law_H0120071 (some law_H0080067) (some idx_H0080067) = true := by
  decide +kernel

def fault_DanglingArticle_0_0162 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "H0120082",
    srcArt := "13",
    srcLoc := some { artIdx := 15, artNo := "13" },
    targetLaw := some "H0080067",
    targetArt := some "27-1",
    evidence := .notInLaw "27-1" }
theorem fault_DanglingArticle_0_0162_ok :
    fault_DanglingArticle_0_0162.ok law_H0120082 (some law_H0080067) (some idx_H0080067) = true := by
  decide +kernel

def fault_DanglingArticle_0_0163 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "H0120082",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "H0080067",
    targetArt := some "27-1",
    evidence := .notInLaw "27-1" }
theorem fault_DanglingArticle_0_0163_ok :
    fault_DanglingArticle_0_0163.ok law_H0120082 (some law_H0080067) (some idx_H0080067) = true := by
  decide +kernel

def fault_DanglingArticle_0_0164 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "H0120082",
    srcArt := "4-1",
    srcLoc := some { artIdx := 4, artNo := "4-1" },
    targetLaw := some "H0080067",
    targetArt := some "27-1",
    evidence := .notInLaw "27-1" }
theorem fault_DanglingArticle_0_0164_ok :
    fault_DanglingArticle_0_0164.ok law_H0120082 (some law_H0080067) (some idx_H0080067) = true := by
  decide +kernel

def fault_DanglingArticle_0_0165 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "H0140017",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := some "H0140017",
    targetArt := some "52",
    evidence := .notInLaw "52" }
theorem fault_DanglingArticle_0_0165_ok :
    fault_DanglingArticle_0_0165.ok law_H0140017 (some law_H0140017) (some idx_H0140017) = true := by
  decide +kernel

def fault_DanglingArticle_0_0166 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "H0150044",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := some "H0080067",
    targetArt := some "27-1",
    evidence := .notInLaw "27-1" }
theorem fault_DanglingArticle_0_0166_ok :
    fault_DanglingArticle_0_0166.ok law_H0150044 (some law_H0080067) (some idx_H0080067) = true := by
  decide +kernel

def fault_DanglingArticle_0_0167 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "H0150058",
    srcArt := "66",
    srcLoc := some { artIdx := 65, artNo := "66" },
    targetLaw := some "H0150058",
    targetArt := some "103",
    evidence := .notInLaw "103" }
theorem fault_DanglingArticle_0_0167_ok :
    fault_DanglingArticle_0_0167.ok law_H0150058 (some law_H0150058) (some idx_H0150058) = true := by
  decide +kernel

def fault_DanglingArticle_0_0168 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "H0150058",
    srcArt := "66",
    srcLoc := some { artIdx := 65, artNo := "66" },
    targetLaw := some "H0150058",
    targetArt := some "104",
    evidence := .notInLaw "104" }
theorem fault_DanglingArticle_0_0168_ok :
    fault_DanglingArticle_0_0168.ok law_H0150058 (some law_H0150058) (some idx_H0150058) = true := by
  decide +kernel

def fault_DanglingArticle_0_0169 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "H0150058",
    srcArt := "68",
    srcLoc := some { artIdx := 67, artNo := "68" },
    targetLaw := some "H0150058",
    targetArt := some "106",
    evidence := .notInLaw "106" }
theorem fault_DanglingArticle_0_0169_ok :
    fault_DanglingArticle_0_0169.ok law_H0150058 (some law_H0150058) (some idx_H0150058) = true := by
  decide +kernel

def fault_DanglingArticle_0_0170 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "H0160047",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "H0160047",
    targetArt := some "15",
    evidence := .notInLaw "15" }
theorem fault_DanglingArticle_0_0170_ok :
    fault_DanglingArticle_0_0170.ok law_H0160047 (some law_H0160047) (some idx_H0160047) = true := by
  decide +kernel

def fault_DanglingArticle_0_0171 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "H0160047",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := some "H0160047",
    targetArt := some "18",
    evidence := .notInLaw "18" }
theorem fault_DanglingArticle_0_0171_ok :
    fault_DanglingArticle_0_0171.ok law_H0160047 (some law_H0160047) (some idx_H0160047) = true := by
  decide +kernel

def fault_DanglingArticle_0_0172 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "H0160047",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "H0160047",
    targetArt := some "15",
    evidence := .notInLaw "15" }
theorem fault_DanglingArticle_0_0172_ok :
    fault_DanglingArticle_0_0172.ok law_H0160047 (some law_H0160047) (some idx_H0160047) = true := by
  decide +kernel

def fault_DanglingArticle_0_0173 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "I0020022",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "I0020022",
    targetArt := some "30",
    evidence := .notInLaw "30" }
theorem fault_DanglingArticle_0_0173_ok :
    fault_DanglingArticle_0_0173.ok law_I0020022 (some law_I0020022) (some idx_I0020022) = true := by
  decide +kernel

def fault_DanglingArticle_0_0174 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "I0030019",
    srcArt := "25",
    srcLoc := some { artIdx := 28, artNo := "25" },
    targetLaw := some "I0030019",
    targetArt := some "13-1",
    evidence := .notInLaw "13-1" }
theorem fault_DanglingArticle_0_0174_ok :
    fault_DanglingArticle_0_0174.ok law_I0030019 (some law_I0030019) (some idx_I0030019) = true := by
  decide +kernel

def fault_DanglingArticle_0_0175 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "I0030019",
    srcArt := "26",
    srcLoc := some { artIdx := 29, artNo := "26" },
    targetLaw := some "I0030019",
    targetArt := some "13-1",
    evidence := .notInLaw "13-1" }
theorem fault_DanglingArticle_0_0175_ok :
    fault_DanglingArticle_0_0175.ok law_I0030019 (some law_I0030019) (some idx_I0030019) = true := by
  decide +kernel

def fault_DanglingArticle_0_0176 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "I0030046",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "I0030046",
    targetArt := some "29",
    evidence := .notInLaw "29" }
theorem fault_DanglingArticle_0_0176_ok :
    fault_DanglingArticle_0_0176.ok law_I0030046 (some law_I0030046) (some idx_I0030046) = true := by
  decide +kernel

def fault_DanglingArticle_0_0177 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "I0030046",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "I0030046",
    targetArt := some "29",
    evidence := .notInLaw "29" }
theorem fault_DanglingArticle_0_0177_ok :
    fault_DanglingArticle_0_0177.ok law_I0030046 (some law_I0030046) (some idx_I0030046) = true := by
  decide +kernel

def fault_DanglingArticle_0_0178 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "I0030052",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := some "I0030052",
    targetArt := some "473",
    evidence := .notInLaw "473" }
theorem fault_DanglingArticle_0_0178_ok :
    fault_DanglingArticle_0_0178.ok law_I0030052 (some law_I0030052) (some idx_I0030052) = true := by
  decide +kernel

def fault_DanglingArticle_0_0179 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "I0030052",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "I0030052",
    targetArt := some "473",
    evidence := .notInLaw "473" }
theorem fault_DanglingArticle_0_0179_ok :
    fault_DanglingArticle_0_0179.ok law_I0030052 (some law_I0030052) (some idx_I0030052) = true := by
  decide +kernel

def fault_DanglingArticle_0_0180 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "I0030052",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := some "I0030052",
    targetArt := some "473",
    evidence := .notInLaw "473" }
theorem fault_DanglingArticle_0_0180_ok :
    fault_DanglingArticle_0_0180.ok law_I0030052 (some law_I0030052) (some idx_I0030052) = true := by
  decide +kernel

def fault_DanglingArticle_0_0181 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "I0030054",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := some "I0030054",
    targetArt := some "31-1",
    evidence := .notInLaw "31-1" }
theorem fault_DanglingArticle_0_0181_ok :
    fault_DanglingArticle_0_0181.ok law_I0030054 (some law_I0030054) (some idx_I0030054) = true := by
  decide +kernel

def fault_DanglingArticle_0_0182 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "I0050027",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := some "I0050022",
    targetArt := some "34",
    evidence := .notInLaw "34" }
theorem fault_DanglingArticle_0_0182_ok :
    fault_DanglingArticle_0_0182.ok law_I0050027 (some law_I0050022) (some idx_I0050022) = true := by
  decide +kernel

def fault_DanglingArticle_0_0183 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "I0050027",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "I0050027",
    targetArt := some "20",
    evidence := .notInLaw "20" }
theorem fault_DanglingArticle_0_0183_ok :
    fault_DanglingArticle_0_0183.ok law_I0050027 (some law_I0050027) (some idx_I0050027) = true := by
  decide +kernel

def fault_DanglingArticle_0_0184 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "I0050027",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "I0050022",
    targetArt := some "36",
    evidence := .notInLaw "36" }
theorem fault_DanglingArticle_0_0184_ok :
    fault_DanglingArticle_0_0184.ok law_I0050027 (some law_I0050022) (some idx_I0050022) = true := by
  decide +kernel

def fault_DanglingArticle_0_0185 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "J0000073",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "J0000073",
    targetArt := some "25",
    evidence := .notInLaw "25" }
theorem fault_DanglingArticle_0_0185_ok :
    fault_DanglingArticle_0_0185.ok law_J0000073 (some law_J0000073) (some idx_J0000073) = true := by
  decide +kernel

def fault_DanglingArticle_0_0186 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "J0120029",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "J0120029",
    targetArt := some "52",
    evidence := .notInLaw "52" }
theorem fault_DanglingArticle_0_0186_ok :
    fault_DanglingArticle_0_0186.ok law_J0120029 (some law_J0120029) (some idx_J0120029) = true := by
  decide +kernel

def fault_DanglingArticle_0_0187 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "J0120045",
    srcArt := "13",
    srcLoc := some { artIdx := 12, artNo := "13" },
    targetLaw := some "J0120044",
    targetArt := some "55",
    evidence := .notInLaw "55" }
theorem fault_DanglingArticle_0_0187_ok :
    fault_DanglingArticle_0_0187.ok law_J0120045 (some law_J0120044) (some idx_J0120044) = true := by
  decide +kernel

def fault_DanglingArticle_0_0188 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "J0130078",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "J0130078",
    targetArt := some "27",
    evidence := .notInLaw "27" }
theorem fault_DanglingArticle_0_0188_ok :
    fault_DanglingArticle_0_0188.ok law_J0130078 (some law_J0130078) (some idx_J0130078) = true := by
  decide +kernel

def fault_DanglingArticle_0_0189 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "J0130090",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := some "J0130090",
    targetArt := some "21",
    evidence := .notInLaw "21" }
theorem fault_DanglingArticle_0_0189_ok :
    fault_DanglingArticle_0_0189.ok law_J0130090 (some law_J0130090) (some idx_J0130090) = true := by
  decide +kernel

def fault_DanglingArticle_0_0190 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "J0130090",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := some "J0130090",
    targetArt := some "22",
    evidence := .notInLaw "22" }
theorem fault_DanglingArticle_0_0190_ok :
    fault_DanglingArticle_0_0190.ok law_J0130090 (some law_J0130090) (some idx_J0130090) = true := by
  decide +kernel

def fault_DanglingArticle_0_0191 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "J0130099",
    srcArt := "14",
    srcLoc := some { artIdx := 13, artNo := "14" },
    targetLaw := some "J0130099",
    targetArt := some "15-4",
    evidence := .notInLaw "15-4" }
theorem fault_DanglingArticle_0_0191_ok :
    fault_DanglingArticle_0_0191.ok law_J0130099 (some law_J0130099) (some idx_J0130099) = true := by
  decide +kernel

def fault_DanglingArticle_0_0192 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "J0130099",
    srcArt := "22",
    srcLoc := some { artIdx := 21, artNo := "22" },
    targetLaw := some "J0130099",
    targetArt := some "15-4",
    evidence := .notInLaw "15-4" }
theorem fault_DanglingArticle_0_0192_ok :
    fault_DanglingArticle_0_0192.ok law_J0130099 (some law_J0130099) (some idx_J0130099) = true := by
  decide +kernel

def fault_DanglingArticle_0_0193 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "J0130099",
    srcArt := "25",
    srcLoc := some { artIdx := 24, artNo := "25" },
    targetLaw := some "J0130099",
    targetArt := some "15-4",
    evidence := .notInLaw "15-4" }
theorem fault_DanglingArticle_0_0193_ok :
    fault_DanglingArticle_0_0193.ok law_J0130099 (some law_J0130099) (some idx_J0130099) = true := by
  decide +kernel

def fault_DanglingArticle_0_0194 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "J0130099",
    srcArt := "27",
    srcLoc := some { artIdx := 26, artNo := "27" },
    targetLaw := some "J0130099",
    targetArt := some "15-3",
    evidence := .notInLaw "15-3" }
theorem fault_DanglingArticle_0_0194_ok :
    fault_DanglingArticle_0_0194.ok law_J0130099 (some law_J0130099) (some idx_J0130099) = true := by
  decide +kernel

def fault_DanglingArticle_0_0195 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "J0130099",
    srcArt := "28",
    srcLoc := some { artIdx := 27, artNo := "28" },
    targetLaw := some "J0130099",
    targetArt := some "15-2",
    evidence := .notInLaw "15-2" }
theorem fault_DanglingArticle_0_0195_ok :
    fault_DanglingArticle_0_0195.ok law_J0130099 (some law_J0130099) (some idx_J0130099) = true := by
  decide +kernel

def fault_DanglingArticle_0_0196 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "K0010080",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "K0010080",
    targetArt := some "18",
    evidence := .notInLaw "18" }
theorem fault_DanglingArticle_0_0196_ok :
    fault_DanglingArticle_0_0196.ok law_K0010080 (some law_K0010080) (some idx_K0010080) = true := by
  decide +kernel

def fault_DanglingArticle_0_0197 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "K0010085",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "K0010085",
    targetArt := some "18",
    evidence := .notInLaw "18" }
theorem fault_DanglingArticle_0_0197_ok :
    fault_DanglingArticle_0_0197.ok law_K0010085 (some law_K0010085) (some idx_K0010085) = true := by
  decide +kernel

def fault_DanglingArticle_0_0198 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "K0010086",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "K0010086",
    targetArt := some "18",
    evidence := .notInLaw "18" }
theorem fault_DanglingArticle_0_0198_ok :
    fault_DanglingArticle_0_0198.ok law_K0010086 (some law_K0010086) (some idx_K0010086) = true := by
  decide +kernel

def fault_DanglingArticle_0_0199 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "K0010087",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "K0010087",
    targetArt := some "18",
    evidence := .notInLaw "18" }
theorem fault_DanglingArticle_0_0199_ok :
    fault_DanglingArticle_0_0199.ok law_K0010087 (some law_K0010087) (some idx_K0010087) = true := by
  decide +kernel

def fault_DanglingArticle_0_0200 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "K0010088",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "K0010088",
    targetArt := some "18",
    evidence := .notInLaw "18" }
theorem fault_DanglingArticle_0_0200_ok :
    fault_DanglingArticle_0_0200.ok law_K0010088 (some law_K0010088) (some idx_K0010088) = true := by
  decide +kernel

def fault_DanglingArticle_0_0201 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "K0010089",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "K0010089",
    targetArt := some "18",
    evidence := .notInLaw "18" }
theorem fault_DanglingArticle_0_0201_ok :
    fault_DanglingArticle_0_0201.ok law_K0010089 (some law_K0010089) (some idx_K0010089) = true := by
  decide +kernel

def fault_DanglingArticle_0_0202 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "K0010098",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "K0010098",
    targetArt := some "18",
    evidence := .notInLaw "18" }
theorem fault_DanglingArticle_0_0202_ok :
    fault_DanglingArticle_0_0202.ok law_K0010098 (some law_K0010098) (some idx_K0010098) = true := by
  decide +kernel

def fault_DanglingArticle_0_0203 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "K0010108",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "K0010108",
    targetArt := some "18",
    evidence := .notInLaw "18" }
theorem fault_DanglingArticle_0_0203_ok :
    fault_DanglingArticle_0_0203.ok law_K0010108 (some law_K0010108) (some idx_K0010108) = true := by
  decide +kernel

def fault_DanglingArticle_0_0204 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "K0010110",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "K0010110",
    targetArt := some "18",
    evidence := .notInLaw "18" }
theorem fault_DanglingArticle_0_0204_ok :
    fault_DanglingArticle_0_0204.ok law_K0010110 (some law_K0010110) (some idx_K0010110) = true := by
  decide +kernel

def fault_DanglingArticle_0_0205 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "K0010111",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "K0010111",
    targetArt := some "18",
    evidence := .notInLaw "18" }
theorem fault_DanglingArticle_0_0205_ok :
    fault_DanglingArticle_0_0205.ok law_K0010111 (some law_K0010111) (some idx_K0010111) = true := by
  decide +kernel

def fault_DanglingArticle_0_0206 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "K0010113",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "K0010113",
    targetArt := some "18",
    evidence := .notInLaw "18" }
theorem fault_DanglingArticle_0_0206_ok :
    fault_DanglingArticle_0_0206.ok law_K0010113 (some law_K0010113) (some idx_K0010113) = true := by
  decide +kernel

def fault_DanglingArticle_0_0207 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "K0020008",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "K0020008",
    targetArt := some "15",
    evidence := .notInLaw "15" }
theorem fault_DanglingArticle_0_0207_ok :
    fault_DanglingArticle_0_0207.ok law_K0020008 (some law_K0020008) (some idx_K0020008) = true := by
  decide +kernel

def fault_DanglingArticle_0_0208 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "K0020047",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "K0020047",
    targetArt := some "15",
    evidence := .notInLaw "15" }
theorem fault_DanglingArticle_0_0208_ok :
    fault_DanglingArticle_0_0208.ok law_K0020047 (some law_K0020047) (some idx_K0020047) = true := by
  decide +kernel

def fault_DanglingArticle_0_0209 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "K0020047",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "K0020047",
    targetArt := some "15",
    evidence := .notInLaw "15" }
theorem fault_DanglingArticle_0_0209_ok :
    fault_DanglingArticle_0_0209.ok law_K0020047 (some law_K0020047) (some idx_K0020047) = true := by
  decide +kernel

def fault_DanglingArticle_0_0210 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "K0020061",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := some "K0020061",
    targetArt := some "34",
    evidence := .notInLaw "34" }
theorem fault_DanglingArticle_0_0210_ok :
    fault_DanglingArticle_0_0210.ok law_K0020061 (some law_K0020061) (some idx_K0020061) = true := by
  decide +kernel

def fault_DanglingArticle_0_0211 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "K0020061",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "K0020061",
    targetArt := some "34",
    evidence := .notInLaw "34" }
theorem fault_DanglingArticle_0_0211_ok :
    fault_DanglingArticle_0_0211.ok law_K0020061 (some law_K0020061) (some idx_K0020061) = true := by
  decide +kernel

def fault_DanglingArticle_0_0212 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "K0040003",
    srcArt := "90",
    srcLoc := some { artIdx := 109, artNo := "90" },
    targetLaw := some "K0040001",
    targetArt := some "87",
    evidence := .notInLaw "87" }
theorem fault_DanglingArticle_0_0212_ok :
    fault_DanglingArticle_0_0212.ok law_K0040003 (some law_K0040001) (some idx_K0040001) = true := by
  decide +kernel

def fault_DanglingArticle_0_0213 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "K0040003",
    srcArt := "90",
    srcLoc := some { artIdx := 109, artNo := "90" },
    targetLaw := some "K0040001",
    targetArt := some "89",
    evidence := .notInLaw "89" }
theorem fault_DanglingArticle_0_0213_ok :
    fault_DanglingArticle_0_0213.ok law_K0040003 (some law_K0040001) (some idx_K0040001) = true := by
  decide +kernel

def fault_DanglingArticle_0_0214 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "K0060098",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "K0060153",
    targetArt := some "26",
    evidence := .notInLaw "26" }
theorem fault_DanglingArticle_0_0214_ok :
    fault_DanglingArticle_0_0214.ok law_K0060098 (some law_K0060153) (some idx_K0060153) = true := by
  decide +kernel

def fault_DanglingArticle_0_0215 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "K0060147",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := some "K0060147",
    targetArt := some "39",
    evidence := .notInLaw "39" }
theorem fault_DanglingArticle_0_0215_ok :
    fault_DanglingArticle_0_0215.ok law_K0060147 (some law_K0060147) (some idx_K0060147) = true := by
  decide +kernel

def fault_DanglingArticle_0_0216 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "K0060153",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "K0060153",
    targetArt := some "39",
    evidence := .notInLaw "39" }
theorem fault_DanglingArticle_0_0216_ok :
    fault_DanglingArticle_0_0216.ok law_K0060153 (some law_K0060153) (some idx_K0060153) = true := by
  decide +kernel

def fault_DanglingArticle_0_0217 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "K0070064",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "K0070001",
    targetArt := some "62",
    evidence := .notInLaw "62" }
theorem fault_DanglingArticle_0_0217_ok :
    fault_DanglingArticle_0_0217.ok law_K0070064 (some law_K0070001) (some idx_K0070001) = true := by
  decide +kernel

def fault_DanglingArticle_0_0218 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "K0090070",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "K0090070",
    targetArt := some "32",
    evidence := .notInLaw "32" }
theorem fault_DanglingArticle_0_0218_ok :
    fault_DanglingArticle_0_0218.ok law_K0090070 (some law_K0090070) (some idx_K0090070) = true := by
  decide +kernel

def fault_DanglingArticle_0_0219 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "K0090070",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "K0090070",
    targetArt := some "32",
    evidence := .notInLaw "32" }
theorem fault_DanglingArticle_0_0219_ok :
    fault_DanglingArticle_0_0219.ok law_K0090070 (some law_K0090070) (some idx_K0090070) = true := by
  decide +kernel

def fault_DanglingArticle_0_0220 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "K0090070",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "K0090070",
    targetArt := some "32",
    evidence := .notInLaw "32" }
theorem fault_DanglingArticle_0_0220_ok :
    fault_DanglingArticle_0_0220.ok law_K0090070 (some law_K0090070) (some idx_K0090070) = true := by
  decide +kernel

def fault_DanglingArticle_0_0221 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "L0020010",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "L0020034",
    targetArt := some "12",
    evidence := .notInLaw "12" }
theorem fault_DanglingArticle_0_0221_ok :
    fault_DanglingArticle_0_0221.ok law_L0020010 (some law_L0020034) (some idx_L0020034) = true := by
  decide +kernel

def fault_DanglingArticle_0_0222 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "L0020077",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "L0020077",
    targetArt := some "15",
    evidence := .notInLaw "15" }
theorem fault_DanglingArticle_0_0222_ok :
    fault_DanglingArticle_0_0222.ok law_L0020077 (some law_L0020077) (some idx_L0020077) = true := by
  decide +kernel

def fault_DanglingArticle_0_0223 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "L0020077",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "L0020077",
    targetArt := some "15",
    evidence := .notInLaw "15" }
theorem fault_DanglingArticle_0_0223_ok :
    fault_DanglingArticle_0_0223.ok law_L0020077 (some law_L0020077) (some idx_L0020077) = true := by
  decide +kernel

def fault_DanglingArticle_0_0224 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "L0020174",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "L0020174",
    targetArt := some "10",
    evidence := .notInLaw "10" }
theorem fault_DanglingArticle_0_0224_ok :
    fault_DanglingArticle_0_0224.ok law_L0020174 (some law_L0020174) (some idx_L0020174) = true := by
  decide +kernel

def fault_DanglingArticle_0_0225 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "L0040113",
    srcArt := "13",
    srcLoc := some { artIdx := 12, artNo := "13" },
    targetLaw := some "L0040113",
    targetArt := some "41",
    evidence := .notInLaw "41" }
theorem fault_DanglingArticle_0_0225_ok :
    fault_DanglingArticle_0_0225.ok law_L0040113 (some law_L0040113) (some idx_L0040113) = true := by
  decide +kernel

def fault_DanglingArticle_0_0226 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "L0040113",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "L0040113",
    targetArt := some "41",
    evidence := .notInLaw "41" }
theorem fault_DanglingArticle_0_0226_ok :
    fault_DanglingArticle_0_0226.ok law_L0040113 (some law_L0040113) (some idx_L0040113) = true := by
  decide +kernel

def fault_DanglingArticle_0_0227 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "L0040113",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "L0040113",
    targetArt := some "18",
    evidence := .notInLaw "18" }
theorem fault_DanglingArticle_0_0227_ok :
    fault_DanglingArticle_0_0227.ok law_L0040113 (some law_L0040113) (some idx_L0040113) = true := by
  decide +kernel

def fault_DanglingArticle_0_0228 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "L0040113",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "L0040113",
    targetArt := some "20",
    evidence := .notInLaw "20" }
theorem fault_DanglingArticle_0_0228_ok :
    fault_DanglingArticle_0_0228.ok law_L0040113 (some law_L0040113) (some idx_L0040113) = true := by
  decide +kernel

def fault_DanglingArticle_0_0229 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "L0040113",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "L0040113",
    targetArt := some "21",
    evidence := .notInLaw "21" }
theorem fault_DanglingArticle_0_0229_ok :
    fault_DanglingArticle_0_0229.ok law_L0040113 (some law_L0040113) (some idx_L0040113) = true := by
  decide +kernel

def fault_DanglingArticle_0_0230 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "L0040113",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "L0040113",
    targetArt := some "22",
    evidence := .notInLaw "22" }
theorem fault_DanglingArticle_0_0230_ok :
    fault_DanglingArticle_0_0230.ok law_L0040113 (some law_L0040113) (some idx_L0040113) = true := by
  decide +kernel

def fault_DanglingArticle_0_0231 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "L0040113",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "L0040113",
    targetArt := some "29",
    evidence := .notInLaw "29" }
theorem fault_DanglingArticle_0_0231_ok :
    fault_DanglingArticle_0_0231.ok law_L0040113 (some law_L0040113) (some idx_L0040113) = true := by
  decide +kernel

def fault_DanglingArticle_0_0232 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "L0070064",
    srcArt := "25",
    srcLoc := some { artIdx := 24, artNo := "25" },
    targetLaw := some "L0070045",
    targetArt := some "19-1",
    evidence := .notInLaw "19-1" }
theorem fault_DanglingArticle_0_0232_ok :
    fault_DanglingArticle_0_0232.ok law_L0070064 (some law_L0070045) (some idx_L0070045) = true := by
  decide +kernel

def fault_DanglingArticle_0_0233 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "M0050072",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "M0050072",
    targetArt := some "13",
    evidence := .notInLaw "13" }
theorem fault_DanglingArticle_0_0233_ok :
    fault_DanglingArticle_0_0233.ok law_M0050072 (some law_M0050072) (some idx_M0050072) = true := by
  decide +kernel

def fault_DanglingArticle_0_0234 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "M0050072",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "M0050072",
    targetArt := some "26",
    evidence := .notInLaw "26" }
theorem fault_DanglingArticle_0_0234_ok :
    fault_DanglingArticle_0_0234.ok law_M0050072 (some law_M0050072) (some idx_M0050072) = true := by
  decide +kernel

def fault_DanglingArticle_0_0235 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "M0050072",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "M0050072",
    targetArt := some "18",
    evidence := .notInLaw "18" }
theorem fault_DanglingArticle_0_0235_ok :
    fault_DanglingArticle_0_0235.ok law_M0050072 (some law_M0050072) (some idx_M0050072) = true := by
  decide +kernel

def fault_DanglingArticle_0_0236 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "M0060037",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "M0060037",
    targetArt := some "15",
    evidence := .notInLaw "15" }
theorem fault_DanglingArticle_0_0236_ok :
    fault_DanglingArticle_0_0236.ok law_M0060037 (some law_M0060037) (some idx_M0060037) = true := by
  decide +kernel

def fault_DanglingArticle_0_0237 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "M0060037",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "M0060037",
    targetArt := some "15",
    evidence := .notInLaw "15" }
theorem fault_DanglingArticle_0_0237_ok :
    fault_DanglingArticle_0_0237.ok law_M0060037 (some law_M0060037) (some idx_M0060037) = true := by
  decide +kernel

def fault_DanglingArticle_0_0238 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "M0070014",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "M0070013",
    targetArt := some "35-2",
    evidence := .notInLaw "35-2" }
theorem fault_DanglingArticle_0_0238_ok :
    fault_DanglingArticle_0_0238.ok law_M0070014 (some law_M0070013) (some idx_M0070013) = true := by
  decide +kernel

def fault_DanglingArticle_0_0239 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "M0070070",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "M0070070",
    targetArt := some "7",
    evidence := .notInLaw "7" }
theorem fault_DanglingArticle_0_0239_ok :
    fault_DanglingArticle_0_0239.ok law_M0070070 (some law_M0070070) (some idx_M0070070) = true := by
  decide +kernel

def fault_DanglingArticle_0_0240 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "M0090018",
    srcArt := "14",
    srcLoc := some { artIdx := 13, artNo := "14" },
    targetLaw := some "M0090018",
    targetArt := some "10-1",
    evidence := .notInLaw "10-1" }
theorem fault_DanglingArticle_0_0240_ok :
    fault_DanglingArticle_0_0240.ok law_M0090018 (some law_M0090018) (some idx_M0090018) = true := by
  decide +kernel

def fault_DanglingArticle_0_0241 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "N0060066",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := some "N0060033",
    targetArt := some "10-2",
    evidence := .notInLaw "10-2" }
theorem fault_DanglingArticle_0_0241_ok :
    fault_DanglingArticle_0_0241.ok law_N0060066 (some law_N0060033) (some idx_N0060033) = true := by
  decide +kernel

def fault_DanglingArticle_0_0242 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "O0020110",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "O0020110",
    targetArt := some "27",
    evidence := .notInLaw "27" }
theorem fault_DanglingArticle_0_0242_ok :
    fault_DanglingArticle_0_0242.ok law_O0020110 (some law_O0020110) (some idx_O0020110) = true := by
  decide +kernel

def fault_DanglingArticle_0_0243 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "O0020114",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "O0020114",
    targetArt := some "27",
    evidence := .notInLaw "27" }
theorem fault_DanglingArticle_0_0243_ok :
    fault_DanglingArticle_0_0243.ok law_O0020114 (some law_O0020114) (some idx_O0020114) = true := by
  decide +kernel

def fault_DanglingArticle_0_0244 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "O0050073",
    srcArt := "17",
    srcLoc := some { artIdx := 16, artNo := "17" },
    targetLaw := some "O0050073",
    targetArt := some "26",
    evidence := .notInLaw "26" }
theorem fault_DanglingArticle_0_0244_ok :
    fault_DanglingArticle_0_0244.ok law_O0050073 (some law_O0050073) (some idx_O0050073) = true := by
  decide +kernel

def fault_DanglingArticle_0_0245 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "O0050074",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "O0050074",
    targetArt := some "17",
    evidence := .notInLaw "17" }
theorem fault_DanglingArticle_0_0245_ok :
    fault_DanglingArticle_0_0245.ok law_O0050074 (some law_O0050074) (some idx_O0050074) = true := by
  decide +kernel

def fault_DanglingArticle_0_0246 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "O0050076",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "O0050076",
    targetArt := some "30",
    evidence := .notInLaw "30" }
theorem fault_DanglingArticle_0_0246_ok :
    fault_DanglingArticle_0_0246.ok law_O0050076 (some law_O0050076) (some idx_O0050076) = true := by
  decide +kernel

def fault_DanglingArticle_0_0247 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "O0050076",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := some "O0050076",
    targetArt := some "22",
    evidence := .notInLaw "22" }
theorem fault_DanglingArticle_0_0247_ok :
    fault_DanglingArticle_0_0247.ok law_O0050076 (some law_O0050076) (some idx_O0050076) = true := by
  decide +kernel

def fault_DanglingArticle_0_0248 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "O0050076",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := some "O0050076",
    targetArt := some "26",
    evidence := .notInLaw "26" }
theorem fault_DanglingArticle_0_0248_ok :
    fault_DanglingArticle_0_0248.ok law_O0050076 (some law_O0050076) (some idx_O0050076) = true := by
  decide +kernel

def fault_DanglingArticle_0_0249 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "O0050076",
    srcArt := "13",
    srcLoc := some { artIdx := 12, artNo := "13" },
    targetLaw := some "O0050076",
    targetArt := some "26",
    evidence := .notInLaw "26" }
theorem fault_DanglingArticle_0_0249_ok :
    fault_DanglingArticle_0_0249.ok law_O0050076 (some law_O0050076) (some idx_O0050076) = true := by
  decide +kernel

def fault_DanglingArticle_0_0250 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "P0040009",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "P0040002",
    targetArt := some "39-1",
    evidence := .notInLaw "39-1" }
theorem fault_DanglingArticle_0_0250_ok :
    fault_DanglingArticle_0_0250.ok law_P0040009 (some law_P0040002) (some idx_P0040002) = true := by
  decide +kernel

end TwLaw.Generated.Faults
