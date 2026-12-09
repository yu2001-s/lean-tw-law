/-!
# Gödel's Loophole: Taiwan Edition — Formal Constitutional Mechanics

A strictly mathematical, non-partisan formalization of three structural
deadlock properties in the Constitution of the Republic of China (中華民國憲法),
its Additional Articles (中華民國憲法增修條文, 7th revision, 2005), and the
Constitutional Court Procedure Act (憲法訴訟法, as amended Dec. 2024 / eff. Jan. 2025).

Every theorem in this module is kernel-verified in Lean 4 with zero `sorry`,
zero `native_decide`, and zero custom axioms.

## Sections

1. **Asymmetric Executive–Legislative Deadlock**
   - Additional Articles Art. 3(2)(2) (覆議 / reconsideration & `應即接受`)
   - Additional Articles Art. 3(2)(3) (不信任案 / vote of no confidence)
   - Additional Articles Art. 2(5) (被動解散立法院 / passive dissolution & emergency bar)
   - Proves: `no_unilateral_dissolution`, `asymmetric_deadlock_reachable`,
     `unbounded_override_cycle`, `emergency_blocks_dissolution`, and
     contrastive `active_dissolution_escapes_deadlock`.

2. **Constitutional Court Quorum Paralysis**
   - Additional Articles Art. 5(1)–(2) (15 Justices, President nominates, LY confirms,
     staggered non-renewable 8-year terms)
   - Constitutional Court Procedure Act Art. 30(2)–(4) (fixed floor: ≥ 10 to participate
     in deliberation, ≥ 9 to declare unconstitutional)
   - Proves: `court_invariant_le_max`, `court_paralysis_reachable`,
     `court_paralysis_absorbing`, `unconst_ruling_impossible_in_paralysis`,
     `fixed_quorum_paralysis_iff`, `relative_quorum_prevents_paralysis`,
     and `holdover_eliminates_paralysis`.

3. **Countersignature vs. Promulgation Normative Tension**
   - ROC Constitution Art. 37 (總統依法公布法律，須經行政院院長之副署)
   - ROC Constitution Art. 72 (總統應於收到後十日內公布之)
   - Additional Articles Art. 2(2) (exempts appointment/dismissal & dissolution orders,
     NOT statute promulgation)
   - Proves: `statute_not_exempt_from_countersignature`,
     `promulgation_countersignature_contradiction`, and
     `obligation_forces_countersignature`.

4. **Combined Constitutional Deadlock Without Judicial Arbiter**
   - Couples Parts 1–3 into `ConstitutionalSystem` and proves
     `combined_deadlock_no_judicial_arbiter`.
-/

namespace TwLaw.Constitution

/-! ============================================================================
    PART 1: ASYMMETRIC EXECUTIVE–LEGISLATIVE DEADLOCK
    (中華民國憲法增修條文第2條第5項、第3條第2項第2款、第3款)
    ============================================================================ -/

/-- Constitutional actors in the executive–legislative interaction. -/
inductive Actor where
  | president   -- 總統
  | executive   -- 行政院 (行政院院長)
  | legislative -- 立法院
  deriving DecidableEq, Repr

/-- Lifecycle of a disputed bill / budget / treaty under Add. Art. 3(2)(2). -/
inductive BillStage where
  | idle        -- No pending disputed bill
  | passed      -- Passed by LY, sent to Executive Yuan & President
  | vetoed      -- EY requested reconsideration (覆議) with Presidential approval
  | overridden  -- LY resolved by ≥ 1/2 majority to maintain original resolution (維持原決議)
  deriving DecidableEq, Repr

/-- Dissolution regime parameter for comparative constitutional analysis. -/
inductive DissolutionRule where
  | passiveOnly    -- ROC Add. Art. 2(5): President may dissolve ONLY after LY passes no-confidence
  | activeAllowed  -- Comparative (e.g., French Art. 12): President may dissolve on override deadlock
  deriving DecidableEq, Repr

/-- State of the Executive–Legislative constitutional machine. -/
structure ExecLegState where
  billStage          : BillStage := .idle
  noConfidencePassed : Bool      := false
  dissolved          : Bool      := false
  emergencyActive    : Bool      := false -- 戒嚴或緊急命令生效期間 (Add. Art. 2(5))
  deadlockCycles     : Nat       := 0     -- Completed override cycles without dissolution
  deriving DecidableEq, Repr

/-- Initial peacetime constitutional state. -/
def ExecLegState.init : ExecLegState := {}

/-- Lawful actions available to the three constitutional organs. -/
inductive ExecLegAction where
  | lyPassBill               -- LY passes bill/budget/treaty (Art. 63 / Add. Art. 3(2)(2))
  | eyRequestReconsideration -- EY + President request reconsideration within 10 days (Add. Art. 3(2)(2))
  | lyOverride               -- LY ≥ 1/2 maintains original resolution (Add. Art. 3(2)(2))
  | eyAcceptOverride         -- Premier accepts resolution `應即接受` (Add. Art. 3(2)(2))
  | eyResignVoluntarily      -- Premier resigns; President appoints successor under Add. Art. 3(1)
  | lyPassNoConfidence       -- LY ≥ 1/2 passes vote of no confidence (Add. Art. 3(2)(3))
  | presDissolveLY           -- President dissolves LY (Add. Art. 2(5))
  | toggleEmergency (on : Bool) -- Declaration / lifting of martial law or emergency decree
  deriving DecidableEq, Repr

