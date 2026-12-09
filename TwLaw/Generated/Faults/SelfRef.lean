import TwLaw.Kernel.Basic
import TwLaw.Kernel.Index
import TwLaw.Kernel.Fault
import TwLaw.Generated.Laws.PrefixA_0
import TwLaw.Generated.Laws.PrefixA_1
import TwLaw.Generated.Laws.PrefixA_2
import TwLaw.Generated.Laws.PrefixD_1
import TwLaw.Generated.Laws.PrefixD_2
import TwLaw.Generated.Laws.PrefixD_4
import TwLaw.Generated.Laws.PrefixD_6
import TwLaw.Generated.Laws.PrefixE
import TwLaw.Generated.Laws.PrefixF_0
import TwLaw.Generated.Laws.PrefixG_0
import TwLaw.Generated.Laws.PrefixG_1
import TwLaw.Generated.Laws.PrefixG_2
import TwLaw.Generated.Laws.PrefixG_3
import TwLaw.Generated.Laws.PrefixG_4
import TwLaw.Generated.Laws.PrefixH_0
import TwLaw.Generated.Laws.PrefixI_1
import TwLaw.Generated.Laws.PrefixJ_0
import TwLaw.Generated.Laws.PrefixJ_1
import TwLaw.Generated.Laws.PrefixJ_2
import TwLaw.Generated.Laws.PrefixJ_3
import TwLaw.Generated.Laws.PrefixK_1
import TwLaw.Generated.Laws.PrefixK_2
import TwLaw.Generated.Laws.PrefixK_3
import TwLaw.Generated.Laws.PrefixK_4
import TwLaw.Generated.Laws.PrefixL_0
import TwLaw.Generated.Laws.PrefixL_1
import TwLaw.Generated.Laws.PrefixM_0
import TwLaw.Generated.Laws.PrefixM_1
import TwLaw.Generated.Laws.PrefixN_0
import TwLaw.Generated.Laws.PrefixN_1
import TwLaw.Generated.Laws.PrefixO_0
import TwLaw.Generated.Laws.PrefixP
import TwLaw.Generated.Laws.PrefixS_0

/-! Kernel-proved fault certificates: SelfRef (88 faults). -/

namespace TwLaw.Generated.Faults
open TwLaw.Generated.Laws

def fault_SelfRef_0001 : Fault :=
  { kind := .selfRef,
    srcLaw := "D0050046",
    srcArt := "52-1",
    srcLoc := some { artIdx := 56, artNo := "52-1" },
    targetLaw := some "D0050046",
    targetArt := some "52-1",
    evidence := .selfCitation { artIdx := 56, artNo := "52-1" } "prev_para_at_first" }
theorem fault_SelfRef_0001_ok :
    fault_SelfRef_0001.ok law_D0050046 (some law_D0050046) none = true := by
  decide +kernel

def fault_SelfRef_0002 : Fault :=
  { kind := .selfRef,
    srcLaw := "D0050125",
    srcArt := "43",
    srcLoc := some { artIdx := 47, artNo := "43" },
    targetLaw := some "D0050125",
    targetArt := some "43",
    evidence := .selfCitation { artIdx := 47, artNo := "43" } "prev_para_at_first" }
theorem fault_SelfRef_0002_ok :
    fault_SelfRef_0002.ok law_D0050125 (some law_D0050125) none = true := by
  decide +kernel

def fault_SelfRef_0003 : Fault :=
  { kind := .selfRef,
    srcLaw := "G0380001",
    srcArt := "108",
    srcLoc := some { artIdx := 149, artNo := "108" },
    targetLaw := some "G0380001",
    targetArt := some "108",
    evidence := .selfCitation { artIdx := 149, artNo := "108" } "prev_para_at_first" }
theorem fault_SelfRef_0003_ok :
    fault_SelfRef_0003.ok law_G0380001 (some law_G0380001) none = true := by
  decide +kernel

def fault_SelfRef_0004 : Fault :=
  { kind := .selfRef,
    srcLaw := "G0380001",
    srcArt := "108",
    srcLoc := some { artIdx := 149, artNo := "108" },
    targetLaw := some "G0380001",
    targetArt := some "108",
    evidence := .selfCitation { artIdx := 149, artNo := "108" } "prev_para_at_first" }
theorem fault_SelfRef_0004_ok :
    fault_SelfRef_0004.ok law_G0380001 (some law_G0380001) none = true := by
  decide +kernel

def fault_SelfRef_0005 : Fault :=
  { kind := .selfRef,
    srcLaw := "G0380001",
    srcArt := "108",
    srcLoc := some { artIdx := 149, artNo := "108" },
    targetLaw := some "G0380001",
    targetArt := some "108",
    evidence := .selfCitation { artIdx := 149, artNo := "108" } "prev_para_at_first" }
theorem fault_SelfRef_0005_ok :
    fault_SelfRef_0005.ok law_G0380001 (some law_G0380001) none = true := by
  decide +kernel

def fault_SelfRef_0006 : Fault :=
  { kind := .selfRef,
    srcLaw := "G0380024",
    srcArt := "36",
    srcLoc := some { artIdx := 37, artNo := "36" },
    targetLaw := some "G0380024",
    targetArt := some "36",
    evidence := .selfCitation { artIdx := 37, artNo := "36" } "prev_para_at_first" }
theorem fault_SelfRef_0006_ok :
    fault_SelfRef_0006.ok law_G0380024 (some law_G0380024) none = true := by
  decide +kernel

