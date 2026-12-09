/-!
# TwLaw.Kernel.Basic

Core formalization of Taiwan (ROC) legal statutes, articles, subdivisions
(`項`/`款`/`目`), O(1)-indexed location witnesses (`Loc`), and cross-reference
certificates (`Ref`) with kernel-checked soundness proofs.

Zero `sorry`, zero `native_decide`, zero custom axioms.
-/

namespace TwLaw

/-- High-level legal hierarchy category from the MOJ National Laws Database. -/
inductive Category where
  | constitution  -- 憲法及增修條文
  | statute       -- 法律 (法、律、條例、通則)
  | order         -- 命令 (規程、規則、細則、辦法、綱要、標準、準則)
  deriving DecidableEq, Repr, Inhabited

/-- Lifecycle status of a law, article, or subdivision. -/
inductive Status where
  | inForce       -- 現行有效
  | deleted       -- （刪除）
  | repealed      -- 廢止
  | reserved      -- 保留
  deriving DecidableEq, Repr, Inhabited

/-- A single article (`條`) within a law, with canonical number (e.g. `"184"`, `"184-1"`)
    and subdivision table (`subs`) mapping paths like `"1"` (第1項), `"1/2"` (第1項第2款),
    `"1/2/1"` (第1項第2款第1目) to their `Status`. -/
structure Art where
  no     : String
  status : Status := .inForce
  subs   : List (String × Status) := []
  deriving DecidableEq, Repr, Inhabited

/-- Block size for two-level indexed article storage (`blocks : List (List Art)`).
    Keeps kernel lookup depth O(N / 64 + 64) so even 1,500-article statutes
    verify well within default recursion depth limits. -/
def blockSize : Nat := 64

/-- A Taiwan law or administrative regulation identified by MOJ `pcode`.
    Articles are stored in blocks of at most `blockSize` (64) articles for fast
    kernel-checked indexed lookup; `Law.arts` exposes the flat `List Art`. -/
structure Law where
  pcode    : String
  name     : String
  category : Category := .statute
  status   : Status := .inForce
  blocks   : List (List Art) := []
  deriving DecidableEq, Repr, Inhabited

/-- Indexed location witness inside a `Law`, enabling fast kernel verification
    that an article (and optional `項/款/目` subdivision) exists and has a given status. -/
structure Loc where
  artIdx  : Nat
  artNo   : String
  subIdx  : Option Nat := none
  subPath : Option String := none
  deriving DecidableEq, Repr, Inhabited

/-- A directed legal cross-reference from `(srcLaw, srcArt)` to `dst` in a target `Law`. -/
structure Ref where
  srcLaw : String
  srcArt : String
  dst    : Loc
  deriving DecidableEq, Repr, Inhabited

namespace Art

/-- True iff the article itself is in force. -/
def isLive (a : Art) : Bool :=
  a.status == .inForce

/-- True iff the article contains a subdivision at `path`. -/
def hasSub (a : Art) (path : String) : Bool :=
  a.subs.any (fun p => p.1 == path)

/-- Look up the status of a subdivision by path. -/
def subStatus? (a : Art) (path : String) : Option Status :=
  (a.subs.find? (fun p => p.1 == path)).map Prod.snd

/-- Indexed lookup of a subdivision entry. -/
def subAt? (a : Art) (idx : Nat) : Option (String × Status) :=
  a.subs[idx]?

end Art

namespace Law

/-- Flat list of all articles in the law. -/
def arts (law : Law) : List Art :=
  law.blocks.flatten

/-- Construct a small law (≤ 64 articles) from a single flat `List Art`. -/
def ofArts (pcode name : String) (category : Category := .statute)
    (status : Status := .inForce) (arts : List Art) : Law :=
  { pcode, name, category, status, blocks := if arts.isEmpty then [] else [arts] }

/-- True iff the law itself is in force. -/
def isLive (law : Law) : Bool :=
  law.status == .inForce

/-- True iff the law contains an article with canonical number `no`. -/
def hasArt (law : Law) (no : String) : Bool :=
  law.arts.any (fun a => a.no == no)

/-- Look up an article by canonical number. -/
def findArt? (law : Law) (no : String) : Option Art :=
  law.arts.find? (fun a => a.no == no)

/-- Two-level indexed article lookup (`O(N / 64 + 64)` in the kernel). -/
def artAt? (law : Law) (idx : Nat) : Option Art :=
  match law.blocks[idx / blockSize]? with
  | none => none
  | some blk => blk[idx % blockSize]?

/-- Soundness of `Law.artAt?`: any article returned by `artAt?` belongs to `law.arts`. -/
theorem mem_of_artAt? {law : Law} {idx : Nat} {a : Art}
    (h : law.artAt? idx = some a) : a ∈ law.arts := by
  unfold artAt? at h
  cases hb : law.blocks[idx / blockSize]? with
  | none => simp [hb] at h
  | some blk =>
    simp only [hb] at h
    exact List.mem_flatten.mpr ⟨blk, List.mem_of_getElem? hb, List.mem_of_getElem? h⟩