/-- Which constitutional organ initiates each action. -/
def ExecLegAction.actor : ExecLegAction → Actor
  | .lyPassBill               => .legislative
  | .eyRequestReconsideration => .executive
  | .lyOverride               => .legislative
  | .eyAcceptOverride         => .executive
  | .eyResignVoluntarily      => .executive
  | .lyPassNoConfidence       => .legislative
  | .presDissolveLY           => .president
  | .toggleEmergency _        => .president

/-- Whether a dissolution request is constitutionally permitted under `rule`. -/
def canDissolve (rule : DissolutionRule) (s : ExecLegState) : Bool :=
  !s.dissolved && !s.emergencyActive &&
  match rule with
  | .passiveOnly   => s.noConfidencePassed
  | .activeAllowed => s.noConfidencePassed || (s.billStage == .overridden)

/-- Single-step constitutional transition relation parameterized by `DissolutionRule`. -/
inductive ExecLegStep (rule : DissolutionRule) :
    ExecLegState → ExecLegAction → ExecLegState → Prop where
  | passBill (s : ExecLegState) (hd : s.dissolved = false) (hb : s.billStage = .idle) :
      ExecLegStep rule s .lyPassBill { s with billStage := .passed }
  | requestReconsideration (s : ExecLegState) (hd : s.dissolved = false) (hb : s.billStage = .passed) :
      ExecLegStep rule s .eyRequestReconsideration { s with billStage := .vetoed }
  | overrideReconsideration (s : ExecLegState) (hd : s.dissolved = false) (hb : s.billStage = .vetoed) :
      ExecLegStep rule s .lyOverride { s with billStage := .overridden }
  | acceptOverride (s : ExecLegState) (hd : s.dissolved = false) (hb : s.billStage = .overridden) :
      ExecLegStep rule s .eyAcceptOverride
        { s with billStage := .idle, deadlockCycles := s.deadlockCycles + 1 }
  | resignVoluntarily (s : ExecLegState) (hd : s.dissolved = false) :
      ExecLegStep rule s .eyResignVoluntarily s
  | passNoConfidence (s : ExecLegState) (hd : s.dissolved = false) :
      ExecLegStep rule s .lyPassNoConfidence { s with noConfidencePassed := true }
  | dissolveLY (s : ExecLegState) (hok : canDissolve rule s = true) :
      ExecLegStep rule s .presDissolveLY { s with dissolved := true }
  | setEmergency (s : ExecLegState) (on : Bool) (hd : s.dissolved = false) :
      ExecLegStep rule s (.toggleEmergency on) { s with emergencyActive := on }

/-- Action filter representing a Legislative Yuan that refuses to file a vote of no confidence. -/
def WithoutNoConfidence (a : ExecLegAction) : Prop :=
  a ≠ .lyPassNoConfidence

/-- Reflexive-transitive reachability under an action predicate `P`. -/
inductive ExecLegReach (rule : DissolutionRule) (P : ExecLegAction → Prop) :
    ExecLegState → ExecLegState → Prop where
  | refl (s : ExecLegState) : ExecLegReach rule P s s
  | step {s₁ s₂ s₃ : ExecLegState} {a : ExecLegAction}
      (hP : P a)
      (hstep : ExecLegStep rule s₁ a s₂)
      (hrest : ExecLegReach rule P s₂ s₃) :
      ExecLegReach rule P s₁ s₃

/-- Reachability allowing all lawful actions. -/
abbrev ExecLegReachAll (rule : DissolutionRule) :=
  ExecLegReach rule (fun _ => True)

/-- Transitivity of reachability. -/
theorem ExecLegReach.trans {rule : DissolutionRule} {P : ExecLegAction → Prop}
    {s₁ s₂ s₃ : ExecLegState}
    (h1 : ExecLegReach rule P s₁ s₂)
    (h2 : ExecLegReach rule P s₂ s₃) :
    ExecLegReach rule P s₁ s₃ := by
  induction h1 with
  | refl _ => exact h2
  | step hP hstep _ ih => exact .step hP hstep (ih h2)

/-- Helper: under ROC's `passiveOnly` rule, if `noConfidencePassed = false` and
    `dissolved = false`, no action other than `lyPassNoConfidence` can set either flag to `true`. -/
theorem passive_step_preserves_undissolved
    {s₁ s₂ : ExecLegState} {a : ExecLegAction}
    (hP : WithoutNoConfidence a)
    (hstep : ExecLegStep .passiveOnly s₁ a s₂)
    (hnc : s₁.noConfidencePassed = false)
    (hd : s₁.dissolved = false) :
    s₂.noConfidencePassed = false ∧ s₂.dissolved = false := by
  cases hstep with
  | passBill _ _ => exact ⟨hnc, hd⟩
  | requestReconsideration _ _ => exact ⟨hnc, hd⟩
  | overrideReconsideration _ _ => exact ⟨hnc, hd⟩
  | acceptOverride _ _ => exact ⟨hnc, hd⟩
  | resignVoluntarily _ => exact ⟨hnc, hd⟩
  | passNoConfidence _ => exact absurd rfl hP
  | dissolveLY hok =>
      simp [canDissolve, hnc] at hok
  | setEmergency _ _ => exact ⟨hnc, hd⟩