def fault_SelfRef_0007 : Fault :=
  { kind := .selfRef,
    srcLaw := "I0040018",
    srcArt := "33",
    srcLoc := some { artIdx := 32, artNo := "33" },
    targetLaw := some "I0040018",
    targetArt := some "33",
    evidence := .selfCitation { artIdx := 32, artNo := "33" } "prev_para_at_first" }
theorem fault_SelfRef_0007_ok :
    fault_SelfRef_0007.ok law_I0040018 (some law_I0040018) none = true := by
  decide +kernel

def fault_SelfRef_0008 : Fault :=
  { kind := .selfRef,
    srcLaw := "J0030079",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := some "J0030079",
    targetArt := some "9",
    evidence := .selfCitation { artIdx := 8, artNo := "9" } "prev_para_at_first" }
theorem fault_SelfRef_0008_ok :
    fault_SelfRef_0008.ok law_J0030079 (some law_J0030079) none = true := by
  decide +kernel

def fault_SelfRef_0009 : Fault :=
  { kind := .selfRef,
    srcLaw := "K0090067",
    srcArt := "29",
    srcLoc := some { artIdx := 28, artNo := "29" },
    targetLaw := some "K0090067",
    targetArt := some "29",
    evidence := .selfCitation { artIdx := 28, artNo := "29" } "prev_para_at_first" }
theorem fault_SelfRef_0009_ok :
    fault_SelfRef_0009.ok law_K0090067 (some law_K0090067) none = true := by
  decide +kernel

def fault_SelfRef_0010 : Fault :=
  { kind := .selfRef,
    srcLaw := "L0020150",
    srcArt := "56",
    srcLoc := some { artIdx := 55, artNo := "56" },
    targetLaw := some "L0020150",
    targetArt := some "56",
    evidence := .selfCitation { artIdx := 55, artNo := "56" } "prev_para_at_first" }
theorem fault_SelfRef_0010_ok :
    fault_SelfRef_0010.ok law_L0020150 (some law_L0020150) none = true := by
  decide +kernel

def fault_SelfRef_0011 : Fault :=
  { kind := .selfRef,
    srcLaw := "P0050008",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := some "P0050008",
    targetArt := some "10",
    evidence := .selfCitation { artIdx := 9, artNo := "10" } "prev_para_at_first" }
theorem fault_SelfRef_0011_ok :
    fault_SelfRef_0011.ok law_P0050008 (some law_P0050008) none = true := by
  decide +kernel

def fault_SelfRef_0012 : Fault :=
  { kind := .selfRef,
    srcLaw := "A0010103",
    srcArt := "19",
    srcLoc := some { artIdx := 18, artNo := "19" },
    targetLaw := some "A0010103",
    targetArt := some "19",
    evidence := .selfCitation { artIdx := 18, artNo := "19" } "prev_para_at_first" }
theorem fault_SelfRef_0012_ok :
    fault_SelfRef_0012.ok law_A0010103 (some law_A0010103) none = true := by
  decide +kernel

def fault_SelfRef_0013 : Fault :=
  { kind := .selfRef,
    srcLaw := "A0020004",
    srcArt := "15",
    srcLoc := some { artIdx := 14, artNo := "15" },
    targetLaw := some "A0020004",
    targetArt := some "15",
    evidence := .selfCitation { artIdx := 14, artNo := "15" } "prev_para_at_first" }
theorem fault_SelfRef_0013_ok :
    fault_SelfRef_0013.ok law_A0020004 (some law_A0020004) none = true := by
  decide +kernel

def fault_SelfRef_0014 : Fault :=
  { kind := .selfRef,
    srcLaw := "A0020004",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "A0020004",
    targetArt := some "4",
    evidence := .selfCitation { artIdx := 3, artNo := "4" } "prev_para_at_first" }
theorem fault_SelfRef_0014_ok :
    fault_SelfRef_0014.ok law_A0020004 (some law_A0020004) none = true := by
  decide +kernel

def fault_SelfRef_0015 : Fault :=
  { kind := .selfRef,
    srcLaw := "A0020012",
    srcArt := "15",
    srcLoc := some { artIdx := 14, artNo := "15" },
    targetLaw := some "A0020012",
    targetArt := some "15",
    evidence := .selfCitation { artIdx := 14, artNo := "15" } "prev_para_at_first" }
theorem fault_SelfRef_0015_ok :
    fault_SelfRef_0015.ok law_A0020012 (some law_A0020012) none = true := by
  decide +kernel

def fault_SelfRef_0016 : Fault :=
  { kind := .selfRef,
    srcLaw := "A0020012",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "A0020012",
    targetArt := some "4",
    evidence := .selfCitation { artIdx := 3, artNo := "4" } "prev_para_at_first" }
theorem fault_SelfRef_0016_ok :
    fault_SelfRef_0016.ok law_A0020012 (some law_A0020012) none = true := by
  decide +kernel

def fault_SelfRef_0017 : Fault :=
  { kind := .selfRef,
    srcLaw := "A0020027",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := some "A0020027",
    targetArt := some "11",
    evidence := .selfCitation { artIdx := 10, artNo := "11" } "prev_para_at_first" }
theorem fault_SelfRef_0017_ok :
    fault_SelfRef_0017.ok law_A0020027 (some law_A0020027) none = true := by
  decide +kernel

def fault_SelfRef_0018 : Fault :=
  { kind := .selfRef,
    srcLaw := "A0020031",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "A0020031",
    targetArt := some "5",
    evidence := .selfCitation { artIdx := 4, artNo := "5" } "prev_para_at_first" }
theorem fault_SelfRef_0018_ok :
    fault_SelfRef_0018.ok law_A0020031 (some law_A0020031) none = true := by
  decide +kernel

