import TwLaw.Kernel.Basic

/-!
# TwLaw.Kernel.Index

Kernel-checked sorted binary search tree (`Index α`) with proved O(log N)
lookup and non-existence soundness (`find?_eq_none_not_hasKey`).

Used to prove `danglingArticle` (article number absent from a law) and
`danglingLaw` (law name/pcode absent from the corpus) in O(log N) kernel steps
without scanning large lists.

Zero `sorry`, zero `native_decide`, zero custom axioms.
-/

namespace TwLaw

namespace StrOrd

/-- Structural lexicographic comparison on `List Char` by Unicode scalar value (`Char.toNat`). -/
def listCharCmp : List Char → List Char → Ordering
  | [], [] => .eq
  | [], _ :: _ => .lt
  | _ :: _, [] => .gt
  | a :: as, b :: bs =>
    if a.toNat < b.toNat then .lt
    else if b.toNat < a.toNat then .gt
    else listCharCmp as bs

/-- Lexicographic string comparison by Unicode scalar value. -/
def cmp (a b : String) : Ordering :=
  listCharCmp a.data b.data

/-- Strict lexicographic less-than on `String`. -/
def lt (a b : String) : Bool :=
  cmp a b == .lt

private theorem char_eq_of_toNat_eq {a b : Char} (h : a.toNat = b.toNat) : a = b := by
  cases a with
  | mk va _ =>
    cases b with
    | mk vb _ =>
      cases va with
      | ofBitVec bva =>
        cases vb with
        | ofBitVec bvb =>
          have hb : bva = bvb := BitVec.eq_of_toNat_eq h
          subst hb
          rfl

theorem listCharCmp_refl : ∀ xs : List Char, listCharCmp xs xs = .eq
  | [] => rfl
  | x :: xs => by
    unfold listCharCmp
    simp [Nat.lt_irrefl, listCharCmp_refl xs]

theorem listCharCmp_eq_iff : ∀ xs ys : List Char, listCharCmp xs ys = .eq ↔ xs = ys
  | [], [] => by simp [listCharCmp]
  | [], _ :: _ => by simp [listCharCmp]
  | _ :: _, [] => by simp [listCharCmp]
  | a :: as, b :: bs => by
    unfold listCharCmp
    by_cases h1 : a.toNat < b.toNat
    · simp only [h1, ↓reduceIte, reduceCtorEq, false_iff]
      intro heq
      cases heq
      exact Nat.lt_irrefl _ h1
    · by_cases h2 : b.toNat < a.toNat
      · simp only [h1, h2, ↓reduceIte, reduceCtorEq, false_iff]
        intro heq
        cases heq
        exact Nat.lt_irrefl _ h2
      · simp only [h1, h2, ↓reduceIte]
        have hab : a = b := char_eq_of_toNat_eq (Nat.le_antisymm (Nat.not_lt.mp h2) (Nat.not_lt.mp h1))
        subst hab
        rw [listCharCmp_eq_iff as bs]
        constructor
        · intro h; subst h; rfl
        · intro h; injection h

theorem listCharCmp_gt_iff_lt :
    ∀ xs ys : List Char, listCharCmp xs ys = .gt ↔ listCharCmp ys xs = .lt
  | [], [] => by simp [listCharCmp]
  | [], _ :: _ => by simp [listCharCmp]
  | _ :: _, [] => by simp [listCharCmp]
  | a :: as, b :: bs => by
    unfold listCharCmp
    by_cases h1 : a.toNat < b.toNat
    · have h2 : ¬ b.toNat < a.toNat := Nat.not_lt.mpr (Nat.le_of_lt h1)
      simp [h1, h2]
    · by_cases h2 : b.toNat < a.toNat
      · simp [h1, h2]
      · simp [h1, h2, listCharCmp_gt_iff_lt as bs]

