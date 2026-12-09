import TwLaw.Kernel.Basic
import TwLaw.Kernel.Index
import TwLaw.Kernel.Fault
import TwLaw.Generated.Laws.PrefixA_1
import TwLaw.Generated.Laws.PrefixA_2
import TwLaw.Generated.Laws.PrefixA_3
import TwLaw.Generated.Laws.PrefixC_0
import TwLaw.Generated.Laws.PrefixD_5
import TwLaw.Generated.Laws.PrefixG_3
import TwLaw.Generated.Laws.PrefixH_1
import TwLaw.Generated.Laws.PrefixH_2
import TwLaw.Generated.Laws.PrefixI_1
import TwLaw.Generated.Laws.PrefixJ_2
import TwLaw.Generated.Laws.PrefixJ_3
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
import TwLaw.Generated.Laws.PrefixQ
import TwLaw.Generated.Laws.PrefixS_0
import TwLaw.Generated.Laws.PrefixS_1
import TwLaw.Generated.Laws.PrefixT

/-! Kernel-proved fault certificates: RefToRepealed_1 (114 faults). -/

namespace TwLaw.Generated.Faults
open TwLaw.Generated.Laws

def fault_RefToRepealed_1_0001 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0010096",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := some "A0030027",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0001_ok :
    fault_RefToRepealed_1_0001.ok law_K0010096 (some law_A0030027) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0002 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0010097",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := some "A0030027",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0002_ok :
    fault_RefToRepealed_1_0002.ok law_K0010097 (some law_A0030027) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0003 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0010098",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := some "A0030027",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0003_ok :
    fault_RefToRepealed_1_0003.ok law_K0010098 (some law_A0030027) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0004 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0020009",
    srcArt := "12",
    srcLoc := some { artIdx := 12, artNo := "12" },
    targetLaw := some "T0020003",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0004_ok :
    fault_RefToRepealed_1_0004.ok law_K0020009 (some law_T0020003) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0005 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0020010",
    srcArt := "14",
    srcLoc := some { artIdx := 13, artNo := "14" },
    targetLaw := some "T0020003",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0005_ok :
    fault_RefToRepealed_1_0005.ok law_K0020010 (some law_T0020003) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0006 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0020068",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "L0050039",
    targetArt := some "9",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0006_ok :
    fault_RefToRepealed_1_0006.ok law_K0020068 (some law_L0050039) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0007 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0020070",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0030343",
    targetArt := some "4",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0007_ok :
    fault_RefToRepealed_1_0007.ok law_K0020070 (some law_A0030343) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0008 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0060014",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "J0100017",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0008_ok :
    fault_RefToRepealed_1_0008.ok law_K0060014 (some law_J0100017) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0009 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0060015",
    srcArt := "13",
    srcLoc := some { artIdx := 12, artNo := "13" },
    targetLaw := some "K0060013",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0009_ok :
    fault_RefToRepealed_1_0009.ok law_K0060015 (some law_K0060013) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0010 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0060029",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "K0060065",
    targetArt := some "2",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0010_ok :
    fault_RefToRepealed_1_0010.ok law_K0060029 (some law_K0060065) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0011 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0060031",
    srcArt := "25",
    srcLoc := some { artIdx := 24, artNo := "25" },
    targetLaw := some "K0060013",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0011_ok :
    fault_RefToRepealed_1_0011.ok law_K0060031 (some law_K0060013) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0012 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0060032",
    srcArt := "25",
    srcLoc := some { artIdx := 24, artNo := "25" },
    targetLaw := some "K0060013",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0012_ok :
    fault_RefToRepealed_1_0012.ok law_K0060032 (some law_K0060013) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0013 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0060038",
    srcArt := "16-1",
    srcLoc := some { artIdx := 19, artNo := "16-1" },
    targetLaw := some "K0060070",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0013_ok :
    fault_RefToRepealed_1_0013.ok law_K0060038 (some law_K0060070) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0014 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0060038",
    srcArt := "28",
    srcLoc := some { artIdx := 34, artNo := "28" },
    targetLaw := some "K0060066",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0014_ok :
    fault_RefToRepealed_1_0014.ok law_K0060038 (some law_K0060066) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0015 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0060038",
    srcArt := "28",
    srcLoc := some { artIdx := 34, artNo := "28" },
    targetLaw := some "K0060070",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0015_ok :
    fault_RefToRepealed_1_0015.ok law_K0060038 (some law_K0060070) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0016 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0060038",
    srcArt := "30",
    srcLoc := some { artIdx := 37, artNo := "30" },
    targetLaw := some "K0060059",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0016_ok :
    fault_RefToRepealed_1_0016.ok law_K0060038 (some law_K0060059) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0017 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0060046",
    srcArt := "42",
    srcLoc := some { artIdx := 43, artNo := "42" },
    targetLaw := some "K0060013",
    targetArt := some "19",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0017_ok :
    fault_RefToRepealed_1_0017.ok law_K0060046 (some law_K0060013) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0018 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0060046",
    srcArt := "42",
    srcLoc := some { artIdx := 43, artNo := "42" },
    targetLaw := some "K0060013",
    targetArt := some "20",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0018_ok :
    fault_RefToRepealed_1_0018.ok law_K0060046 (some law_K0060013) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0019 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0060048",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "K0060013",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0019_ok :
    fault_RefToRepealed_1_0019.ok law_K0060048 (some law_K0060013) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0020 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0060050",
    srcArt := "44",
    srcLoc := some { artIdx := 60, artNo := "44" },
    targetLaw := some "K0060059",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0020_ok :
    fault_RefToRepealed_1_0020.ok law_K0060050 (some law_K0060059) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0021 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0060050",
    srcArt := "56",
    srcLoc := some { artIdx := 76, artNo := "56" },
    targetLaw := some "K0060066",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0021_ok :
    fault_RefToRepealed_1_0021.ok law_K0060050 (some law_K0060066) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0022 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0060050",
    srcArt := "57",
    srcLoc := some { artIdx := 77, artNo := "57" },
    targetLaw := some "K0060065",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0022_ok :
    fault_RefToRepealed_1_0022.ok law_K0060050 (some law_K0060065) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0023 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0060050",
    srcArt := "73",
    srcLoc := some { artIdx := 95, artNo := "73" },
    targetLaw := some "K0060070",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0023_ok :
    fault_RefToRepealed_1_0023.ok law_K0060050 (some law_K0060070) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0024 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0060052",
    srcArt := "21",
    srcLoc := some { artIdx := 21, artNo := "21" },
    targetLaw := some "K0060013",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0024_ok :
    fault_RefToRepealed_1_0024.ok law_K0060052 (some law_K0060013) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0025 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0060061",
    srcArt := "18",
    srcLoc := some { artIdx := 17, artNo := "18" },
    targetLaw := some "K0060013",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0025_ok :
    fault_RefToRepealed_1_0025.ok law_K0060061 (some law_K0060013) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0026 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0060080",
    srcArt := "51",
    srcLoc := some { artIdx := 50, artNo := "51" },
    targetLaw := some "K0060066",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0026_ok :
    fault_RefToRepealed_1_0026.ok law_K0060080 (some law_K0060066) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0027 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0060080",
    srcArt := "61",
    srcLoc := some { artIdx := 61, artNo := "61" },
    targetLaw := some "K0060059",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0027_ok :
    fault_RefToRepealed_1_0027.ok law_K0060080 (some law_K0060059) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0028 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0060080",
    srcArt := "64",
    srcLoc := some { artIdx := 64, artNo := "64" },
    targetLaw := some "K0060065",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0028_ok :
    fault_RefToRepealed_1_0028.ok law_K0060080 (some law_K0060065) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0029 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0060080",
    srcArt := "78",
    srcLoc := some { artIdx := 78, artNo := "78" },
    targetLaw := some "K0060070",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0029_ok :
    fault_RefToRepealed_1_0029.ok law_K0060080 (some law_K0060070) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0030 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0060091",
    srcArt := "54",
    srcLoc := some { artIdx := 66, artNo := "54" },
    targetLaw := some "K0060066",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0030_ok :
    fault_RefToRepealed_1_0030.ok law_K0060091 (some law_K0060066) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0031 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0060091",
    srcArt := "62",
    srcLoc := some { artIdx := 78, artNo := "62" },
    targetLaw := some "K0060059",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0031_ok :
    fault_RefToRepealed_1_0031.ok law_K0060091 (some law_K0060059) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0032 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0060091",
    srcArt := "80",
    srcLoc := some { artIdx := 97, artNo := "80" },
    targetLaw := some "K0060066",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0032_ok :
    fault_RefToRepealed_1_0032.ok law_K0060091 (some law_K0060066) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0033 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0060091",
    srcArt := "80",
    srcLoc := some { artIdx := 97, artNo := "80" },
    targetLaw := some "K0060070",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0033_ok :
    fault_RefToRepealed_1_0033.ok law_K0060091 (some law_K0060070) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0034 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0060091",
    srcArt := "85",
    srcLoc := some { artIdx := 107, artNo := "85" },
    targetLaw := some "K0060081",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0034_ok :
    fault_RefToRepealed_1_0034.ok law_K0060091 (some law_K0060081) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0035 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0060098",
    srcArt := "48",
    srcLoc := some { artIdx := 56, artNo := "48" },
    targetLaw := some "K0060081",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0035_ok :
    fault_RefToRepealed_1_0035.ok law_K0060098 (some law_K0060081) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0036 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0060152",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "L0050039",
    targetArt := some "9",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0036_ok :
    fault_RefToRepealed_1_0036.ok law_K0060152 (some law_L0050039) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0037 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0070016",
    srcArt := "212",
    srcLoc := some { artIdx := 233, artNo := "212" },
    targetLaw := some "K0080007",
    targetArt := some "37",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0037_ok :
    fault_RefToRepealed_1_0037.ok law_K0070016 (some law_K0080007) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0038 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0070016",
    srcArt := "223",
    srcLoc := some { artIdx := 244, artNo := "223" },
    targetLaw := some "K0080007",
    targetArt := some "37",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0038_ok :
    fault_RefToRepealed_1_0038.ok law_K0070016 (some law_K0080007) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0039 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0070016",
    srcArt := "224",
    srcLoc := some { artIdx := 245, artNo := "224" },
    targetLaw := some "K0080007",
    targetArt := some "23",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0039_ok :
    fault_RefToRepealed_1_0039.ok law_K0070016 (some law_K0080007) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0040 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0110023",
    srcArt := "14-1",
    srcLoc := some { artIdx := 14, artNo := "14-1" },
    targetLaw := some "G0380206",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0040_ok :
    fault_RefToRepealed_1_0040.ok law_K0110023 (some law_G0380206) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0041 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "K0110051",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0030343",
    targetArt := some "4",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0041_ok :
    fault_RefToRepealed_1_0041.ok law_K0110051 (some law_A0030343) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0042 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "L0020069",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "L0020016",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0042_ok :
    fault_RefToRepealed_1_0042.ok law_L0020069 (some law_L0020016) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0043 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "L0020161",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "L0020005",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0043_ok :
    fault_RefToRepealed_1_0043.ok law_L0020161 (some law_L0020005) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0044 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "L0020217",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "L0020004",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0044_ok :
    fault_RefToRepealed_1_0044.ok law_L0020217 (some law_L0020004) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0045 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "L0030002",
    srcArt := "31",
    srcLoc := some { artIdx := 32, artNo := "31" },
    targetLaw := some "L0030055",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0045_ok :
    fault_RefToRepealed_1_0045.ok law_L0030002 (some law_L0030055) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0046 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "L0030020",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := some "L0030068",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0046_ok :
    fault_RefToRepealed_1_0046.ok law_L0030020 (some law_L0030068) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0047 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "L0050027",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "S0090001",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0047_ok :
    fault_RefToRepealed_1_0047.ok law_L0050027 (some law_S0090001) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0048 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "L0050043",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "L0050039",
    targetArt := some "9",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0048_ok :
    fault_RefToRepealed_1_0048.ok law_L0050043 (some law_L0050039) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0049 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "L0050043",
    srcArt := "23",
    srcLoc := some { artIdx := 22, artNo := "23" },
    targetLaw := some "L0050039",
    targetArt := some "9",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0049_ok :
    fault_RefToRepealed_1_0049.ok law_L0050043 (some law_L0050039) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0050 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "L0050043",
    srcArt := "25-1",
    srcLoc := some { artIdx := 25, artNo := "25-1" },
    targetLaw := some "L0050039",
    targetArt := some "9",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0050_ok :
    fault_RefToRepealed_1_0050.ok law_L0050043 (some law_L0050039) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0051 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "L0050043",
    srcArt := "25-3",
    srcLoc := some { artIdx := 27, artNo := "25-3" },
    targetLaw := some "L0050039",
    targetArt := some "9",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0051_ok :
    fault_RefToRepealed_1_0051.ok law_L0050043 (some law_L0050039) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0052 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "L0050043",
    srcArt := "26",
    srcLoc := some { artIdx := 30, artNo := "26" },
    targetLaw := some "L0050039",
    targetArt := some "9",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0052_ok :
    fault_RefToRepealed_1_0052.ok law_L0050043 (some law_L0050039) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0053 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "L0050043",
    srcArt := "29-1",
    srcLoc := some { artIdx := 34, artNo := "29-1" },
    targetLaw := some "L0050039",
    targetArt := some "9",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0053_ok :
    fault_RefToRepealed_1_0053.ok law_L0050043 (some law_L0050039) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0054 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "L0050043",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := some "L0050039",
    targetArt := some "9",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0054_ok :
    fault_RefToRepealed_1_0054.ok law_L0050043 (some law_L0050039) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0055 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "M0020036",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "L0050039",
    targetArt := some "9",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0055_ok :
    fault_RefToRepealed_1_0055.ok law_M0020036 (some law_L0050039) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0056 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "M0020038",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0030343",
    targetArt := some "4",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0056_ok :
    fault_RefToRepealed_1_0056.ok law_M0020038 (some law_A0030343) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0057 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "M0030072",
    srcArt := "18",
    srcLoc := some { artIdx := 17, artNo := "18" },
    targetLaw := some "M0060014",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0057_ok :
    fault_RefToRepealed_1_0057.ok law_M0030072 (some law_M0060014) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0058 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "M0050061",
    srcArt := "34",
    srcLoc := some { artIdx := 35, artNo := "34" },
    targetLaw := some "D0080175",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0058_ok :
    fault_RefToRepealed_1_0058.ok law_M0050061 (some law_D0080175) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0059 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "M0070063",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "A0030237",
    targetArt := some "18",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0059_ok :
    fault_RefToRepealed_1_0059.ok law_M0070063 (some law_A0030237) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0060 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "M0070063",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "A0030237",
    targetArt := some "18",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0060_ok :
    fault_RefToRepealed_1_0060.ok law_M0070063 (some law_A0030237) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0061 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "M0070063",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "A0030237",
    targetArt := some "7",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0061_ok :
    fault_RefToRepealed_1_0061.ok law_M0070063 (some law_A0030237) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0062 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "M0090010",
    srcArt := "17",
    srcLoc := some { artIdx := 16, artNo := "17" },
    targetLaw := some "M0020007",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0062_ok :
    fault_RefToRepealed_1_0062.ok law_M0090010 (some law_M0020007) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0063 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "M0100002",
    srcArt := "78",
    srcLoc := some { artIdx := 81, artNo := "78" },
    targetLaw := some "S0090001",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0063_ok :
    fault_RefToRepealed_1_0063.ok law_M0100002 (some law_S0090001) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0064 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "N0020022",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "L0050039",
    targetArt := some "9",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0064_ok :
    fault_RefToRepealed_1_0064.ok law_N0020022 (some law_L0050039) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0065 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "O0020130",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "O0020123",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0065_ok :
    fault_RefToRepealed_1_0065.ok law_O0020130 (some law_O0020123) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0066 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "O0050038",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := some "O0050004",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0066_ok :
    fault_RefToRepealed_1_0066.ok law_O0050038 (some law_O0050004) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0067 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "O0080003",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := some "T0020003",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0067_ok :
    fault_RefToRepealed_1_0067.ok law_O0080003 (some law_T0020003) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0068 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "P0000004",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "P0000001",
    targetArt := some "19",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0068_ok :
    fault_RefToRepealed_1_0068.ok law_P0000004 (some law_P0000001) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0069 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "P0050066",
    srcArt := "13",
    srcLoc := some { artIdx := 12, artNo := "13" },
    targetLaw := some "K0060081",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0069_ok :
    fault_RefToRepealed_1_0069.ok law_P0050066 (some law_K0060081) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0070 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "Q0000004",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := some "I0060001",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0070_ok :
    fault_RefToRepealed_1_0070.ok law_Q0000004 (some law_I0060001) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0071 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "Q0010002",
    srcArt := "31",
    srcLoc := some { artIdx := 30, artNo := "31" },
    targetLaw := some "S0090001",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0071_ok :
    fault_RefToRepealed_1_0071.ok law_Q0010002 (some law_S0090001) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0072 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "Q0010002",
    srcArt := "31",
    srcLoc := some { artIdx := 30, artNo := "31" },
    targetLaw := some "S0080001",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0072_ok :
    fault_RefToRepealed_1_0072.ok law_Q0010002 (some law_S0080001) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0073 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "Q0010002",
    srcArt := "64",
    srcLoc := some { artIdx := 63, artNo := "64" },
    targetLaw := some "Q0020002",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0073_ok :
    fault_RefToRepealed_1_0073.ok law_Q0010002 (some law_Q0020002) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0074 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "Q0040014",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := some "J0040016",
    targetArt := some "10",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0074_ok :
    fault_RefToRepealed_1_0074.ok law_Q0040014 (some law_J0040016) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0075 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "Q0040014",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := some "J0040016",
    targetArt := some "27",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0075_ok :
    fault_RefToRepealed_1_0075.ok law_Q0040014 (some law_J0040016) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0076 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "S0020015",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := some "T0020004",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0076_ok :
    fault_RefToRepealed_1_0076.ok law_S0020015 (some law_T0020004) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0077 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "S0020058",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := some "S0080001",
    targetArt := some "30",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0077_ok :
    fault_RefToRepealed_1_0077.ok law_S0020058 (some law_S0080001) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0078 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "S0030005",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "H0150029",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0078_ok :
    fault_RefToRepealed_1_0078.ok law_S0030005 (some law_H0150029) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0079 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "S0030017",
    srcArt := "6",
    srcLoc := some { artIdx := 5, artNo := "6" },
    targetLaw := some "C0000010",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0079_ok :
    fault_RefToRepealed_1_0079.ok law_S0030017 (some law_C0000010) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0080 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "S0080015",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "K0000053",
    targetArt := some "11",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0080_ok :
    fault_RefToRepealed_1_0080.ok law_S0080015 (some law_K0000053) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0081 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "S0080015",
    srcArt := "16",
    srcLoc := some { artIdx := 15, artNo := "16" },
    targetLaw := some "K0000053",
    targetArt := some "12",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0081_ok :
    fault_RefToRepealed_1_0081.ok law_S0080015 (some law_K0000053) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0082 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "S0080015",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "K0000053",
    targetArt := some "12",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0082_ok :
    fault_RefToRepealed_1_0082.ok law_S0080015 (some law_K0000053) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0083 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "S0080015",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "K0000053",
    targetArt := some "12",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0083_ok :
    fault_RefToRepealed_1_0083.ok law_S0080015 (some law_K0000053) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0084 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "S0080017",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "H0150005",
    targetArt := some "14",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0084_ok :
    fault_RefToRepealed_1_0084.ok law_S0080017 (some law_H0150005) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0085 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "S0080017",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "H0150004",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0085_ok :
    fault_RefToRepealed_1_0085.ok law_S0080017 (some law_H0150004) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0086 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "S0080018",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "S0080001",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0086_ok :
    fault_RefToRepealed_1_0086.ok law_S0080018 (some law_S0080001) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0087 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "S0080018",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "S0090001",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0087_ok :
    fault_RefToRepealed_1_0087.ok law_S0080018 (some law_S0090001) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0088 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "S0080019",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "S0080001",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0088_ok :
    fault_RefToRepealed_1_0088.ok law_S0080019 (some law_S0080001) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0089 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "S0080023",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "S0080001",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0089_ok :
    fault_RefToRepealed_1_0089.ok law_S0080023 (some law_S0080001) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0090 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "S0080023",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "S0090001",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0090_ok :
    fault_RefToRepealed_1_0090.ok law_S0080023 (some law_S0090001) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0091 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "S0080027",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "S0020029",
    targetArt := some "5",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0091_ok :
    fault_RefToRepealed_1_0091.ok law_S0080027 (some law_S0020029) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0092 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "S0080027",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "S0080001",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0092_ok :
    fault_RefToRepealed_1_0092.ok law_S0080027 (some law_S0080001) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0093 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "S0080027",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "S0090001",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0093_ok :
    fault_RefToRepealed_1_0093.ok law_S0080027 (some law_S0090001) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0094 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "S0080031",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "S0020029",
    targetArt := some "5",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0094_ok :
    fault_RefToRepealed_1_0094.ok law_S0080031 (some law_S0020029) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0095 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "S0080031",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "S0080001",
    targetArt := some "15",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0095_ok :
    fault_RefToRepealed_1_0095.ok law_S0080031 (some law_S0080001) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0096 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "S0080031",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "S0080001",
    targetArt := some "9",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0096_ok :
    fault_RefToRepealed_1_0096.ok law_S0080031 (some law_S0080001) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0097 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "S0080031",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "S0080001",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0097_ok :
    fault_RefToRepealed_1_0097.ok law_S0080031 (some law_S0080001) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0098 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "S0080031",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "S0090001",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0098_ok :
    fault_RefToRepealed_1_0098.ok law_S0080031 (some law_S0090001) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0099 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "S0080032",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "S0080001",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0099_ok :
    fault_RefToRepealed_1_0099.ok law_S0080032 (some law_S0080001) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0100 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "S0080032",
    srcArt := "7",
    srcLoc := some { artIdx := 6, artNo := "7" },
    targetLaw := some "S0080001",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0100_ok :
    fault_RefToRepealed_1_0100.ok law_S0080032 (some law_S0080001) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0101 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "S0080035",
    srcArt := "28",
    srcLoc := some { artIdx := 28, artNo := "28" },
    targetLaw := some "S0080001",
    targetArt := some "10",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0101_ok :
    fault_RefToRepealed_1_0101.ok law_S0080035 (some law_S0080001) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0102 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "S0080035",
    srcArt := "28",
    srcLoc := some { artIdx := 28, artNo := "28" },
    targetLaw := some "S0080001",
    targetArt := some "11",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0102_ok :
    fault_RefToRepealed_1_0102.ok law_S0080035 (some law_S0080001) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0103 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "S0080035",
    srcArt := "33",
    srcLoc := some { artIdx := 33, artNo := "33" },
    targetLaw := some "S0080001",
    targetArt := some "30",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0103_ok :
    fault_RefToRepealed_1_0103.ok law_S0080035 (some law_S0080001) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0104 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "S0080035",
    srcArt := "9",
    srcLoc := some { artIdx := 9, artNo := "9" },
    targetLaw := some "S0080001",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0104_ok :
    fault_RefToRepealed_1_0104.ok law_S0080035 (some law_S0080001) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0105 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "S0080042",
    srcArt := "12",
    srcLoc := some { artIdx := 11, artNo := "12" },
    targetLaw := some "T0020003",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0105_ok :
    fault_RefToRepealed_1_0105.ok law_S0080042 (some law_T0020003) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0106 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "S0090003",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "S0090001",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0106_ok :
    fault_RefToRepealed_1_0106.ok law_S0090003 (some law_S0090001) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0107 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "S0110039",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "A0040012",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0107_ok :
    fault_RefToRepealed_1_0107.ok law_S0110039 (some law_A0040012) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0108 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "S0110040",
    srcArt := "14",
    srcLoc := some { artIdx := 13, artNo := "14" },
    targetLaw := some "A0040012",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0108_ok :
    fault_RefToRepealed_1_0108.ok law_S0110040 (some law_A0040012) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0109 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "S0110041",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "S0080001",
    targetArt := some "4",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0109_ok :
    fault_RefToRepealed_1_0109.ok law_S0110041 (some law_S0080001) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0110 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "S0110041",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "H0150004",
    targetArt := some "3",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0110_ok :
    fault_RefToRepealed_1_0110.ok law_S0110041 (some law_H0150004) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0111 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "S0110041",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "S0080001",
    targetArt := some "16",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0111_ok :
    fault_RefToRepealed_1_0111.ok law_S0110041 (some law_S0080001) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0112 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "S0110041",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "H0150004",
    targetArt := some "4-1",
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0112_ok :
    fault_RefToRepealed_1_0112.ok law_S0110041 (some law_H0150004) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0113 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "S0110041",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "H0150004",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0113_ok :
    fault_RefToRepealed_1_0113.ok law_S0110041 (some law_H0150004) none = true := by
  decide +kernel

def fault_RefToRepealed_1_0114 : Fault :=
  { kind := .refToRepealed,
    srcLaw := "S0110041",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "S0080003",
    targetArt := none,
    evidence := .repealedLaw }
theorem fault_RefToRepealed_1_0114_ok :
    fault_RefToRepealed_1_0114.ok law_S0110041 (some law_S0080003) none = true := by
  decide +kernel

end TwLaw.Generated.Faults