def fault_SelfRef_0019 : Fault :=
  { kind := .selfRef,
    srcLaw := "A0020143",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := some "A0020143",
    targetArt := some "7",
    evidence := .selfCitation { artIdx := 6, artNo := "7" } "prev_para_at_first" }
theorem fault_SelfRef_0019_ok :
    fault_SelfRef_0019.ok law_A0020143 (some law_A0020143) none = true := by
  decide +kernel

def fault_SelfRef_0020 : Fault :=
  { kind := .selfRef,
    srcLaw := "A0030012",
    srcArt := "13",
    srcLoc := some { artIdx := 12, artNo := "13" },
    targetLaw := some "A0030012",
    targetArt := some "13",
    evidence := .selfCitation { artIdx := 12, artNo := "13" } "prev_para_at_first" }
theorem fault_SelfRef_0020_ok :
    fault_SelfRef_0020.ok law_A0030012 (some law_A0030012) none = true := by
  decide +kernel

def fault_SelfRef_0021 : Fault :=
  { kind := .selfRef,
    srcLaw := "A0030048",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := some "A0030048",
    targetArt := some "10",
    evidence := .selfCitation { artIdx := 9, artNo := "10" } "prev_para_at_first" }
theorem fault_SelfRef_0021_ok :
    fault_SelfRef_0021.ok law_A0030048 (some law_A0030048) none = true := by
  decide +kernel

def fault_SelfRef_0022 : Fault :=
  { kind := .selfRef,
    srcLaw := "A0030140",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "A0030140",
    targetArt := some "6",
    evidence := .selfCitation { artIdx := 5, artNo := "6" } "prev_para_at_first" }
theorem fault_SelfRef_0022_ok :
    fault_SelfRef_0022.ok law_A0030140 (some law_A0030140) none = true := by
  decide +kernel

def fault_SelfRef_0023 : Fault :=
  { kind := .selfRef,
    srcLaw := "D0020093",
    srcArt := "11",
    srcLoc := some { artIdx := 10, artNo := "11" },
    targetLaw := some "D0020093",
    targetArt := some "11",
    evidence := .selfCitation { artIdx := 10, artNo := "11" } "prev_para_at_first" }
theorem fault_SelfRef_0023_ok :
    fault_SelfRef_0023.ok law_D0020093 (some law_D0020093) none = true := by
  decide +kernel

def fault_SelfRef_0024 : Fault :=
  { kind := .selfRef,
    srcLaw := "D0020093",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := some "D0020093",
    targetArt := some "7",
    evidence := .selfCitation { artIdx := 6, artNo := "7" } "prev_para_at_first" }
theorem fault_SelfRef_0024_ok :
    fault_SelfRef_0024.ok law_D0020093 (some law_D0020093) none = true := by
  decide +kernel

def fault_SelfRef_0025 : Fault :=
  { kind := .selfRef,
    srcLaw := "D0020093",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := some "D0020093",
    targetArt := some "9",
    evidence := .selfCitation { artIdx := 8, artNo := "9" } "prev_para_at_first" }
theorem fault_SelfRef_0025_ok :
    fault_SelfRef_0025.ok law_D0020093 (some law_D0020093) none = true := by
  decide +kernel

def fault_SelfRef_0026 : Fault :=
  { kind := .selfRef,
    srcLaw := "D0070115",
    srcArt := "122",
    srcLoc := some { artIdx := 170, artNo := "122" },
    targetLaw := some "D0070115",
    targetArt := some "122",
    evidence := .selfCitation { artIdx := 170, artNo := "122" } "prev_para_at_first" }
theorem fault_SelfRef_0026_ok :
    fault_SelfRef_0026.ok law_D0070115 (some law_D0070115) none = true := by
  decide +kernel

def fault_SelfRef_0027 : Fault :=
  { kind := .selfRef,
    srcLaw := "D0070115",
    srcArt := "132",
    srcLoc := some { artIdx := 181, artNo := "132" },
    targetLaw := some "D0070115",
    targetArt := some "132",
    evidence := .selfCitation { artIdx := 181, artNo := "132" } "prev_para_at_first" }
theorem fault_SelfRef_0027_ok :
    fault_SelfRef_0027.ok law_D0070115 (some law_D0070115) none = true := by
  decide +kernel

def fault_SelfRef_0028 : Fault :=
  { kind := .selfRef,
    srcLaw := "D0070117",
    srcArt := "60",
    srcLoc := some { artIdx := 64, artNo := "60" },
    targetLaw := some "D0070117",
    targetArt := some "60",
    evidence := .selfCitation { artIdx := 64, artNo := "60" } "prev_para_at_first" }
theorem fault_SelfRef_0028_ok :
    fault_SelfRef_0028.ok law_D0070117 (some law_D0070117) none = true := by
  decide +kernel

def fault_SelfRef_0029 : Fault :=
  { kind := .selfRef,
    srcLaw := "D0080210",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "D0080210",
    targetArt := some "3",
    evidence := .selfCitation { artIdx := 2, artNo := "3" } "explicit_self_article_citation" }
theorem fault_SelfRef_0029_ok :
    fault_SelfRef_0029.ok law_D0080210 (some law_D0080210) none = true := by
  decide +kernel

def fault_SelfRef_0030 : Fault :=
  { kind := .selfRef,
    srcLaw := "D0090023",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "D0090023",
    targetArt := some "3",
    evidence := .selfCitation { artIdx := 2, artNo := "3" } "prev_para_at_first" }
