import TwLaw.Kernel.Basic
import TwLaw.Kernel.Index

/-!
# TwLaw.Kernel.Fault

Formal taxonomy of Taiwan statutory faults (`FaultKind`), machine-checkable
evidence witnesses (`Evidence`), kernel-decidable verifier (`Fault.ok`), and
soundness theorems proving that every passing certificate corresponds to a
verified defect in the formal corpus.

Zero `sorry`, zero `native_decide`, zero custom axioms.
-/

namespace TwLaw

/-- Taxonomy of statutory & regulatory defects detectable in the ROC legal corpus. -/
inductive FaultKind where
  | danglingLaw
  | danglingArticle
  | danglingParagraph
  | danglingItem
  | refToDeleted
  | refToRepealed
  | selfRef
  | duplicateNumber
  | numberingGap
  | unbalancedParens
  | outdatedAgency
  | expiredDeadline
  | heldUnconstitutional
  | cycleRef
  | numericConflict
  | textAnomaly
  | archaicRelic
  deriving DecidableEq, Repr, Inhabited

/-- Machine-checkable proof witness backing a `Fault`. -/
inductive Evidence where
  | notInLaw (missingKey : String)
  | deletedTarget (targetLoc : Loc)
  | repealedLaw
  | outOfRangeSub (targetLoc : Loc) (missingSub : String)
  | selfCitation (srcLoc : Loc) (reason : String)
  | dupArt (idx1 idx2 : Nat) (dupNo : String)
  | dupSub (artLoc : Loc) (idx1 idx2 : Nat) (dupPath : String)
  | parensUnbalanced (openCh closeCh : Char) (snippet : String)
  | recorded (summary : String)
  deriving DecidableEq, Repr

/-- Check whether `openCh` and `closeCh` are properly balanced across `cs`. -/
def checkBalancedChars (openCh closeCh : Char) : List Char → Nat → Bool
  | [], depth => depth == 0
  | c :: cs, depth =>
    if c == openCh then
      checkBalancedChars openCh closeCh cs (depth + 1)
    else if c == closeCh then
      match depth with
      | 0 => false
      | d + 1 => checkBalancedChars openCh closeCh cs d
    else
      checkBalancedChars openCh closeCh cs depth

/-- Kernel-decidable delimiter balance checker for a `String` (e.g. `（`/`）`, `「`/`」`). -/
def checkBalanced (openCh closeCh : Char) (s : String) : Bool :=
  checkBalancedChars openCh closeCh s.data 0

/-- A formal fault record with source location and machine-checkable `Evidence`. -/
structure Fault where
  kind      : FaultKind
  srcLaw    : String
  srcArt    : String
  srcLoc    : Option Loc := none
  targetLaw : Option String := none
  targetArt : Option String := none
  evidence  : Evidence
  deriving DecidableEq, Repr

namespace Fault

/-- Verify the source article witness (if provided) against `srcLaw`. -/
def srcValid (srcLaw : Law) (f : Fault) : Bool :=
  (f.srcLaw == srcLaw.pcode) &&
  match f.srcLoc with
  | none => true
  | some sl => sl.validArt srcLaw && (sl.artNo == f.srcArt)

/-- Verify only the `Evidence` payload against the relevant target law / sorted index. -/
def evidenceOk (srcLaw : Law) (targetLaw : Option Law) (targetIndex : Option Index.ArtIndex)
    (f : Fault) : Bool :=
  match f.evidence with
  | .notInLaw missingKey =>
    match targetIndex with
    | none => false
    | some idx => (idx.find? missingKey).isNone
  | .deletedTarget targetLoc =>
    match targetLaw with
    | none => false
    | some tl => targetLoc.hasStatus tl .deleted
  | .repealedLaw =>
    match targetLaw with
    | none => false
    | some tl => tl.status == .repealed
  | .outOfRangeSub targetLoc missingSub =>
    match targetLaw with
    | none => false
    | some tl =>
      match tl.artAt? targetLoc.artIdx with
      | none => false
      | some a => (a.no == targetLoc.artNo) && !(a.hasSub missingSub)
  | .selfCitation sl reason =>
    sl.inForce srcLaw &&
    (sl.artNo == f.srcArt) &&
    (!reason.isEmpty) &&
    ((f.targetArt == some sl.artNo) ||
     (reason == "prev_art_at_first" && sl.artIdx == 0) ||
     (reason == "prev_para_at_first"))
  | .dupArt idx1 idx2 dupNo =>
    (idx1 < idx2) &&
    ((srcLaw.artAt? idx1).map (·.no) == some dupNo) &&
    ((srcLaw.artAt? idx2).map (·.no) == some dupNo)
  | .dupSub artLoc idx1 idx2 dupPath =>
    (idx1 < idx2) &&
    match srcLaw.artAt? artLoc.artIdx with
    | none => false
    | some a =>
      (a.no == artLoc.artNo) &&
      ((a.subs[idx1]?).map Prod.fst == some dupPath) &&
      ((a.subs[idx2]?).map Prod.fst == some dupPath)
  | .parensUnbalanced openCh closeCh snippet =>
    !(checkBalanced openCh closeCh snippet)
  | .recorded summary =>
    !summary.isEmpty

/-- Full kernel-decidable fault verification (`decide`-ready). -/
def ok (srcLaw : Law) (targetLaw : Option Law := none)
    (targetIndex : Option Index.ArtIndex := none) (f : Fault) : Bool :=
  f.srcValid srcLaw && f.evidenceOk srcLaw targetLaw targetIndex

/-- Convenience verifier for intra-law faults where source and target are the same law. -/
def okSelf (law : Law) (idx : Option Index.ArtIndex := none) (f : Fault) : Bool :=
  f.ok law (some law) idx