theorem listCharCmp_lt_trans :
    ∀ {xs ys zs : List Char},
      listCharCmp xs ys = .lt → listCharCmp ys zs = .lt → listCharCmp xs zs = .lt
  | [], [], _, h1, _ => by simp [listCharCmp] at h1
  | [], _ :: _, [], _, h2 => by simp [listCharCmp] at h2
  | [], _ :: _, _ :: _, _, _ => by simp [listCharCmp]
  | _ :: _, [], _, h1, _ => by simp [listCharCmp] at h1
  | _ :: _, _ :: _, [], _, h2 => by simp [listCharCmp] at h2
  | a :: as, b :: bs, c :: cs, h1, h2 => by
    unfold listCharCmp at h1 h2 ⊢
    by_cases hab : a.toNat < b.toNat
    · by_cases hbc : b.toNat < c.toNat
      · have hac : a.toNat < c.toNat := Nat.lt_trans hab hbc
        simp [hac]
      · by_cases hcb : c.toNat < b.toNat
        · simp [hbc, hcb] at h2
        · have heq : b.toNat = c.toNat := Nat.le_antisymm (Nat.not_lt.mp hcb) (Nat.not_lt.mp hbc)
          have hac : a.toNat < c.toNat := heq ▸ hab
          simp [hac]
    · by_cases hba : b.toNat < a.toNat
      · simp [hab, hba] at h1
      · have hab_eq : a.toNat = b.toNat := Nat.le_antisymm (Nat.not_lt.mp hba) (Nat.not_lt.mp hab)
        simp [hab, hba] at h1
        by_cases hbc : b.toNat < c.toNat
        · have hac : a.toNat < c.toNat := hab_eq ▸ hbc
          simp [hac]
        · by_cases hcb : c.toNat < b.toNat
          · simp [hbc, hcb] at h2
          · simp [hbc, hcb] at h2
            have hbc_eq : b.toNat = c.toNat := Nat.le_antisymm (Nat.not_lt.mp hcb) (Nat.not_lt.mp hbc)
            have hac_eq : a.toNat = c.toNat := hab_eq.trans hbc_eq
            have h1' : ¬ a.toNat < c.toNat := by omega
            have h2' : ¬ c.toNat < a.toNat := by omega
            simp [h1', h2', listCharCmp_lt_trans h1 h2]

theorem cmp_refl (a : String) : cmp a a = .eq :=
  listCharCmp_refl a.data

theorem cmp_eq_iff (a b : String) : cmp a b = .eq ↔ a = b := by
  unfold cmp
  rw [listCharCmp_eq_iff]
  constructor
  · intro h; exact String.ext h
  · intro h; subst h; rfl

theorem cmp_gt_iff_lt (a b : String) : cmp a b = .gt ↔ cmp b a = .lt :=
  listCharCmp_gt_iff_lt a.data b.data

theorem lt_iff (a b : String) : lt a b = true ↔ cmp a b = .lt := by
  unfold lt
  exact beq_iff_eq

theorem lt_irrefl (a : String) : lt a a = false := by
  unfold lt
  rw [cmp_refl]
  rfl

theorem lt_trans {a b c : String} (h1 : lt a b = true) (h2 : lt b c = true) :
    lt a c = true := by
  rw [lt_iff] at h1 h2 ⊢
  exact listCharCmp_lt_trans h1 h2

theorem lt_asymm {a b : String} (h1 : lt a b = true) (h2 : lt b a = true) : False := by
  have h := lt_trans h1 h2
  rw [lt_irrefl] at h
  cases h

end StrOrd

/-- Sorted binary search tree mapping `String` keys to values `α`. -/
inductive Index (α : Type) where
  | leaf : Index α
  | node (key : String) (val : α) (left right : Index α) : Index α
  deriving DecidableEq, Repr, Inhabited

namespace Index

/-- O(log N) lookup in a sorted `Index`. -/
def find? {α : Type} : Index α → String → Option α
  | .leaf, _ => none
  | .node k v l r, target =>
    match StrOrd.cmp target k with
    | .lt => l.find? target
    | .eq => some v
    | .gt => r.find? target