theorem fault_SelfRef_0030_ok :
    fault_SelfRef_0030.ok law_D0090023 (some law_D0090023) none = true := by
  decide +kernel

def fault_SelfRef_0031 : Fault :=
  { kind := .selfRef,
    srcLaw := "D0130034",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "D0130034",
    targetArt := some "4",
    evidence := .selfCitation { artIdx := 3, artNo := "4" } "explicit_self_article_citation" }
theorem fault_SelfRef_0031_ok :
    fault_SelfRef_0031.ok law_D0130034 (some law_D0130034) none = true := by
  decide +kernel

def fault_SelfRef_0032 : Fault :=
  { kind := .selfRef,
    srcLaw := "E0010016",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "E0010016",
    targetArt := some "4",
    evidence := .selfCitation { artIdx := 3, artNo := "4" } "prev_para_at_first" }
theorem fault_SelfRef_0032_ok :
    fault_SelfRef_0032.ok law_E0010016 (some law_E0010016) none = true := by
  decide +kernel

def fault_SelfRef_0033 : Fault :=
  { kind := .selfRef,
    srcLaw := "F0000035",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "F0000035",
    targetArt := some "2",
    evidence := .selfCitation { artIdx := 1, artNo := "2" } "explicit_self_article_citation" }
theorem fault_SelfRef_0033_ok :
    fault_SelfRef_0033.ok law_F0000035 (some law_F0000035) none = true := by
  decide +kernel

def fault_SelfRef_0034 : Fault :=
  { kind := .selfRef,
    srcLaw := "F0010062",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "F0010062",
    targetArt := some "6",
    evidence := .selfCitation { artIdx := 5, artNo := "6" } "prev_para_at_first" }
theorem fault_SelfRef_0034_ok :
    fault_SelfRef_0034.ok law_F0010062 (some law_F0010062) none = true := by
  decide +kernel

def fault_SelfRef_0035 : Fault :=
  { kind := .selfRef,
    srcLaw := "F0040008",
    srcArt := "44",
    srcLoc := some { artIdx := 44, artNo := "44" },
    targetLaw := some "F0040008",
    targetArt := some "44",
    evidence := .selfCitation { artIdx := 44, artNo := "44" } "prev_para_at_first" }
theorem fault_SelfRef_0035_ok :
    fault_SelfRef_0035.ok law_F0040008 (some law_F0040008) none = true := by
  decide +kernel

def fault_SelfRef_0036 : Fault :=
  { kind := .selfRef,
    srcLaw := "G0310035",
    srcArt := "25",
    srcLoc := some { artIdx := 24, artNo := "25" },
    targetLaw := some "G0310035",
    targetArt := some "25",
    evidence := .selfCitation { artIdx := 24, artNo := "25" } "prev_para_at_first" }
theorem fault_SelfRef_0036_ok :
    fault_SelfRef_0036.ok law_G0310035 (some law_G0310035) none = true := by
  decide +kernel

def fault_SelfRef_0037 : Fault :=
  { kind := .selfRef,
    srcLaw := "G0340051",
    srcArt := "80",
    srcLoc := some { artIdx := 94, artNo := "80" },
    targetLaw := some "G0340051",
    targetArt := some "80",
    evidence := .selfCitation { artIdx := 94, artNo := "80" } "prev_para_at_first" }
theorem fault_SelfRef_0037_ok :
    fault_SelfRef_0037.ok law_G0340051 (some law_G0340051) none = true := by
  decide +kernel

def fault_SelfRef_0038 : Fault :=
  { kind := .selfRef,
    srcLaw := "G0350015",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "G0350015",
    targetArt := some "4",
    evidence := .selfCitation { artIdx := 3, artNo := "4" } "prev_para_at_first" }
theorem fault_SelfRef_0038_ok :
    fault_SelfRef_0038.ok law_G0350015 (some law_G0350015) none = true := by
  decide +kernel

def fault_SelfRef_0039 : Fault :=
  { kind := .selfRef,
    srcLaw := "G0380111",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "G0380111",
    targetArt := some "6",
    evidence := .selfCitation { artIdx := 5, artNo := "6" } "prev_para_at_first" }
theorem fault_SelfRef_0039_ok :
    fault_SelfRef_0039.ok law_G0380111 (some law_G0380111) none = true := by
  decide +kernel

def fault_SelfRef_0040 : Fault :=
  { kind := .selfRef,
    srcLaw := "G0380154",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "G0380154",
    targetArt := some "3",
    evidence := .selfCitation { artIdx := 2, artNo := "3" } "prev_para_at_first" }
theorem fault_SelfRef_0040_ok :
    fault_SelfRef_0040.ok law_G0380154 (some law_G0380154) none = true := by
  decide +kernel

def fault_SelfRef_0041 : Fault :=
  { kind := .selfRef,
    srcLaw := "G0380241",
    srcArt := "20",
    srcLoc := some { artIdx := 19, artNo := "20" },
    targetLaw := some "G0380241",
    targetArt := some "20",
    evidence := .selfCitation { artIdx := 19, artNo := "20" } "prev_para_at_first" }
theorem fault_SelfRef_0041_ok :
    fault_SelfRef_0041.ok law_G0380241 (some law_G0380241) none = true := by
  decide +kernel

def fault_SelfRef_0042 : Fault :=
  { kind := .selfRef,
    srcLaw := "G0390070",
    srcArt := "53",
    srcLoc := some { artIdx := 52, artNo := "53" },
    targetLaw := some "G0390070",
    targetArt := some "53",
    evidence := .selfCitation { artIdx := 52, artNo := "53" } "prev_para_at_first" }