/-- Generalized invariant: from ANY undissolved state without a passed vote of no
    confidence, no trace excluding `lyPassNoConfidence` can ever reach dissolution. -/
theorem no_unilateral_dissolution_from
    {s₁ s₂ : ExecLegState}
    (hnc : s₁.noConfidencePassed = false)
    (hd : s₁.dissolved = false)
    (hreach : ExecLegReach .passiveOnly WithoutNoConfidence s₁ s₂) :
    s₂.noConfidencePassed = false ∧ s₂.dissolved = false := by
  induction hreach with
  | refl _ => exact ⟨hnc, hd⟩
  | step hP hstep _ ih =>
      have ⟨hnc', hd'⟩ := passive_step_preserves_undissolved hP hstep hnc hd
      exact ih hnc' hd'

/-- **Theorem 1.1 (No Unilateral Dissolution — Add. Art. 2(5) & Art. 3(2)(3))**:
    Under the ROC Constitution (`passiveOnly`), along ANY sequence of lawful actions
    in which the Legislative Yuan does not pass a vote of no confidence, the President
    and Executive Yuan have NO lawful path to dissolve the Legislative Yuan. -/
theorem no_unilateral_dissolution
    {s : ExecLegState}
    (hreach : ExecLegReach .passiveOnly WithoutNoConfidence ExecLegState.init s) :
    s.dissolved = false :=
  (no_unilateral_dissolution_from rfl rfl hreach).2

/-- **Theorem 1.2 (Executive-Only Actions Cannot Escape Deadlock)**:
    Even restricting exclusively to President + Executive actions from an overridden
    deadlock state (where `noConfidencePassed = false`), dissolution remains impossible. -/
theorem no_executive_exit_from_override
    {s₁ s₂ : ExecLegState}
    (hnc : s₁.noConfidencePassed = false)
    (hd : s₁.dissolved = false)
    (hreach : ExecLegReach .passiveOnly (fun a => a.actor ≠ .legislative) s₁ s₂) :
    s₂.dissolved = false := by
  suffices h : s₂.noConfidencePassed = false ∧ s₂.dissolved = false from h.2
  induction hreach with
  | refl _ => exact ⟨hnc, hd⟩
  | step hP hstep _ ih =>
      rename_i a_act _
      have hnotnc : WithoutNoConfidence a_act := by
        intro heq
        subst heq
        exact hP rfl
      have ⟨hnc', hd'⟩ := passive_step_preserves_undissolved hnotnc hstep hnc hd
      exact ih hnc' hd'

/-- **Theorem 1.3 (Asymmetric Deadlock Reachable — Add. Art. 3(2)(2))**:
    Starting from the initial state, a lawful sequence of transitions (without any
    vote of no confidence) reaches an overridden deadlock state where the Premier
    is bound to accept (`應即接受`) while the Legislative Yuan remains undissolved. -/
theorem asymmetric_deadlock_reachable :
    ∃ s : ExecLegState,
      ExecLegReach .passiveOnly WithoutNoConfidence ExecLegState.init s ∧
      s.billStage = .overridden ∧
      s.noConfidencePassed = false ∧
      s.dissolved = false := by
  refine ⟨{ billStage := .overridden }, ?_, rfl, rfl, rfl⟩
  apply ExecLegReach.step (fun h => by cases h)
    (ExecLegStep.passBill ExecLegState.init rfl rfl)
  apply ExecLegReach.step (fun h => by cases h)
    (ExecLegStep.requestReconsideration _ rfl rfl)
  apply ExecLegReach.step (fun h => by cases h)
    (ExecLegStep.overrideReconsideration _ rfl rfl)
  exact ExecLegReach.refl _

/-- One full pass → reconsideration → override → accept cycle increments `deadlockCycles`
    by 1 without ever invoking no-confidence or dissolving the Legislative Yuan. -/
theorem one_override_cycle (k : Nat) :
    ExecLegReach .passiveOnly WithoutNoConfidence
      { billStage := .idle, deadlockCycles := k }
      { billStage := .idle, deadlockCycles := k + 1 } := by
  apply ExecLegReach.step (fun h => by cases h)
    (ExecLegStep.passBill _ rfl rfl)
  apply ExecLegReach.step (fun h => by cases h)
    (ExecLegStep.requestReconsideration _ rfl rfl)
  apply ExecLegReach.step (fun h => by cases h)
    (ExecLegStep.overrideReconsideration _ rfl rfl)
  apply ExecLegReach.step (fun h => by cases h)
    (ExecLegStep.acceptOverride _ rfl rfl)
  exact ExecLegReach.refl _

/-- **Theorem 1.4 (Unbounded Absorbing Override Cycle)**:
    For EVERY `k : Nat`, a hostile LY majority refusing to file no-confidence can
    drive the system through `k` consecutive reconsideration-override cycles while
    keeping `dissolved = false` throughout. -/
theorem unbounded_override_cycle (k : Nat) :
    ExecLegReach .passiveOnly WithoutNoConfidence
      ExecLegState.init
      { billStage := .idle, deadlockCycles := k } := by
  induction k with
  | zero => exact ExecLegReach.refl _
  | succ n ih => exact ExecLegReach.trans ih (one_override_cycle n)