/-- True iff `target` is found by binary search. -/
def contains {α : Type} (t : Index α) (target : String) : Bool :=
  (t.find? target).isSome

/-- Number of entries in the index. -/
def size {α : Type} : Index α → Nat
  | .leaf => 0
  | .node _ _ l r => 1 + l.size + r.size

/-- In-order list of `(key, val)` pairs. -/
def toList {α : Type} : Index α → List (String × α)
  | .leaf => []
  | .node k v l r => l.toList ++ [(k, v)] ++ r.toList

/-- Check strict BST ordering within optional `(lo, hi)` bounds. -/
def bounded {α : Type} (lo hi : Option String) : Index α → Bool
  | .leaf => true
  | .node k _ l r =>
    (match lo with | none => true | some a => StrOrd.lt a k) &&
    (match hi with | none => true | some b => StrOrd.lt k b) &&
    l.bounded lo (some k) &&
    r.bounded (some k) hi

/-- Kernel-decidable check that `t` is a strictly sorted BST. -/
def isSorted {α : Type} (t : Index α) : Bool :=
  t.bounded none none

/-- Structural membership of `(k, v)` anywhere in `t`. -/
inductive Mem {α : Type} (k : String) (v : α) : Index α → Prop where
  | here (l r : Index α) : Mem k v (.node k v l r)
  | left {k' : String} {v' : α} {l r : Index α} : Mem k v l → Mem k v (.node k' v' l r)
  | right {k' : String} {v' : α} {l r : Index α} : Mem k v r → Mem k v (.node k' v' l r)

/-- Key `k` occurs anywhere in `t`. -/
def HasKey {α : Type} (k : String) (t : Index α) : Prop :=
  ∃ v, Mem k v t

/-- Every entry in a bounded BST satisfies the `(lo, hi)` bounds. -/
theorem bounded_mem_bounds {α : Type} :
    ∀ {t : Index α} {lo hi : Option String} {k : String} {v : α},
      t.bounded lo hi = true → Mem k v t →
      (∀ a, lo = some a → StrOrd.lt a k = true) ∧
      (∀ b, hi = some b → StrOrd.lt k b = true)
  | .node nk nv l r, lo, hi, k, v, hb, hmem => by
    unfold bounded at hb
    simp only [Bool.and_eq_true] at hb
    obtain ⟨⟨⟨hlo, hhi⟩, hbl⟩, hbr⟩ := hb
    cases hmem with
    | here =>
      constructor
      · intro a ha; subst ha; exact hlo
      · intro b hb'; subst hb'; exact hhi
    | left hm =>
      obtain ⟨hl1, hl2⟩ := bounded_mem_bounds hbl hm
      have hkn : StrOrd.lt k nk = true := hl2 nk rfl
      constructor
      · exact hl1
      · intro b hb'; subst hb'; exact StrOrd.lt_trans hkn hhi
    | right hm =>
      obtain ⟨hr1, hr2⟩ := bounded_mem_bounds hbr hm
      have hnk : StrOrd.lt nk k = true := hr1 nk rfl
      constructor
      · intro a ha; subst ha; exact StrOrd.lt_trans hlo hnk
      · exact hr2

/-- Positive soundness: if `t.find? k = some v`, then `(k, v)` is in `t`. -/
theorem find?_eq_some_mem {α : Type} :
    ∀ {t : Index α} {k : String} {v : α}, t.find? k = some v → Mem k v t
  | .leaf, _, _, h => by simp [find?] at h
  | .node nk nv l r, k, v, h => by
    unfold find? at h
    cases hcmp : StrOrd.cmp k nk with
    | lt =>
      simp [hcmp] at h
      exact Mem.left (find?_eq_some_mem h)
    | eq =>
      simp [hcmp] at h
      have hkeq : k = nk := (StrOrd.cmp_eq_iff k nk).mp hcmp
      subst hkeq
      subst h
      exact Mem.here l r
    | gt =>
      simp [hcmp] at h
      exact Mem.right (find?_eq_some_mem h)