theorem fault_SelfRef_0042_ok :
    fault_SelfRef_0042.ok law_G0390070 (some law_G0390070) none = true := by
  decide +kernel

def fault_SelfRef_0043 : Fault :=
  { kind := .selfRef,
    srcLaw := "G0400028",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "G0400028",
    targetArt := some "3",
    evidence := .selfCitation { artIdx := 2, artNo := "3" } "explicit_self_article_citation" }
theorem fault_SelfRef_0043_ok :
    fault_SelfRef_0043.ok law_G0400028 (some law_G0400028) none = true := by
  decide +kernel

def fault_SelfRef_0044 : Fault :=
  { kind := .selfRef,
    srcLaw := "G0400062",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "G0400062",
    targetArt := some "3",
    evidence := .selfCitation { artIdx := 2, artNo := "3" } "explicit_self_article_citation" }
theorem fault_SelfRef_0044_ok :
    fault_SelfRef_0044.ok law_G0400062 (some law_G0400062) none = true := by
  decide +kernel

def fault_SelfRef_0045 : Fault :=
  { kind := .selfRef,
    srcLaw := "H0000194",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "H0000194",
    targetArt := some "5",
    evidence := .selfCitation { artIdx := 4, artNo := "5" } "prev_para_at_first" }
theorem fault_SelfRef_0045_ok :
    fault_SelfRef_0045.ok law_H0000194 (some law_H0000194) none = true := by
  decide +kernel

def fault_SelfRef_0046 : Fault :=
  { kind := .selfRef,
    srcLaw := "I0040045",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "I0040045",
    targetArt := some "3",
    evidence := .selfCitation { artIdx := 2, artNo := "3" } "prev_para_at_first" }
theorem fault_SelfRef_0046_ok :
    fault_SelfRef_0046.ok law_I0040045 (some law_I0040045) none = true := by
  decide +kernel

def fault_SelfRef_0047 : Fault :=
  { kind := .selfRef,
    srcLaw := "J0020060",
    srcArt := "31",
    srcLoc := some { artIdx := 30, artNo := "31" },
    targetLaw := some "J0020060",
    targetArt := some "31",
    evidence := .selfCitation { artIdx := 30, artNo := "31" } "prev_para_at_first" }
theorem fault_SelfRef_0047_ok :
    fault_SelfRef_0047.ok law_J0020060 (some law_J0020060) none = true := by
  decide +kernel

def fault_SelfRef_0048 : Fault :=
  { kind := .selfRef,
    srcLaw := "J0030018",
    srcArt := "756",
    srcLoc := some { artIdx := 755, artNo := "756" },
    targetLaw := some "J0030018",
    targetArt := some "756",
    evidence := .selfCitation { artIdx := 755, artNo := "756" } "prev_para_at_first" }
theorem fault_SelfRef_0048_ok :
    fault_SelfRef_0048.ok law_J0030018 (some law_J0030018) none = true := by
  decide +kernel

def fault_SelfRef_0049 : Fault :=
  { kind := .selfRef,
    srcLaw := "J0030019",
    srcArt := "112",
    srcLoc := some { artIdx := 111, artNo := "112" },
    targetLaw := some "J0030019",
    targetArt := some "112",
    evidence := .selfCitation { artIdx := 111, artNo := "112" } "prev_para_at_first" }
theorem fault_SelfRef_0049_ok :
    fault_SelfRef_0049.ok law_J0030019 (some law_J0030019) none = true := by
  decide +kernel

def fault_SelfRef_0050 : Fault :=
  { kind := .selfRef,
    srcLaw := "J0040053",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "J0040053",
    targetArt := some "3",
    evidence := .selfCitation { artIdx := 2, artNo := "3" } "prev_para_at_first" }
theorem fault_SelfRef_0050_ok :
    fault_SelfRef_0050.ok law_J0040053 (some law_J0040053) none = true := by
  decide +kernel

def fault_SelfRef_0051 : Fault :=
  { kind := .selfRef,
    srcLaw := "J0120023",
    srcArt := "57",
    srcLoc := some { artIdx := 56, artNo := "57" },
    targetLaw := some "J0120023",
    targetArt := some "57",
    evidence := .selfCitation { artIdx := 56, artNo := "57" } "prev_para_at_first" }
theorem fault_SelfRef_0051_ok :
    fault_SelfRef_0051.ok law_J0120023 (some law_J0120023) none = true := by
  decide +kernel

def fault_SelfRef_0052 : Fault :=
  { kind := .selfRef,
    srcLaw := "J0120034",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "J0120034",
    targetArt := some "6",
    evidence := .selfCitation { artIdx := 5, artNo := "6" } "prev_para_at_first" }
theorem fault_SelfRef_0052_ok :
    fault_SelfRef_0052.ok law_J0120034 (some law_J0120034) none = true := by
  decide +kernel

def fault_SelfRef_0053 : Fault :=
  { kind := .selfRef,
    srcLaw := "J0130036",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "J0130036",
    targetArt := some "5",
    evidence := .selfCitation { artIdx := 4, artNo := "5" } "prev_para_at_first" }
theorem fault_SelfRef_0053_ok :
    fault_SelfRef_0053.ok law_J0130036 (some law_J0130036) none = true := by
  decide +kernel

def fault_SelfRef_0054 : Fault :=
  { kind := .selfRef,
    srcLaw := "K0030016",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "K0030016",
    targetArt := some "4",
    evidence := .selfCitation { artIdx := 3, artNo := "4" } "prev_para_at_first" }
theorem fault_SelfRef_0054_ok :
    fault_SelfRef_0054.ok law_K0030016 (some law_K0030016) none = true := by
  decide +kernel