/-- **Theorem 1.5 (Emergency / Martial Law Bar — Add. Art. 2(5) proviso)**:
    Even if a vote of no confidence HAS passed, dissolution is strictly prohibited
    while martial law or an emergency decree is in effect (`emergencyActive = true`). -/
theorem emergency_blocks_dissolution (rule : DissolutionRule) (s : ExecLegState)
    (hem : s.emergencyActive = true) :
    ¬ ∃ s', ExecLegStep rule s .presDissolveLY s' := by
  rintro ⟨s', hstep⟩
  cases hstep with
  | dissolveLY hok =>
      simp [canDissolve, hem] at hok

/-- **Theorem 1.6 (Comparative Contrast — Active Dissolution Escapes Deadlock)**:
    Under an `activeAllowed` regime (e.g., pure parliamentary / French Art. 12),
    the overridden deadlock state admits an immediate 1-step lawful dissolution,
    unlike ROC's `passiveOnly` regime where no such step exists. -/
theorem active_dissolution_escapes_deadlock :
    let deadlocked : ExecLegState := { billStage := .overridden }
    (¬ ∃ s', ExecLegStep .passiveOnly deadlocked .presDissolveLY s') ∧
    (∃ s', ExecLegStep .activeAllowed deadlocked .presDissolveLY s' ∧ s'.dissolved = true) := by
  constructor
  · rintro ⟨s', hstep⟩
    cases hstep with
    | dissolveLY hok => simp [canDissolve] at hok
  · refine ⟨{ billStage := .overridden, dissolved := true }, ?_, rfl⟩
    exact ExecLegStep.dissolveLY _ (by decide)


/-! ============================================================================
    PART 2: CONSTITUTIONAL COURT QUORUM PARALYSIS
    (中華民國憲法增修條文第5條 + 憲法訴訟法第30條 2024/2025修正)
    ============================================================================ -/

/-- Constitutional maximum number of Grand Justices (Add. Art. 5(1): 大法官十五人). -/
def maxJustices : Nat := 15

/-- Quorum parameters governing the Constitutional Court (憲法訴訟法). -/
structure CourtParams where
  participationQuorum : Nat -- Minimum sitting justices required to deliberate (評議)
  unconstQuorum       : Nat -- Minimum votes required to declare a statute unconstitutional
  deriving DecidableEq, Repr

/-- 2024/2025 Amendment parameters (憲法訴訟法第30條第2項: 參與評議 ≥ 10, 違憲宣告 ≥ 9). -/
def roc2025Params : CourtParams :=
  { participationQuorum := 10, unconstQuorum := 9 }

/-- State of the ROC Constitutional Court (憲法法庭). -/
structure CourtState where
  sitting           : Nat -- Currently sitting Grand Justices (≤ 15)
  pendingNominees   : Nat -- Nominees submitted by President awaiting LY consent
  pendingChallenges : Nat -- Disputed statutes awaiting constitutional review on the merits
  deriving DecidableEq, Repr

/-- Full Constitutional Court at full statutory strength (15 justices). -/
def CourtState.full (challenges : Nat := 1) : CourtState :=
  { sitting := maxJustices, pendingNominees := 0, pendingChallenges := challenges }

/-- Whether the Court satisfies the fixed-floor participation quorum to adjudicate merits. -/
def canAdjudicate (p : CourtParams) (s : CourtState) : Bool :=
  decide (s.sitting ≥ p.participationQuorum)

/-- Whether the Court has enough sitting justices to ever declare a statute unconstitutional. -/
def canDeclareUnconstitutional (p : CourtParams) (s : CourtState) : Bool :=
  decide (s.sitting ≥ p.participationQuorum ∧ s.sitting ≥ p.unconstQuorum)

/-- Institutional actions in the Constitutional Court lifecycle. -/
inductive CourtAction where
  | termExpires (k : Nat)   -- Staggered 8-year terms expire (Add. Art. 5(2))
  | presNominate (m : Nat)  -- President nominates `m` candidates (Add. Art. 5(1))
  | lyConfirm (c : Nat)     -- LY confirms `c` pending nominees (Add. Art. 5(1))
  | lyRejectAll             -- LY rejects all pending nominees
  | adjudicateMerits        -- Court deliberates and resolves a constitutional challenge
  | fileChallenge           -- New constitutional challenge filed against a statute
  deriving DecidableEq, Repr

/-- Single-step transition relation for the Constitutional Court under fixed quorum `p`. -/
inductive CourtStep (p : CourtParams) : CourtState → CourtAction → CourtState → Prop where
  | expire (s : CourtState) (k : Nat) (hk : 0 < k) (hle : k ≤ s.sitting) :
      CourtStep p s (.termExpires k) { s with sitting := s.sitting - k }
  | nominate (s : CourtState) (m : Nat) (hm : 0 < m)
      (hcap : s.sitting + s.pendingNominees + m ≤ maxJustices) :
      CourtStep p s (.presNominate m) { s with pendingNominees := s.pendingNominees + m }
  | confirm (s : CourtState) (c : Nat) (hc : c ≤ s.pendingNominees)
      (hcap : s.sitting + c ≤ maxJustices) :
      CourtStep p s (.lyConfirm c) { s with sitting := s.sitting + c, pendingNominees := 0 }
  | rejectAll (s : CourtState) :
      CourtStep p s .lyRejectAll { s with pendingNominees := 0 }
  | adjudicate (s : CourtState) (hq : s.sitting ≥ p.participationQuorum)
      (hch : 0 < s.pendingChallenges) :
      CourtStep p s .adjudicateMerits { s with pendingChallenges := s.pendingChallenges - 1 }
  | file (s : CourtState) :
      CourtStep p s .fileChallenge { s with pendingChallenges := s.pendingChallenges + 1 }

/-- Action filter representing persistent LY refusal to confirm nominees
    (either rejecting all or confirming 0). -/
def NoLYConfirmation : CourtAction → Prop
  | .lyConfirm c => c = 0
  | _            => True

/-- Reachability for the Constitutional Court machine under an action predicate `P`. -/
inductive CourtReach (p : CourtParams) (P : CourtAction → Prop) :
    CourtState → CourtState → Prop where
  | refl (s : CourtState) : CourtReach p P s s
  | step {s₁ s₂ s₃ : CourtState} {a : CourtAction}
      (hP : P a)
      (hstep : CourtStep p s₁ a s₂)
      (hrest : CourtReach p P s₂ s₃) :
      CourtReach p P s₁ s₃

/-- **Theorem 2.1 (Constitutional Ceiling Invariant — Add. Art. 5(1))**:
    No lawful transition ever exceeds `maxJustices = 15` sitting justices. -/
theorem court_invariant_le_max {p : CourtParams} {P : CourtAction → Prop}
    {s₁ s₂ : CourtState}
    (hinit : s₁.sitting ≤ maxJustices)
    (hreach : CourtReach p P s₁ s₂) :
    s₂.sitting ≤ maxJustices := by
  induction hreach with
  | refl _ => exact hinit
  | step _ hstep _ ih =>
      cases hstep with
      | expire k _ _ => exact ih (by dsimp; omega)
      | nominate _ _ _ => exact ih hinit
      | confirm _ _ hcap => exact ih hcap
      | rejectAll => exact ih hinit
      | adjudicate _ _ => exact ih hinit
      | file => exact ih hinit

/-- **Theorem 2.2 (Paralysis State Reachable — Oct. 2024 Vacancy Scenario)**:
    Starting from a full 15-justice Court with a pending statute challenge,
    expiration of 7 staggered terms reduces `sitting` to 8, immediately disabling
    adjudication under the 2025 amendment (`participationQuorum = 10`). -/
theorem court_paralysis_reachable :
    ∃ s : CourtState,
      CourtReach roc2025Params (fun _ => True) (CourtState.full 1) s ∧
      s.sitting = 8 ∧
      canAdjudicate roc2025Params s = false ∧
      canDeclareUnconstitutional roc2025Params s = false := by
  refine ⟨{ sitting := 8, pendingNominees := 0, pendingChallenges := 1 }, ?_, rfl, by decide, by decide⟩
  exact CourtReach.step trivial
    (CourtStep.expire (CourtState.full 1) 7 (by omega) (by decide))
    (CourtReach.refl _)

/-- Helper: under persistent LY non-confirmation, once `sitting < participationQuorum`,
    sitting count is monotonically non-increasing and pending challenges never decrease. -/
theorem paralysis_step_monotone {p : CourtParams} {s₁ s₂ : CourtState} {a : CourtAction}
    (hP : NoLYConfirmation a)
    (hstep : CourtStep p s₁ a s₂)
    (hpar : s₁.sitting < p.participationQuorum) :
    s₂.sitting ≤ s₁.sitting ∧
    s₂.sitting < p.participationQuorum ∧
    s₁.pendingChallenges ≤ s₂.pendingChallenges := by
  cases hstep with
  | expire k _ _ => exact ⟨by dsimp; omega, by dsimp; omega, by dsimp; omega⟩
  | nominate _ _ _ => exact ⟨Nat.le_refl _, hpar, Nat.le_refl _⟩
  | confirm c _ _ =>
      have hc0 : c = 0 := hP
      subst hc0
      exact ⟨by dsimp; omega, by dsimp; omega, Nat.le_refl _⟩
  | rejectAll => exact ⟨Nat.le_refl _, hpar, Nat.le_refl _⟩
  | adjudicate hq _ => exact absurd hq (by omega)
  | file => exact ⟨Nat.le_refl _, hpar, by dsimp; omega⟩

/-- **Theorem 2.3 (Constitutional Court Paralysis is an Absorbing Trap)**:
    Once `s.sitting < p.participationQuorum` (e.g., 8 < 10 under Art. 30(2)),
    if the Legislative Yuan persistently refuses to confirm nominees (`NoLYConfirmation`),
    then for EVERY reachable future state `s'`:
    1. `s'.sitting ≤ s.sitting < p.participationQuorum` (vacancy never heals),
    2. `canAdjudicate p s' = false` (permanent judicial paralysis on the merits),
    3. `s.pendingChallenges ≤ s'.pendingChallenges` (no disputed statute can ever be adjudicated). -/
theorem court_paralysis_absorbing {p : CourtParams} {s s' : CourtState}
    (hpar : s.sitting < p.participationQuorum)
    (hreach : CourtReach p NoLYConfirmation s s') :
    s'.sitting ≤ s.sitting ∧
    canAdjudicate p s' = false ∧
    s.pendingChallenges ≤ s'.pendingChallenges := by
  induction hreach with
  | refl s₀ =>
      refine ⟨Nat.le_refl _, ?_, Nat.le_refl _⟩
      simp [canAdjudicate]
      omega
  | step hP hstep _ ih =>
      have ⟨hmono, hpar2, hch⟩ := paralysis_step_monotone hP hstep hpar
      have ⟨hmono', hcan', hch'⟩ := ih hpar2
      exact ⟨Nat.le_trans hmono' hmono, hcan', Nat.le_trans hch hch'⟩

/-- **Theorem 2.4 (Unconstitutionality Rulings Impossible in Paralysis)**:
    Whenever `s.sitting < p.participationQuorum` (or `< p.unconstQuorum`), the Court
    cannot declare any statute unconstitutional. -/
theorem unconst_ruling_impossible_in_paralysis {p : CourtParams} {s : CourtState}
    (h : s.sitting < p.participationQuorum ∨ s.sitting < p.unconstQuorum) :
    canDeclareUnconstitutional p s = false := by
  simp only [canDeclareUnconstitutional, decide_eq_false_iff_not]
  omega

/-- **Theorem 2.5 (Exact Fixed-Quorum Threshold Characterization)**:
    For any sitting count `n` and fixed participation quorum `Q`, the Court is
    trapped in paralysis iff `Q > n`. In particular, at `n = 8`, the minimal fixed
    quorum reduction restoring adjudication is `Q ≤ 8`; however, EVERY fixed floor
    `Q ≥ 1` remains vulnerable to absorbing paralysis once enough staggered terms expire. -/
theorem fixed_quorum_paralysis_iff (p : CourtParams) (s : CourtState) :
    canAdjudicate p s = false ↔ s.sitting < p.participationQuorum := by
  simp [canAdjudicate]

/-- **Theorem 2.6 (Minimal Parameter Fix A — Relative Quorum / Pre-2025 `現有總額` Rule)**:
    If the participation quorum is defined relative to sitting justices
    (e.g., `⌈2/3 · sitting⌉` as in pre-2025 Art. 30, i.e., `(2 * sitting + 2) / 3`),
    then `relativeQuorum sitting ≤ sitting` for ALL `sitting ≥ 1`. Thus adjudication
    remains mathematically possible for every non-empty Court (including `sitting = 8`). -/
def relativeQuorum (sitting : Nat) : Nat :=
  (2 * sitting + 2) / 3

theorem relative_quorum_prevents_paralysis (n : Nat) (hn : 1 ≤ n) :
    relativeQuorum n ≤ n ∧ 1 ≤ relativeQuorum n := by
  unfold relativeQuorum
  omega

/-- **Minimal Parameter Fix B — Continuity / Holdover Clause (留任條款, cf. Germany BVerfGG § 4(4))**:
    Modify `termExpires` so outgoing justices remain in office until successors are confirmed
    whenever departure would reduce `sitting` below `p.participationQuorum`. -/
inductive HoldoverCourtStep (p : CourtParams) : CourtState → CourtAction → CourtState → Prop where
  | expireGuarded (s : CourtState) (k : Nat) (hk : 0 < k)
      (hguard : p.participationQuorum ≤ s.sitting - k) :
      HoldoverCourtStep p s (.termExpires k) { s with sitting := s.sitting - k }
  | nominate (s : CourtState) (m : Nat) (hm : 0 < m)
      (hcap : s.sitting + s.pendingNominees + m ≤ maxJustices) :
      HoldoverCourtStep p s (.presNominate m) { s with pendingNominees := s.pendingNominees + m }
  | confirm (s : CourtState) (c : Nat) (hc : c ≤ s.pendingNominees)
      (hcap : s.sitting + c ≤ maxJustices) :
      HoldoverCourtStep p s (.lyConfirm c) { s with sitting := s.sitting + c, pendingNominees := 0 }
  | rejectAll (s : CourtState) :
      HoldoverCourtStep p s .lyRejectAll { s with pendingNominees := 0 }
  | adjudicate (s : CourtState) (hq : s.sitting ≥ p.participationQuorum)
      (hch : 0 < s.pendingChallenges) :
      HoldoverCourtStep p s .adjudicateMerits { s with pendingChallenges := s.pendingChallenges - 1 }
  | file (s : CourtState) :
      HoldoverCourtStep p s .fileChallenge { s with pendingChallenges := s.pendingChallenges + 1 }

/-- Reachability under the holdover-guarded Constitutional Court rules. -/
inductive HoldoverCourtReach (p : CourtParams) : CourtState → CourtState → Prop where
  | refl (s : CourtState) : HoldoverCourtReach p s s
  | step {s₁ s₂ s₃ : CourtState} {a : CourtAction}
      (hstep : HoldoverCourtStep p s₁ a s₂)
      (hrest : HoldoverCourtReach p s₂ s₃) :
      HoldoverCourtReach p s₁ s₃

/-- **Theorem 2.7 (Holdover Clause Globally Eliminates Quorum Paralysis)**:
    With a statutory/constitutional holdover guard keeping `sitting ≥ p.participationQuorum`
    (even keeping the strict 2025 threshold `Q = 10` unchanged!), starting from ANY state
    with `sitting ≥ Q` (such as a full 15-justice Court), `canAdjudicate p s' = true` is a
    **global inductive invariant** across ALL possible traces — including total LY
    confirmation refusal! -/
theorem holdover_eliminates_paralysis {p : CourtParams} {s s' : CourtState}
    (hinit : p.participationQuorum ≤ s.sitting)
    (hreach : HoldoverCourtReach p s s') :
    p.participationQuorum ≤ s'.sitting ∧ canAdjudicate p s' = true := by
  induction hreach with
  | refl s₀ =>
      refine ⟨hinit, ?_⟩
      simp [canAdjudicate]
      exact hinit
  | step hstep _ ih =>
      cases hstep with
      | expireGuarded _ _ hguard => exact ih hguard
      | nominate _ _ _ => exact ih hinit
      | confirm _ _ _ => exact ih (by dsimp; omega)
      | rejectAll => exact ih hinit
      | adjudicate _ _ => exact ih hinit
      | file => exact ih hinit

/-- **Theorem 2.8 (CCPA Art. 30 Para. 5–6 Recusal-Floor Arithmetic Paradox)**:
    In the 2025 text of 憲法訴訟法第30條:
    - Para. 5 triggers the recusal exception when recused justices `R` exceed 7
      (`迴避之大法官人數超過七人以上`, strictly `R > 7`, i.e., `R ≥ 8`);
    - Para. 6 bars adjudication whenever unrecused justices `S - R` fall below 7
      (`未迴避之大法官人數低於七人時，不得審理案件`, i.e., `S - R ≥ 7`).
    Combined with the constitutional cap `S ≤ 15` (Add. Art. 5(1)):
    1. Whenever the Court has even **one** vacancy (`S ≤ 14`), the Para. 5–6 recusal
       exception is **mathematically unsatisfiable** (no `R` satisfies both).
    2. Even at full 15-justice strength (`S = 15`), there is **exactly one** integer
       solution: `R = 8` recused and `S - R = 7` unrecused! -/
theorem ccpa_art30_recusal_unsatisfiable_with_any_vacancy
    (S R : Nat) (hvac : S ≤ 14) (hpara5 : R > 7) (hpara6 : S - R ≥ 7) : False := by
  omega

theorem ccpa_art30_recusal_unique_solution_at_15
    (S R : Nat) (hcap : S ≤ maxJustices) (hpara5 : R > 7) (hpara6 : S - R ≥ 7) :
    S = 15 ∧ R = 8 ∧ S - R = 7 := by
  unfold maxJustices at hcap
  omega


/-! ============================================================================
    PART 3: COUNTERSIGNATURE VS. PROMULGATION NORMATIVE TENSION
    (中華民國憲法第37條、第72條、增修條文第2條第2項、第3條第2項第2款)
    ============================================================================ -/

/-- Categories of presidential constitutional acts relevant to Art. 37 & Add. Art. 2(2). -/
inductive PresidentialActKind where
  | statutePromulgation      -- 公布法律 (Art. 37, Art. 72)
  | premierAppointment       -- 任免行政院院長之命令 (Add. Art. 2(2))
  | confirmedOfficialOrder   -- 依憲法經立法院同意任命人員之任免命令 (Add. Art. 2(2))
  | dissolutionOrder         -- 解散立法院之命令 (Add. Art. 2(2))
  deriving DecidableEq, Repr

/-- Exact exemption predicate of Additional Articles Art. 2, Para. 2
    (增修條文第2條第2項: 無須行政院院長之副署，不適用憲法第三十七條之規定). -/
def exemptFromArt37 : PresidentialActKind → Bool
  | .statutePromulgation    => false
  | .premierAppointment     => true
  | .confirmedOfficialOrder => true
  | .dissolutionOrder       => true

/-- **Theorem 3.1 (Statute Promulgation Is NOT Exempt Under Add. Art. 2(2))**:
    Unlike Premier appointment/dismissal, confirmed-official appointment/dismissal,
    and LY dissolution orders, statute promulgation remains strictly subject to
    the Art. 37 countersignature requirement. -/
theorem statute_not_exempt_from_countersignature :
    exemptFromArt37 .statutePromulgation = false := rfl

/-- Observable outcome of the 10-day promulgation window for a statute passed by LY. -/
structure PromulgationOutcome where
  actKind                : PresidentialActKind := .statutePromulgation
  promulgated            : Bool
  within10Days           : Bool
  countersignedByPremier : Bool
  deriving DecidableEq, Repr

/-- **ROC Constitution Art. 37 (憲法第37條)** + **Add. Art. 2(2)**:
    Any non-exempt presidential promulgation requires the Premier's countersignature. -/
def SatisfiesArt37 (o : PromulgationOutcome) : Prop :=
  exemptFromArt37 o.actKind = false →
  o.promulgated = true →
  o.countersignedByPremier = true

/-- **ROC Constitution Art. 72 (憲法第72條)** (after reconsideration is exhausted under
    Add. Art. 3(2)(2)): The President MUST promulgate the statute within 10 days. -/
def SatisfiesArt72 (reconsiderationExhausted : Bool) (o : PromulgationOutcome) : Prop :=
  o.actKind = .statutePromulgation →
  reconsiderationExhausted = true →
  o.promulgated = true ∧ o.within10Days = true

/-- Scenario in which the Premier withholds countersignature on an overridden statute. -/
def PremierRefusesCountersignature (o : PromulgationOutcome) : Prop :=
  o.actKind = .statutePromulgation ∧ o.countersignedByPremier = false

/-- **Theorem 3.2 (Normative Contradiction Between Art. 37 and Art. 72)**:
    Once reconsideration has been overridden/exhausted (`reconsiderationExhausted = true`),
    if the Premier withholds countersignature (`countersignedByPremier = false`),
    there exists NO `PromulgationOutcome` satisfying both Art. 37 and Art. 72!
    - If the President promulgates without countersignature → violates Art. 37.
    - If the President refrains from promulgating → violates Art. 72 (10-day duty). -/
theorem promulgation_countersignature_contradiction :
    ¬ ∃ o : PromulgationOutcome,
        SatisfiesArt37 o ∧
        SatisfiesArt72 true o ∧
        PremierRefusesCountersignature o := by
  rintro ⟨o, h37, h72, ⟨hkind, hrefuse⟩⟩
  have ⟨hprom, _⟩ := h72 hkind rfl
  have hnotex : exemptFromArt37 o.actKind = false := by
    rw [hkind]
    rfl
  have hcs : o.countersignedByPremier = true := h37 hnotex hprom
  rw [hrefuse] at hcs
  cases hcs

/-- **Theorem 3.3 (Joint Compliance Forces Countersignature)**:
    Conversely, for any statute whose reconsideration has been overridden,
    joint satisfaction of Art. 37 and Art. 72 mathematically entails that the
    Premier MUST countersign (`o.countersignedByPremier = true`). -/
theorem obligation_forces_countersignature (o : PromulgationOutcome)
    (hkind : o.actKind = .statutePromulgation)
    (h37 : SatisfiesArt37 o)
    (h72 : SatisfiesArt72 true o) :
    o.countersignedByPremier = true := by
  have ⟨hprom, _⟩ := h72 hkind rfl
  have hnotex : exemptFromArt37 o.actKind = false := by
    rw [hkind]
    rfl
  exact h37 hnotex hprom


/-! ============================================================================
    PART 4: COMBINED CONSTITUTIONAL DEADLOCK WITHOUT JUDICIAL ARBITER
    (Coupling Add. Art. 2(5), 3(2), 5, Const. Art. 37 & 72, CCPA Art. 30)
    ============================================================================ -/

/-- Joint state coupling the Executive–Legislative branch and the Constitutional Court. -/
structure ConstitutionalSystem where
  execLeg : ExecLegState
  court   : CourtState
  deriving DecidableEq, Repr

/-- **Theorem 4.1 (Combined Constitutional Deadlock Without Judicial Arbiter —
    "Gödel's Loophole: Taiwan Edition")**:
    Starting from normal peacetime institutions (initial Executive–Legislative state +
    full 15-justice Constitutional Court), there exists a lawfully reachable joint
    constitutional crisis state `sys` such that:
    1. **Executive–Legislative Deadlock**: A statute has been overridden by LY without
       filing a vote of no confidence, and under `NoLYNoConfidence` the President can
       NEVER unilaterally dissolve LY (`∀ s', ... → s'.dissolved = false`).
    2. **Deontic Promulgation Paradox**: If the Premier withholds countersignature on
       the overridden statute, NO outcome satisfies both Art. 37 and Art. 72.
    3. **Judicial Paralysis**: Under the 2025 fixed floor (`Q = 10`) and persistent
       LY confirmation refusal, the Constitutional Court is trapped in an absorbing
       paralysis state (`∀ c', ... → canAdjudicate roc2025Params c' = false`),
       leaving no judicial arbiter capable of adjudicating the constitutional dispute. -/
theorem combined_deadlock_no_judicial_arbiter :
    ∃ sys : ConstitutionalSystem,
      ExecLegReach .passiveOnly WithoutNoConfidence ExecLegState.init sys.execLeg ∧
      CourtReach roc2025Params (fun _ => True) (CourtState.full 1) sys.court ∧
      sys.execLeg.billStage = .overridden ∧
      (∀ e', ExecLegReach .passiveOnly WithoutNoConfidence sys.execLeg e' →
        e'.dissolved = false) ∧
      (¬ ∃ o : PromulgationOutcome,
        SatisfiesArt37 o ∧ SatisfiesArt72 true o ∧ PremierRefusesCountersignature o) ∧
      (∀ c', CourtReach roc2025Params NoLYConfirmation sys.court c' →
        canAdjudicate roc2025Params c' = false) := by
  obtain ⟨e, heReach, heOver, _, _⟩ := asymmetric_deadlock_reachable
  obtain ⟨c, hcReach, hcSit, _, _⟩ := court_paralysis_reachable
  refine ⟨⟨e, c⟩, heReach, hcReach, heOver, ?_, promulgation_countersignature_contradiction, ?_⟩
  · intro e' he'
    exact no_unilateral_dissolution (ExecLegReach.trans heReach he')
  · intro c' hc'
    have hpar : c.sitting < roc2025Params.participationQuorum := by
      rw [hcSit]
      decide
    exact (court_paralysis_absorbing hpar hc').2.1

end TwLaw.Constitution