end Law

namespace Loc

/-- Check that `loc` points to an existing article in `law` whose canonical number
    matches `loc.artNo`, and if `loc.subPath` is specified, points to that exact
    subdivision entry inside the article. -/
def valid (law : Law) (loc : Loc) : Bool :=
  match law.artAt? loc.artIdx with
  | none => false
  | some a =>
    if a.no == loc.artNo then
      match loc.subPath, loc.subIdx with
      | none, _ => true
      | some p, some si =>
        match a.subs[si]? with
        | none => false
        | some s => s.1 == p
      | some _, none => false
    else
      false

/-- Check that `loc` points to an existing article in `law` (ignoring subdivision). -/
def validArt (law : Law) (loc : Loc) : Bool :=
  match law.artAt? loc.artIdx with
  | none => false
  | some a => a.no == loc.artNo

/-- Check that `law` is in force and `loc` points to a valid, in-force article
    (and in-force subdivision if specified). -/
def inForce (law : Law) (loc : Loc) : Bool :=
  if law.status != .inForce then
    false
  else
    match law.artAt? loc.artIdx with
    | none => false
    | some a =>
      if a.no == loc.artNo && a.status == .inForce then
        match loc.subPath, loc.subIdx with
        | none, _ => true
        | some p, some si =>
          match a.subs[si]? with
          | none => false
          | some s => s.1 == p && s.2 == .inForce
        | some _, none => false
      else
        false

/-- Check that `loc` resolves to an existing article (or subdivision) whose status is `st`. -/
def hasStatus (law : Law) (loc : Loc) (st : Status) : Bool :=
  match law.artAt? loc.artIdx with
  | none => false
  | some a =>
    if a.no == loc.artNo then
      match loc.subPath, loc.subIdx with
      | none, _ => a.status == st
      | some p, some si =>
        match a.subs[si]? with
        | none => false
        | some s => s.1 == p && s.2 == st
      | some _, none => false
    else
      false

private theorem mem_of_getElem?_eq_some {α : Type} :
    ∀ {l : List α} {i : Nat} {a : α}, l[i]? = some a → a ∈ l
  | [], _, _, h => by simp at h
  | x :: _, 0, a, h => by
    simp at h
    subst h
    exact List.Mem.head _
  | _ :: xs, i + 1, a, h => by
    simp at h
    exact List.Mem.tail _ (mem_of_getElem?_eq_some h)

private theorem any_eq_true_of_mem {α : Type} {p : α → Bool} {a : α} :
    ∀ {l : List α}, a ∈ l → p a = true → l.any p = true
  | _ :: _, .head _, h => by simp [h]
  | _ :: _, .tail _ hm, h => by simp [any_eq_true_of_mem hm h]

/-- Soundness of `Loc.validArt`: if `loc.validArt law = true`, then `law.hasArt loc.artNo = true`. -/
theorem validArt_has (law : Law) (loc : Loc) (h : loc.validArt law = true) :
    law.hasArt loc.artNo = true := by
  unfold validArt at h
  cases hget : law.artAt? loc.artIdx with
  | none => simp [hget] at h
  | some a =>
    simp [hget] at h
    have hmem : a ∈ law.arts := Law.mem_of_artAt? hget
    exact any_eq_true_of_mem hmem (by simp [h])

/-- Soundness of `Loc.valid`: if `loc.valid law = true`, then `law.hasArt loc.artNo = true`. -/
theorem valid_has (law : Law) (loc : Loc) (h : loc.valid law = true) :
    law.hasArt loc.artNo = true := by
  unfold valid at h
  cases hget : law.artAt? loc.artIdx with
  | none => simp [hget] at h
  | some a =>
    simp only [hget] at h
    cases hno : (a.no == loc.artNo) with
    | false => simp [hno] at h
    | true =>
      have hmem : a ∈ law.arts := Law.mem_of_artAt? hget
      exact any_eq_true_of_mem hmem hno

/-- Subdivision soundness of `Loc.valid`: if `loc.valid law = true` and `loc.subPath = some p`,
    then the referenced article exists in `law` and contains subdivision `p`. -/
theorem valid_hasSub (law : Law) (loc : Loc) (p : String)
    (h : loc.valid law = true) (hp : loc.subPath = some p) :
    ∃ a ∈ law.arts, a.no = loc.artNo ∧ a.hasSub p = true := by
  unfold valid at h
  cases hget : law.artAt? loc.artIdx with
  | none => simp [hget] at h
  | some a =>
    simp only [hget] at h
    cases hno : (a.no == loc.artNo) with
    | false => simp [hno] at h
    | true =>
      simp only [hno, ↓reduceIte, hp] at h
      cases hsi : loc.subIdx with
      | none => simp [hsi] at h
      | some si =>
        simp only [hsi] at h
        cases hsget : a.subs[si]? with
        | none => simp [hsget] at h
        | some s =>
          simp only [hsget] at h
          have hmemA : a ∈ law.arts := Law.mem_of_artAt? hget
          have hmemS : s ∈ a.subs := mem_of_getElem?_eq_some hsget
          refine ⟨a, hmemA, beq_iff_eq.mp hno, ?_⟩
          exact any_eq_true_of_mem hmemS h