def fault_SelfRef_0055 : Fault :=
  { kind := .selfRef,
    srcLaw := "K0060050",
    srcArt := "16",
    srcLoc := some { artIdx := 22, artNo := "16" },
    targetLaw := some "K0060050",
    targetArt := some "16",
    evidence := .selfCitation { artIdx := 22, artNo := "16" } "prev_para_at_first" }
theorem fault_SelfRef_0055_ok :
    fault_SelfRef_0055.ok law_K0060050 (some law_K0060050) none = true := by
  decide +kernel

def fault_SelfRef_0056 : Fault :=
  { kind := .selfRef,
    srcLaw := "K0060050",
    srcArt := "58",
    srcLoc := some { artIdx := 78, artNo := "58" },
    targetLaw := some "K0060050",
    targetArt := some "58",
    evidence := .selfCitation { artIdx := 78, artNo := "58" } "prev_para_at_first" }
theorem fault_SelfRef_0056_ok :
    fault_SelfRef_0056.ok law_K0060050 (some law_K0060050) none = true := by
  decide +kernel

def fault_SelfRef_0057 : Fault :=
  { kind := .selfRef,
    srcLaw := "K0060116",
    srcArt := "14",
    srcLoc := some { artIdx := 13, artNo := "14" },
    targetLaw := some "K0060116",
    targetArt := some "14",
    evidence := .selfCitation { artIdx := 13, artNo := "14" } "prev_para_at_first" }
theorem fault_SelfRef_0057_ok :
    fault_SelfRef_0057.ok law_K0060116 (some law_K0060116) none = true := by
  decide +kernel

def fault_SelfRef_0058 : Fault :=
  { kind := .selfRef,
    srcLaw := "K0070007",
    srcArt := "30",
    srcLoc := some { artIdx := 29, artNo := "30" },
    targetLaw := some "K0070007",
    targetArt := some "30",
    evidence := .selfCitation { artIdx := 29, artNo := "30" } "prev_para_at_first" }
theorem fault_SelfRef_0058_ok :
    fault_SelfRef_0058.ok law_K0070007 (some law_K0070007) none = true := by
  decide +kernel

def fault_SelfRef_0059 : Fault :=
  { kind := .selfRef,
    srcLaw := "K0070016",
    srcArt := "206",
    srcLoc := some { artIdx := 227, artNo := "206" },
    targetLaw := some "K0070016",
    targetArt := some "206",
    evidence := .selfCitation { artIdx := 227, artNo := "206" } "prev_para_at_first" }
theorem fault_SelfRef_0059_ok :
    fault_SelfRef_0059.ok law_K0070016 (some law_K0070016) none = true := by
  decide +kernel

def fault_SelfRef_0060 : Fault :=
  { kind := .selfRef,
    srcLaw := "K0070016",
    srcArt := "213",
    srcLoc := some { artIdx := 234, artNo := "213" },
    targetLaw := some "K0070016",
    targetArt := some "213",
    evidence := .selfCitation { artIdx := 234, artNo := "213" } "prev_para_at_first" }
theorem fault_SelfRef_0060_ok :
    fault_SelfRef_0060.ok law_K0070016 (some law_K0070016) none = true := by
  decide +kernel

def fault_SelfRef_0061 : Fault :=
  { kind := .selfRef,
    srcLaw := "K0070035",
    srcArt := "20",
    srcLoc := some { artIdx := 21, artNo := "20" },
    targetLaw := some "K0070035",
    targetArt := some "20",
    evidence := .selfCitation { artIdx := 21, artNo := "20" } "prev_para_at_first" }
theorem fault_SelfRef_0061_ok :
    fault_SelfRef_0061.ok law_K0070035 (some law_K0070035) none = true := by
  decide +kernel

def fault_SelfRef_0062 : Fault :=
  { kind := .selfRef,
    srcLaw := "K0070044",
    srcArt := "25",
    srcLoc := some { artIdx := 25, artNo := "25" },
    targetLaw := some "K0070044",
    targetArt := some "25",
    evidence := .selfCitation { artIdx := 25, artNo := "25" } "prev_para_at_first" }
theorem fault_SelfRef_0062_ok :
    fault_SelfRef_0062.ok law_K0070044 (some law_K0070044) none = true := by
  decide +kernel

def fault_SelfRef_0063 : Fault :=
  { kind := .selfRef,
    srcLaw := "K0070044",
    srcArt := "36",
    srcLoc := some { artIdx := 36, artNo := "36" },
    targetLaw := some "K0070044",
    targetArt := some "36",
    evidence := .selfCitation { artIdx := 36, artNo := "36" } "prev_para_at_first" }
theorem fault_SelfRef_0063_ok :
    fault_SelfRef_0063.ok law_K0070044 (some law_K0070044) none = true := by
  decide +kernel

def fault_SelfRef_0064 : Fault :=
  { kind := .selfRef,
    srcLaw := "K0080036",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := some "K0080036",
    targetArt := some "9",
    evidence := .selfCitation { artIdx := 8, artNo := "9" } "prev_para_at_first" }
theorem fault_SelfRef_0064_ok :
    fault_SelfRef_0064.ok law_K0080036 (some law_K0080036) none = true := by
  decide +kernel

def fault_SelfRef_0065 : Fault :=
  { kind := .selfRef,
    srcLaw := "K0080039",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "K0080039",
    targetArt := some "2",
    evidence := .selfCitation { artIdx := 1, artNo := "2" } "prev_para_at_first" }
theorem fault_SelfRef_0065_ok :
    fault_SelfRef_0065.ok law_K0080039 (some law_K0080039) none = true := by
  decide +kernel

