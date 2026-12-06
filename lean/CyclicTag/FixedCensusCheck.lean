import CyclicTag.ProofRecords

namespace CyclicTag.FixedCensusCheck

/-- Stored status; the Lean kernel, not the discovery code, accepts its proof. -/
inductive Claim where
  | halt (time : Nat)
  | nonhalt
  deriving DecidableEq, Repr

def Claim.Holds (p : Program) : Claim → Prop
  | .halt time => HaltsAt p (initial [true]) time
  | .nonhalt => Nonhalting p (initial [true])

def Claim.Within (bound : Nat) : Claim → Prop
  | .halt time => time ≤ bound
  | .nonhalt => True

instance (b : Nat) (c : Claim) : Decidable (c.Within b) := by
  cases c <;> unfold Claim.Within <;> infer_instance

structure Record where
  p : Program
  claim : Claim
  proof : claim.Holds p

def decodedProgram (raw : List Symbol) : Program :=
  (decode (.separator::raw)).2

/-- Exactly the exception list may have no proof. Every other slot must
    name this decoded program and prove its claimed classification. -/
def checkSlot (openPrograms : List Program) (bound : Nat) (raw : List Symbol)
    (slot : Option Record) : Bool :=
  let p := decodedProgram raw
  if p ∈ openPrograms then slot.isNone
  else
    match slot with
    | none => false
    | some row => decide (row.p = p) && decide (row.claim.Within bound)

def Classified (p : Program) (bound : Nat) : Prop :=
  (∃ t ≤ bound, HaltsAt p (initial [true]) t) ∨ Nonhalting p (initial [true])

theorem checkSlot_sound (openPrograms : List Program) (bound : Nat) (raw : List Symbol)
    (slot : Option Record) (hc : checkSlot openPrograms bound raw slot = true)
    (ho : decodedProgram raw ∉ openPrograms) : Classified (decodedProgram raw) bound := by
  simp only [checkSlot,ho,ite_false] at hc
  cases slot with
  | none => simp at hc
  | some row =>
    simp only [Bool.and_eq_true] at hc
    have hp : row.p = decodedProgram raw := of_decide_eq_true hc.1
    have hb : row.claim.Within bound := of_decide_eq_true hc.2
    have hr := row.proof
    rw [hp] at hr
    cases hcr : row.claim with
    | halt t => exact Or.inl ⟨t,by simpa [hcr,Claim.Within] using hb,by simpa [hcr,Claim.Holds] using hr⟩
    | nonhalt => exact Or.inr (by simpa [hcr,Claim.Holds] using hr)

/-- The suffix selects a shard. Only the small array for that shard is
    evaluated; a positive result is linked to the original code by Lean. -/
def checkBlock (openPrograms : List Program) (bound lowWidth : Nat) (suffix : List Symbol)
    (rows : Array (Option Record)) : Bool :=
  (codes lowWidth).all (fun low => checkSlot openPrograms bound (low++suffix) (rows.getD (rank low) none))

theorem checkBlock_sound (openPrograms : List Program) (bound lowWidth : Nat)
    (suffix : List Symbol) (rows : Array (Option Record))
    (ok : checkBlock openPrograms bound lowWidth suffix rows = true)
    (low : List Symbol) (hl : low.length = lowWidth)
    (ho : decodedProgram (low++suffix) ∉ openPrograms) :
    Classified (decodedProgram (low++suffix)) bound :=
  checkSlot_sound _ _ _ _ (List.all_eq_true.mp ok low ((mem_codes_iff _ _).mpr hl)) ho

theorem classified_except_of_blocks (openPrograms : List Program) (bound lowWidth highWidth : Nat)
    (checked : ∀ suffix ∈ codes highWidth, ∃ rows,
      checkBlock openPrograms bound lowWidth suffix rows = true)
    (p : Program) (hp : p ≠ []) (hs : fixedSize p = lowWidth+highWidth+1)
    (ho : p ∉ openPrograms) : Classified p bound := by
  let raw := (ruleCode p).tail
  have he : .separator :: raw = ruleCode p := by
    cases p with
    | nil => contradiction
    | cons h t => rfl
  have hd : decodedProgram raw = p := by
    rw [decodedProgram,he,decode_rules]
  have hl : raw.length = lowWidth+highWidth := by
    have hh := ruleCode_length p
    rw [← he,List.length_cons] at hh
    unfold fixedSize at hs
    omega
  let low := raw.take lowWidth
  let high := raw.drop lowWidth
  have heq : low ++ high = raw := List.take_append_drop _ _
  have hx : low.length = lowWidth := by simp [low,hl]
  have hy : high ∈ codes highWidth := by
    apply (mem_codes_iff _ _).mpr
    simp [high,hl]
  obtain ⟨rows, hrows⟩ := checked high hy
  have h := checkBlock_sound openPrograms bound lowWidth high rows hrows low hx
    (by simpa only [heq,hd] using ho)
  simpa only [heq,hd] using h

/-- A classification of a known case yields the requested halt-time bound. -/
theorem classified_bound {p : Program} {bound n : Nat} (h : Classified p bound)
    (hn : HaltsAt p (initial [true]) n) : n ≤ bound := by
  rcases h with ⟨t, ht, hh⟩ | h
  · exact Nat.le_trans (first_halt_le_of_empty p _ _ _ hh.1 hn) ht
  · exact False.elim (h n hn.1)

end CyclicTag.FixedCensusCheck
