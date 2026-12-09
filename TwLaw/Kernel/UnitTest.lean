import TwLaw.Kernel.Basic
import TwLaw.Kernel.Index
import TwLaw.Kernel.Fault

/-!
# TwLaw.Kernel.UnitTest

Self-contained kernel unit tests verifying `Basic`, `Index`, and `Fault`
using pure `decide` (zero `sorry`, zero `native_decide`, zero custom axioms).
-/

namespace TwLaw.Kernel.UnitTest

/-- Sample statute modeling a fragment of Taiwan Civil Code (民法) for kernel unit tests. -/
def sampleCivilCode : Law :=
  Law.ofArts "B0000001" "民法" .statute .inForce
    [ { no := "1", status := .inForce, subs := [("1", .inForce)] }
    , { no := "184", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] }
    , { no := "184-1", status := .deleted, subs := [] }
    , { no := "227", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] }
    ]

/-- Sample repealed statute for testing `repealedLaw` evidence. -/
def sampleRepealed : Law :=
  Law.ofArts "C0009999" "示範廢止條例" .statute .repealed
    [{ no := "1", status := .inForce, subs := [("1", .inForce)] }]

/-- Sample law with duplicate article number for testing `dupArt`. -/
def sampleDupLaw : Law :=
  Law.ofArts "D0009998" "示範重複條號法" .statute .inForce
    [ { no := "10", status := .inForce, subs := [] }
    , { no := "10", status := .inForce, subs := [] }
    ]

/-- Balanced sorted `ArtIndex` for `sampleCivilCode`.
    Unicode order: `"1" < "184" < "184-1" < "227"`. -/
def sampleCivilIndex : Index.ArtIndex :=
  .node "184" .inForce
    (.node "1" .inForce .leaf .leaf)
    (.node "184-1" .deleted .leaf (.node "227" .inForce .leaf .leaf))

theorem sampleCivilIndex_sorted : sampleCivilIndex.isSorted = true := by
  decide

/-- Positive reference verification: Art. 227 -> Art. 184 Para. 1 (in force). -/
def sampleGoodRef : Ref :=
  { srcLaw := "B0000001"
    srcArt := "227"
    dst := { artIdx := 1, artNo := "184", subIdx := some 0, subPath := some "1" } }

theorem sampleGoodRef_ok : sampleGoodRef.ok sampleCivilCode = true := by
  decide

/-- Derived mathematical soundness theorem: Art. 184 Para. 1 is live in `sampleCivilCode`. -/
theorem sampleGoodRef_live :
    sampleCivilCode.status = .inForce ∧
      ∃ a ∈ sampleCivilCode.arts, a.no = "184" ∧ a.status = .inForce ∧
        (∀ p, sampleGoodRef.dst.subPath = some p → ∃ s ∈ a.subs, s.1 = p ∧ s.2 = .inForce) :=
  Ref.ok_sound sampleCivilCode sampleGoodRef sampleGoodRef_ok

/-- Fault test 1: `danglingArticle` proved via sorted `ArtIndex` (`notInLaw`). -/
def faultDanglingArt : Fault :=
  { kind := .danglingArticle
    srcLaw := "B0000001"
    srcArt := "227"
    srcLoc := some { artIdx := 3, artNo := "227" }
    targetLaw := some "B0000001"
    targetArt := some "999"
    evidence := .notInLaw "999" }

theorem faultDanglingArt_ok :
    faultDanglingArt.ok sampleCivilCode (some sampleCivilCode) (some sampleCivilIndex) = true := by
  decide

theorem faultDanglingArt_sound : ¬ sampleCivilIndex.HasKey "999" :=
  Fault.notInLaw_sound sampleCivilCode (some sampleCivilCode) sampleCivilIndex
    faultDanglingArt "999" sampleCivilIndex_sorted rfl faultDanglingArt_ok

/-- Fault test 2: `refToDeleted` proved via `deletedTarget`. -/
def faultRefDeleted : Fault :=
  { kind := .refToDeleted
    srcLaw := "B0000001"
    srcArt := "227"
    srcLoc := some { artIdx := 3, artNo := "227" }
    targetLaw := some "B0000001"
    targetArt := some "184-1"
    evidence := .deletedTarget { artIdx := 2, artNo := "184-1" } }

theorem faultRefDeleted_ok :
    faultRefDeleted.ok sampleCivilCode (some sampleCivilCode) none = true := by
  decide

/-- Fault test 3: `refToRepealed` proved via `repealedLaw`. -/
def faultRefRepealed : Fault :=
  { kind := .refToRepealed
    srcLaw := "B0000001"
    srcArt := "227"
    srcLoc := some { artIdx := 3, artNo := "227" }
    targetLaw := some "C0009999"
    evidence := .repealedLaw }

theorem faultRefRepealed_ok :
    faultRefRepealed.ok sampleCivilCode (some sampleRepealed) none = true := by
  decide

/-- Fault test 4: `danglingParagraph` proved via `outOfRangeSub`. -/
def faultDanglingPara : Fault :=
  { kind := .danglingParagraph
    srcLaw := "B0000001"
    srcArt := "227"
    srcLoc := some { artIdx := 3, artNo := "227" }
    targetLaw := some "B0000001"
    targetArt := some "184"
    evidence := .outOfRangeSub { artIdx := 1, artNo := "184" } "3" }

theorem faultDanglingPara_ok :
    faultDanglingPara.ok sampleCivilCode (some sampleCivilCode) none = true := by
  decide

/-- Fault test 5: `selfRef` proved via `selfCitation`. -/
def faultSelfRef : Fault :=
  { kind := .selfRef
    srcLaw := "B0000001"
    srcArt := "1"
    srcLoc := some { artIdx := 0, artNo := "1" }
    targetLaw := some "B0000001"
    evidence := .selfCitation { artIdx := 0, artNo := "1" } "prev_art_at_first" }

theorem faultSelfRef_ok :
    faultSelfRef.ok sampleCivilCode (some sampleCivilCode) none = true := by
  decide

/-- Fault test 6: `duplicateNumber` proved via `dupArt`. -/
def faultDupArt : Fault :=
  { kind := .duplicateNumber
    srcLaw := "D0009998"
    srcArt := "10"
    srcLoc := some { artIdx := 0, artNo := "10" }
    evidence := .dupArt 0 1 "10" }

theorem faultDupArt_ok :
    faultDupArt.ok sampleDupLaw none none = true := by
  decide

/-- Fault test 7: `unbalancedParens` proved via kernel `checkBalanced`. -/
def faultUnbalanced : Fault :=
  { kind := .unbalancedParens
    srcLaw := "B0000001"
    srcArt := "184"
    srcLoc := some { artIdx := 1, artNo := "184" }
    evidence := .parensUnbalanced '（' '）' "因故意或過失（不法侵害他人之權利者" }

theorem faultUnbalanced_ok :
    faultUnbalanced.ok sampleCivilCode none none = true := by
  decide

/-- Fault test 8: `outdatedAgency` proved via `recorded`. -/
def faultRecorded : Fault :=
  { kind := .outdatedAgency
    srcLaw := "B0000001"
    srcArt := "1"
    srcLoc := some { artIdx := 0, artNo := "1" }
    evidence := .recorded "defunct agency reference verified in corpus" }

theorem faultRecorded_ok :
    faultRecorded.ok sampleCivilCode none none = true := by
  decide

end TwLaw.Kernel.UnitTest