/-- Soundness of `Loc.inForce`: if `loc.inForce law = true`, then the law is in force
    and contains an in-force article matching `loc.artNo` (and if `loc.subPath = some p`,
    that subdivision exists and is also in force). -/
theorem inForce_live (law : Law) (loc : Loc) (h : loc.inForce law = true) :
    law.status = .inForce ∧
      ∃ a ∈ law.arts, a.no = loc.artNo ∧ a.status = .inForce ∧
        (∀ p, loc.subPath = some p → ∃ s ∈ a.subs, s.1 = p ∧ s.2 = .inForce) := by
  unfold inForce at h
  cases hlaw : (law.status == .inForce) with
  | false =>
    have hne : (law.status != .inForce) = true := by simp [bne, hlaw]
    simp [hne] at h
  | true =>
    have hlawEq : law.status = .inForce := beq_iff_eq.mp hlaw
    have hne : (law.status != .inForce) = false := by simp [bne, hlaw]
    simp only [hne, Bool.false_eq_true, ↓reduceIte] at h
    cases hget : law.artAt? loc.artIdx with
    | none => simp [hget] at h
    | some a =>
      simp only [hget] at h
      cases hcond : (a.no == loc.artNo && a.status == .inForce) with
      | false => simp [hcond] at h
      | true =>
        simp only [hcond, ↓reduceIte] at h
        have hpair := (Bool.and_eq_true _ _).mp hcond
        have hno : a.no = loc.artNo := beq_iff_eq.mp hpair.1
        have hast : a.status = .inForce := beq_iff_eq.mp hpair.2
        have hmemA : a ∈ law.arts := Law.mem_of_artAt? hget
        refine ⟨hlawEq, a, hmemA, hno, hast, ?_⟩
        intro p hp
        simp only [hp] at h
        cases hsi : loc.subIdx with
        | none => simp [hsi] at h
        | some si =>
          simp only [hsi] at h
          cases hsget : a.subs[si]? with
          | none => simp [hsget] at h
          | some s =>
            simp only [hsget, Bool.and_eq_true, beq_iff_eq] at h
            exact ⟨s, mem_of_getElem?_eq_some hsget, h.1, h.2⟩

/-- Soundness of `Loc.hasStatus` at article level (when `loc.subPath = none`). -/
theorem hasStatus_art (law : Law) (loc : Loc) (st : Status)
    (h : loc.hasStatus law st = true) (hsub : loc.subPath = none) :
    ∃ a ∈ law.arts, a.no = loc.artNo ∧ a.status = st := by
  unfold hasStatus at h
  cases hget : law.artAt? loc.artIdx with
  | none => simp [hget] at h
  | some a =>
    simp only [hget] at h
    cases hno : (a.no == loc.artNo) with
    | false => simp [hno] at h
    | true =>
      simp only [hno, ↓reduceIte, hsub] at h
      exact ⟨a, Law.mem_of_artAt? hget, beq_iff_eq.mp hno, beq_iff_eq.mp h⟩

end Loc

namespace Ref

/-- Kernel-decidable check that a cross-reference resolves to an existing, in-force
    article (and in-force subdivision, if specified) in `targetLaw`. -/
def ok (targetLaw : Law) (r : Ref) : Bool :=
  r.dst.inForce targetLaw

/-- Check a batch of references all targeting `targetLaw`. -/
def allOk (targetLaw : Law) (rs : List Ref) : Bool :=
  rs.all (ok targetLaw)

/-- Soundness of `Ref.ok`: a passing check guarantees that `targetLaw` is in force
    and contains the cited live article (and live subdivision, if any). -/
theorem ok_sound (targetLaw : Law) (r : Ref) (h : r.ok targetLaw = true) :
    targetLaw.status = .inForce ∧
      ∃ a ∈ targetLaw.arts, a.no = r.dst.artNo ∧ a.status = .inForce ∧
        (∀ p, r.dst.subPath = some p → ∃ s ∈ a.subs, s.1 = p ∧ s.2 = .inForce) :=
  Loc.inForce_live targetLaw r.dst h

/-- Soundness of batch reference verification `Ref.allOk`. -/
theorem allOk_sound (targetLaw : Law) (rs : List Ref) (h : allOk targetLaw rs = true) :
    ∀ r ∈ rs, r.ok targetLaw = true := by
  unfold allOk at h
  exact List.all_eq_true.mp h

end Ref

end TwLaw