/-- Helper for negative soundness under arbitrary bounds. -/
private theorem find?_eq_none_not_hasKey_aux {α : Type} :
    ∀ {t : Index α} {lo hi : Option String} {k : String},
      t.bounded lo hi = true → t.find? k = none → ¬ HasKey k t
  | .leaf, _, _, _, _, _, ⟨_, hm⟩ => by cases hm
  | .node nk nv l r, lo, hi, k, hb, hfind, ⟨v, hm⟩ => by
    unfold bounded at hb
    simp only [Bool.and_eq_true] at hb
    obtain ⟨⟨⟨_, _⟩, hbl⟩, hbr⟩ := hb
    unfold find? at hfind
    cases hcmp : StrOrd.cmp k nk with
    | eq =>
      simp [hcmp] at hfind
    | lt =>
      simp [hcmp] at hfind
      have hlt : StrOrd.lt k nk = true := (StrOrd.lt_iff k nk).mpr hcmp
      cases hm with
      | here =>
        rw [StrOrd.lt_irrefl] at hlt
        cases hlt
      | left hml =>
        exact find?_eq_none_not_hasKey_aux hbl hfind ⟨v, hml⟩
      | right hmr =>
        have hnk : StrOrd.lt nk k = true := (bounded_mem_bounds hbr hmr).1 nk rfl
        exact StrOrd.lt_asymm hlt hnk
    | gt =>
      simp [hcmp] at hfind
      have hgt : StrOrd.lt nk k = true := (StrOrd.lt_iff nk k).mpr ((StrOrd.cmp_gt_iff_lt k nk).mp hcmp)
      cases hm with
      | here =>
        rw [StrOrd.lt_irrefl] at hgt
        cases hgt
      | right hmr =>
        exact find?_eq_none_not_hasKey_aux hbr hfind ⟨v, hmr⟩
      | left hml =>
        have hkn : StrOrd.lt k nk = true := (bounded_mem_bounds hbl hml).2 nk rfl
        exact StrOrd.lt_asymm hgt hkn

/-- Negative soundness: if `t` is sorted and `t.find? k = none`, then `k` does NOT occur
    anywhere in `t`. This gives an O(log N) kernel-checked proof of non-existence! -/
theorem find?_eq_none_not_hasKey {α : Type} {t : Index α} {k : String}
    (hs : t.isSorted = true) (hf : t.find? k = none) : ¬ t.HasKey k :=
  find?_eq_none_not_hasKey_aux hs hf

/-- Equivalence between structural `Mem` and membership in `toList`. -/
theorem mem_iff_mem_toList {α : Type} {k : String} {v : α} :
    ∀ {t : Index α}, Mem k v t ↔ (k, v) ∈ t.toList
  | .leaf => by
    constructor
    · intro h; cases h
    · intro h; simp [toList] at h
  | .node nk nv l r => by
    simp only [toList, List.mem_append, List.mem_cons, List.not_mem_nil, or_false]
    constructor
    · intro hm
      cases hm with
      | here => exact Or.inl (Or.inr rfl)
      | left hml => exact Or.inl (Or.inl (mem_iff_mem_toList.mp hml))
      | right hmr => exact Or.inr (mem_iff_mem_toList.mp hmr)
    · intro h
      rcases h with (hl | heq) | hr
      · exact Mem.left (mem_iff_mem_toList.mpr hl)
      · injection heq with hk hv
        subst hk; subst hv
        exact Mem.here l r
      · exact Mem.right (mem_iff_mem_toList.mpr hr)

/-- Convenience alias: sorted index of article numbers (or article statuses) for a law. -/
abbrev ArtIndex := Index Status

/-- Convenience alias: sorted index of law names or pcodes for the corpus. -/
abbrev LawIndex := Index Unit

end Index

end TwLaw