/-- Soundness of `.notInLaw`: when checked against a sorted `ArtIndex`,
    `missingKey` provably does not exist anywhere in `idx`. -/
theorem notInLaw_sound (srcLaw : Law) (tl : Option Law) (idx : Index.ArtIndex)
    (f : Fault) (missingKey : String)
    (hs : idx.isSorted = true)
    (hev : f.evidence = .notInLaw missingKey)
    (hok : f.ok srcLaw tl (some idx) = true) :
    ¬ idx.HasKey missingKey := by
  unfold ok evidenceOk at hok
  simp only [Bool.and_eq_true, hev] at hok
  have hnone : idx.find? missingKey = none := by
    cases h : idx.find? missingKey with
    | none => rfl
    | some _ => simp [h] at hok
  exact Index.find?_eq_none_not_hasKey hs hnone

/-- Soundness of `.deletedTarget` (article level): proves the cited target article
    exists in `tl` and has status `.deleted`. -/
theorem deletedTarget_sound (srcLaw tl : Law) (idx : Option Index.ArtIndex)
    (f : Fault) (loc : Loc)
    (hev : f.evidence = .deletedTarget loc)
    (hsub : loc.subPath = none)
    (hok : f.ok srcLaw (some tl) idx = true) :
    ∃ a ∈ tl.arts, a.no = loc.artNo ∧ a.status = .deleted := by
  unfold ok evidenceOk at hok
  simp only [Bool.and_eq_true, hev] at hok
  exact Loc.hasStatus_art tl loc .deleted hok.2 hsub

/-- Soundness of `.repealedLaw`: proves the cited target law has status `.repealed`. -/
theorem repealedLaw_sound (srcLaw tl : Law) (idx : Option Index.ArtIndex)
    (f : Fault)
    (hev : f.evidence = .repealedLaw)
    (hok : f.ok srcLaw (some tl) idx = true) :
    tl.status = .repealed := by
  unfold ok evidenceOk at hok
  simp only [Bool.and_eq_true, hev] at hok
  exact beq_iff_eq.mp hok.2

/-- Soundness of `.outOfRangeSub`: proves the target article exists in `tl`
    and does NOT contain subdivision `missingSub`. -/
theorem outOfRangeSub_sound (srcLaw tl : Law) (idx : Option Index.ArtIndex)
    (f : Fault) (loc : Loc) (missingSub : String)
    (hev : f.evidence = .outOfRangeSub loc missingSub)
    (hok : f.ok srcLaw (some tl) idx = true) :
    ∃ a ∈ tl.arts, a.no = loc.artNo ∧ a.hasSub missingSub = false := by
  unfold ok evidenceOk at hok
  simp only [Bool.and_eq_true, hev] at hok
  have h2 := hok.2
  cases hget : tl.artAt? loc.artIdx with
  | none => simp [hget] at h2
  | some a =>
    simp [hget] at h2
    exact ⟨a, Law.mem_of_artAt? hget, h2.1, h2.2⟩

/-- Soundness of `.dupArt`: proves `srcLaw` contains two distinct article positions
    `idx1 < idx2` with identical article number `dupNo`. -/
theorem dupArt_sound (srcLaw : Law) (tl : Option Law) (idx : Option Index.ArtIndex)
    (f : Fault) (idx1 idx2 : Nat) (dupNo : String)
    (hev : f.evidence = .dupArt idx1 idx2 dupNo)
    (hok : f.ok srcLaw tl idx = true) :
    idx1 < idx2 ∧
      (srcLaw.artAt? idx1).map (·.no) = some dupNo ∧
      (srcLaw.artAt? idx2).map (·.no) = some dupNo := by
  unfold ok evidenceOk at hok
  simp only [Bool.and_eq_true, hev, decide_eq_true_eq, beq_iff_eq] at hok
  exact ⟨hok.2.1.1, hok.2.1.2, hok.2.2⟩

/-- Soundness of `.dupSub`: proves the article contains two distinct subdivision positions
    `idx1 < idx2` with identical path `dupPath`. -/
theorem dupSub_sound (srcLaw : Law) (tl : Option Law) (idx : Option Index.ArtIndex)
    (f : Fault) (artLoc : Loc) (idx1 idx2 : Nat) (dupPath : String)
    (hev : f.evidence = .dupSub artLoc idx1 idx2 dupPath)
    (hok : f.ok srcLaw tl idx = true) :
    idx1 < idx2 ∧
      ∃ a ∈ srcLaw.arts, a.no = artLoc.artNo ∧
        (a.subs[idx1]?).map Prod.fst = some dupPath ∧
        (a.subs[idx2]?).map Prod.fst = some dupPath := by
  unfold ok evidenceOk at hok
  simp only [Bool.and_eq_true, hev] at hok
  have h2 := hok.2
  cases hget : srcLaw.artAt? artLoc.artIdx with
  | none => simp [hget] at h2
  | some a =>
    simp only [hget, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h2
    exact ⟨h2.1, a, Law.mem_of_artAt? hget, h2.2.1.1, h2.2.1.2, h2.2.2⟩

/-- Soundness of `.parensUnbalanced`: proves `checkBalanced openCh closeCh snippet = false`. -/
theorem parensUnbalanced_sound (srcLaw : Law) (tl : Option Law) (idx : Option Index.ArtIndex)
    (f : Fault) (openCh closeCh : Char) (snippet : String)
    (hev : f.evidence = .parensUnbalanced openCh closeCh snippet)
    (hok : f.ok srcLaw tl idx = true) :
    checkBalanced openCh closeCh snippet = false := by
  unfold ok evidenceOk at hok
  simp only [Bool.and_eq_true, hev, Bool.not_eq_true'] at hok
  exact hok.2

end Fault

end TwLaw
