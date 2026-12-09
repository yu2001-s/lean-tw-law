import TwLaw.Kernel.Basic
import TwLaw.Kernel.Index
import TwLaw.Kernel.Fault
import TwLaw.Generated.Laws.PrefixP
import TwLaw.Generated.Laws.PrefixQ
import TwLaw.Generated.Laws.PrefixS_0
import TwLaw.Generated.Laws.PrefixS_1

/-! Kernel-proved fault certificates: DanglingArticle_1 (16 faults). -/

namespace TwLaw.Generated.Faults
open TwLaw.Generated.Laws

def fault_DanglingArticle_1_0001 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "P0040009",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "P0040002",
    targetArt := some "39-1",
    evidence := .notInLaw "39-1" }
theorem fault_DanglingArticle_1_0001_ok :
    fault_DanglingArticle_1_0001.ok law_P0040009 (some law_P0040002) (some idx_P0040002) = true := by
  decide +kernel

def fault_DanglingArticle_1_0002 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "P0040009",
    srcArt := "5",
    srcLoc := some { artIdx := 4, artNo := "5" },
    targetLaw := some "P0040002",
    targetArt := some "39-1",
    evidence := .notInLaw "39-1" }
theorem fault_DanglingArticle_1_0002_ok :
    fault_DanglingArticle_1_0002.ok law_P0040009 (some law_P0040002) (some idx_P0040002) = true := by
  decide +kernel

def fault_DanglingArticle_1_0003 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "Q0000002",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "Q0000002",
    targetArt := some "19",
    evidence := .notInLaw "19" }
theorem fault_DanglingArticle_1_0003_ok :
    fault_DanglingArticle_1_0003.ok law_Q0000002 (some law_Q0000002) (some idx_Q0000002) = true := by
  decide +kernel

def fault_DanglingArticle_1_0004 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "Q0000004",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "Q0000004",
    targetArt := some "21",
    evidence := .notInLaw "21" }
theorem fault_DanglingArticle_1_0004_ok :
    fault_DanglingArticle_1_0004.ok law_Q0000004 (some law_Q0000004) (some idx_Q0000004) = true := by
  decide +kernel

def fault_DanglingArticle_1_0005 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "Q0010007",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "Q0010007",
    targetArt := some "15",
    evidence := .notInLaw "15" }
theorem fault_DanglingArticle_1_0005_ok :
    fault_DanglingArticle_1_0005.ok law_Q0010007 (some law_Q0010007) (some idx_Q0010007) = true := by
  decide +kernel

def fault_DanglingArticle_1_0006 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "S0080018",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "S0080018",
    targetArt := some "31",
    evidence := .notInLaw "31" }
theorem fault_DanglingArticle_1_0006_ok :
    fault_DanglingArticle_1_0006.ok law_S0080018 (some law_S0080018) (some idx_S0080018) = true := by
  decide +kernel

def fault_DanglingArticle_1_0007 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "S0080048",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "S0080048",
    targetArt := some "28",
    evidence := .notInLaw "28" }
theorem fault_DanglingArticle_1_0007_ok :
    fault_DanglingArticle_1_0007.ok law_S0080048 (some law_S0080048) (some idx_S0080048) = true := by
  decide +kernel

def fault_DanglingArticle_1_0008 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "S0080049",
    srcArt := "68",
    srcLoc := some { artIdx := 67, artNo := "68" },
    targetLaw := some "S0080049",
    targetArt := some "103",
    evidence := .notInLaw "103" }
theorem fault_DanglingArticle_1_0008_ok :
    fault_DanglingArticle_1_0008.ok law_S0080049 (some law_S0080049) (some idx_S0080049) = true := by
  decide +kernel

def fault_DanglingArticle_1_0009 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "S0080049",
    srcArt := "68",
    srcLoc := some { artIdx := 67, artNo := "68" },
    targetLaw := some "S0080049",
    targetArt := some "104",
    evidence := .notInLaw "104" }
theorem fault_DanglingArticle_1_0009_ok :
    fault_DanglingArticle_1_0009.ok law_S0080049 (some law_S0080049) (some idx_S0080049) = true := by
  decide +kernel

def fault_DanglingArticle_1_0010 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "S0080049",
    srcArt := "70",
    srcLoc := some { artIdx := 69, artNo := "70" },
    targetLaw := some "S0080049",
    targetArt := some "106",
    evidence := .notInLaw "106" }
theorem fault_DanglingArticle_1_0010_ok :
    fault_DanglingArticle_1_0010.ok law_S0080049 (some law_S0080049) (some idx_S0080049) = true := by
  decide +kernel

def fault_DanglingArticle_1_0011 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "S0080051",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "S0080051",
    targetArt := some "29",
    evidence := .notInLaw "29" }
theorem fault_DanglingArticle_1_0011_ok :
    fault_DanglingArticle_1_0011.ok law_S0080051 (some law_S0080051) (some idx_S0080051) = true := by
  decide +kernel

def fault_DanglingArticle_1_0012 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "S0110041",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "S0110041",
    targetArt := some "19",
    evidence := .notInLaw "19" }
theorem fault_DanglingArticle_1_0012_ok :
    fault_DanglingArticle_1_0012.ok law_S0110041 (some law_S0110041) (some idx_S0110041) = true := by
  decide +kernel

def fault_DanglingArticle_1_0013 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "S0110042",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "S0110042",
    targetArt := some "19",
    evidence := .notInLaw "19" }
theorem fault_DanglingArticle_1_0013_ok :
    fault_DanglingArticle_1_0013.ok law_S0110042 (some law_S0110042) (some idx_S0110042) = true := by
  decide +kernel

def fault_DanglingArticle_1_0014 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "S0110043",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "S0110043",
    targetArt := some "18",
    evidence := .notInLaw "18" }
theorem fault_DanglingArticle_1_0014_ok :
    fault_DanglingArticle_1_0014.ok law_S0110043 (some law_S0110043) (some idx_S0110043) = true := by
  decide +kernel

def fault_DanglingArticle_1_0015 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "S0110043",
    srcArt := "10",
    srcLoc := some { artIdx := 9, artNo := "10" },
    targetLaw := some "S0110043",
    targetArt := some "17",
    evidence := .notInLaw "17" }
theorem fault_DanglingArticle_1_0015_ok :
    fault_DanglingArticle_1_0015.ok law_S0110043 (some law_S0110043) (some idx_S0110043) = true := by
  decide +kernel

def fault_DanglingArticle_1_0016 : Fault :=
  { kind := .danglingArticle,
    srcLaw := "S0110043",
    srcArt := "8",
    srcLoc := some { artIdx := 7, artNo := "8" },
    targetLaw := some "S0110043",
    targetArt := some "21",
    evidence := .notInLaw "21" }
theorem fault_DanglingArticle_1_0016_ok :
    fault_DanglingArticle_1_0016.ok law_S0110043 (some law_S0110043) (some idx_S0110043) = true := by
  decide +kernel

end TwLaw.Generated.Faults