def fault_SelfRef_0066 : Fault :=
  { kind := .selfRef,
    srcLaw := "K0090041",
    srcArt := "37-1",
    srcLoc := some { artIdx := 44, artNo := "37-1" },
    targetLaw := some "K0090041",
    targetArt := some "37-1",
    evidence := .selfCitation { artIdx := 44, artNo := "37-1" } "prev_para_at_first" }
theorem fault_SelfRef_0066_ok :
    fault_SelfRef_0066.ok law_K0090041 (some law_K0090041) none = true := by
  decide +kernel

def fault_SelfRef_0067 : Fault :=
  { kind := .selfRef,
    srcLaw := "K0120006",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "K0120006",
    targetArt := some "2",
    evidence := .selfCitation { artIdx := 1, artNo := "2" } "prev_para_at_first" }
theorem fault_SelfRef_0067_ok :
    fault_SelfRef_0067.ok law_K0120006 (some law_K0120006) none = true := by
  decide +kernel

def fault_SelfRef_0068 : Fault :=
  { kind := .selfRef,
    srcLaw := "L0010052",
    srcArt := "17",
    srcLoc := some { artIdx := 16, artNo := "17" },
    targetLaw := some "L0010052",
    targetArt := some "17",
    evidence := .selfCitation { artIdx := 16, artNo := "17" } "explicit_self_article_citation" }
theorem fault_SelfRef_0068_ok :
    fault_SelfRef_0068.ok law_L0010052 (some law_L0010052) none = true := by
  decide +kernel

def fault_SelfRef_0069 : Fault :=
  { kind := .selfRef,
    srcLaw := "L0030073",
    srcArt := "133",
    srcLoc := some { artIdx := 132, artNo := "133" },
    targetLaw := some "L0030073",
    targetArt := some "133",
    evidence := .selfCitation { artIdx := 132, artNo := "133" } "prev_para_at_first" }
theorem fault_SelfRef_0069_ok :
    fault_SelfRef_0069.ok law_L0030073 (some law_L0030073) none = true := by
  decide +kernel

def fault_SelfRef_0070 : Fault :=
  { kind := .selfRef,
    srcLaw := "L0030073",
    srcArt := "81",
    srcLoc := some { artIdx := 80, artNo := "81" },
    targetLaw := some "L0030073",
    targetArt := some "81",
    evidence := .selfCitation { artIdx := 80, artNo := "81" } "prev_para_at_first" }
theorem fault_SelfRef_0070_ok :
    fault_SelfRef_0070.ok law_L0030073 (some law_L0030073) none = true := by
  decide +kernel

def fault_SelfRef_0071 : Fault :=
  { kind := .selfRef,
    srcLaw := "L0030074",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "L0030074",
    targetArt := some "2",
    evidence := .selfCitation { artIdx := 1, artNo := "2" } "prev_para_at_first" }
theorem fault_SelfRef_0071_ok :
    fault_SelfRef_0071.ok law_L0030074 (some law_L0030074) none = true := by
  decide +kernel

def fault_SelfRef_0072 : Fault :=
  { kind := .selfRef,
    srcLaw := "L0040071",
    srcArt := "16",
    srcLoc := some { artIdx := 15, artNo := "16" },
    targetLaw := some "L0040071",
    targetArt := some "16",
    evidence := .selfCitation { artIdx := 15, artNo := "16" } "prev_para_at_first" }
theorem fault_SelfRef_0072_ok :
    fault_SelfRef_0072.ok law_L0040071 (some law_L0040071) none = true := by
  decide +kernel

def fault_SelfRef_0073 : Fault :=
  { kind := .selfRef,
    srcLaw := "M0030098",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "M0030098",
    targetArt := some "4",
    evidence := .selfCitation { artIdx := 3, artNo := "4" } "prev_para_at_first" }
theorem fault_SelfRef_0073_ok :
    fault_SelfRef_0073.ok law_M0030098 (some law_M0030098) none = true := by
  decide +kernel

def fault_SelfRef_0074 : Fault :=
  { kind := .selfRef,
    srcLaw := "M0030098",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "M0030098",
    targetArt := some "4",
    evidence := .selfCitation { artIdx := 3, artNo := "4" } "prev_para_at_first" }
theorem fault_SelfRef_0074_ok :
    fault_SelfRef_0074.ok law_M0030098 (some law_M0030098) none = true := by
  decide +kernel

def fault_SelfRef_0075 : Fault :=
  { kind := .selfRef,
    srcLaw := "M0030098",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "M0030098",
    targetArt := some "4",
    evidence := .selfCitation { artIdx := 3, artNo := "4" } "prev_para_at_first" }
theorem fault_SelfRef_0075_ok :
    fault_SelfRef_0075.ok law_M0030098 (some law_M0030098) none = true := by
  decide +kernel

def fault_SelfRef_0076 : Fault :=
  { kind := .selfRef,
    srcLaw := "M0130018",
    srcArt := "140",
    srcLoc := some { artIdx := 140, artNo := "140" },
    targetLaw := some "M0130018",
    targetArt := some "140",
    evidence := .selfCitation { artIdx := 140, artNo := "140" } "prev_para_at_first" }
theorem fault_SelfRef_0076_ok :
    fault_SelfRef_0076.ok law_M0130018 (some law_M0130018) none = true := by
  decide +kernel

def fault_SelfRef_0077 : Fault :=
  { kind := .selfRef,
    srcLaw := "N0010012",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "N0010012",
    targetArt := some "4",
    evidence := .selfCitation { artIdx := 3, artNo := "4" } "prev_para_at_first" }
theorem fault_SelfRef_0077_ok :
    fault_SelfRef_0077.ok law_N0010012 (some law_N0010012) none = true := by
  decide +kernel

def fault_SelfRef_0078 : Fault :=
  { kind := .selfRef,
    srcLaw := "N0030027",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "N0030027",
    targetArt := some "6",
    evidence := .selfCitation { artIdx := 5, artNo := "6" } "prev_para_at_first" }
theorem fault_SelfRef_0078_ok :
    fault_SelfRef_0078.ok law_N0030027 (some law_N0030027) none = true := by
  decide +kernel

def fault_SelfRef_0079 : Fault :=
  { kind := .selfRef,
    srcLaw := "N0060007",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "N0060007",
    targetArt := some "3",
    evidence := .selfCitation { artIdx := 2, artNo := "3" } "prev_para_at_first" }
theorem fault_SelfRef_0079_ok :
    fault_SelfRef_0079.ok law_N0060007 (some law_N0060007) none = true := by
  decide +kernel

def fault_SelfRef_0080 : Fault :=
  { kind := .selfRef,
    srcLaw := "N0060009",
    srcArt := "318",
    srcLoc := some { artIdx := 365, artNo := "318" },
    targetLaw := some "N0060009",
    targetArt := some "318",
    evidence := .selfCitation { artIdx := 365, artNo := "318" } "prev_para_at_first" }
theorem fault_SelfRef_0080_ok :
    fault_SelfRef_0080.ok law_N0060009 (some law_N0060009) none = true := by
  decide +kernel

def fault_SelfRef_0081 : Fault :=
  { kind := .selfRef,
    srcLaw := "N0060014",
    srcArt := "60-1",
    srcLoc := some { artIdx := 66, artNo := "60-1" },
    targetLaw := some "N0060014",
    targetArt := some "60-1",
    evidence := .selfCitation { artIdx := 66, artNo := "60-1" } "prev_para_at_first" }
theorem fault_SelfRef_0081_ok :
    fault_SelfRef_0081.ok law_N0060014 (some law_N0060014) none = true := by
  decide +kernel

def fault_SelfRef_0082 : Fault :=
  { kind := .selfRef,
    srcLaw := "N0060026",
    srcArt := "25",
    srcLoc := some { artIdx := 25, artNo := "25" },
    targetLaw := some "N0060026",
    targetArt := some "25",
    evidence := .selfCitation { artIdx := 25, artNo := "25" } "prev_para_at_first" }
theorem fault_SelfRef_0082_ok :
    fault_SelfRef_0082.ok law_N0060026 (some law_N0060026) none = true := by
  decide +kernel

def fault_SelfRef_0083 : Fault :=
  { kind := .selfRef,
    srcLaw := "N0060026",
    srcArt := "74",
    srcLoc := some { artIdx := 76, artNo := "74" },
    targetLaw := some "N0060026",
    targetArt := some "74",
    evidence := .selfCitation { artIdx := 76, artNo := "74" } "prev_para_at_first" }
theorem fault_SelfRef_0083_ok :
    fault_SelfRef_0083.ok law_N0060026 (some law_N0060026) none = true := by
  decide +kernel

def fault_SelfRef_0084 : Fault :=
  { kind := .selfRef,
    srcLaw := "N0060026",
    srcArt := "90",
    srcLoc := some { artIdx := 92, artNo := "90" },
    targetLaw := some "N0060026",
    targetArt := some "90",
    evidence := .selfCitation { artIdx := 92, artNo := "90" } "prev_para_at_first" }
theorem fault_SelfRef_0084_ok :
    fault_SelfRef_0084.ok law_N0060026 (some law_N0060026) none = true := by
  decide +kernel

def fault_SelfRef_0085 : Fault :=
  { kind := .selfRef,
    srcLaw := "O0020006",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := some "O0020006",
    targetArt := some "10",
    evidence := .selfCitation { artIdx := 9, artNo := "10" } "prev_para_at_first" }
theorem fault_SelfRef_0085_ok :
    fault_SelfRef_0085.ok law_O0020006 (some law_O0020006) none = true := by
  decide +kernel

def fault_SelfRef_0086 : Fault :=
  { kind := .selfRef,
    srcLaw := "O0060020",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "O0060020",
    targetArt := some "4",
    evidence := .selfCitation { artIdx := 3, artNo := "4" } "prev_para_at_first" }
theorem fault_SelfRef_0086_ok :
    fault_SelfRef_0086.ok law_O0060020 (some law_O0060020) none = true := by
  decide +kernel

def fault_SelfRef_0087 : Fault :=
  { kind := .selfRef,
    srcLaw := "P0050053",
    srcArt := "9",
    srcLoc := some { artIdx := 8, artNo := "9" },
    targetLaw := some "P0050053",
    targetArt := some "9",
    evidence := .selfCitation { artIdx := 8, artNo := "9" } "prev_para_at_first" }
theorem fault_SelfRef_0087_ok :
    fault_SelfRef_0087.ok law_P0050053 (some law_P0050053) none = true := by
  decide +kernel

def fault_SelfRef_0088 : Fault :=
  { kind := .selfRef,
    srcLaw := "S0010015",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "S0010015",
    targetArt := some "3",
    evidence := .selfCitation { artIdx := 2, artNo := "3" } "prev_para_at_first" }
theorem fault_SelfRef_0088_ok :
    fault_SelfRef_0088.ok law_S0010015 (some law_S0010015) none = true := by
  decide +kernel

end TwLaw.Generated.Faults
