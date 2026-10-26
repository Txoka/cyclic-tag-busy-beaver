import Std

namespace CyclicTag

abbrev Word := List Bool
abbrev Program := List Word

structure State where
  word : Word
  phase : Nat
  deriving DecidableEq, Repr, Inhabited

def step (p : Program) (s : State) : State :=
  match s.word with
  | [] => s
  | b :: w => ⟨w ++ (if b then p[s.phase]?.getD [] else []),
      (s.phase + 1) % p.length⟩

def run (p : Program) : Nat → State → State
  | 0, s => s
  | n + 1, s => step p (run p n s)

@[simp] theorem run_zero (p : Program) (s : State) : run p 0 s = s := rfl
@[simp] theorem run_succ (p : Program) (n : Nat) (s : State) :
    run p (n+1) s = step p (run p n s) := rfl

@[simp] theorem step_empty (p : Program) (i : Nat) : step p ⟨[], i⟩ = ⟨[], i⟩ := rfl

@[simp] theorem run_empty (p : Program) (n i : Nat) : run p n ⟨[], i⟩ = ⟨[], i⟩ := by
  induction n with
  | zero => rfl
  | succ n ih => simp [ih]

theorem run_add (p : Program) (m n : Nat) (s : State) :
    run p (m+n) s = run p n (run p m s) := by
  induction n with
  | zero => simp
  | succ n ih =>
    change step p (run p (m+n) s) = step p (run p n (run p m s))
    exact congrArg (step p) ih

def Nonhalting (p : Program) (s : State) : Prop :=
  ∀ n, (run p n s).word ≠ []

def HaltsAt (p : Program) (s : State) (n : Nat) : Prop :=
  (run p n s).word = [] ∧ ∀ m, m < n → (run p m s).word ≠ []

theorem nonhalting_of_later (p : Program) (s : State) (t : Nat)
    (h : Nonhalting p (run p t s)) : Nonhalting p s := by
  intro n hn
  have hs : run p n s = ⟨[], (run p n s).phase⟩ := by
    cases hns : run p n s with
    | mk w i => simp_all
  have he : (run p (n+t) s).word = [] := by
    rw [run_add, hs, run_empty]
  have hh := h n
  rw [← run_add, Nat.add_comm t n] at hh
  exact hh he

theorem first_halt_le_of_empty (p : Program) (s : State) (t n : Nat)
    (ht : (run p t s).word = []) (hn : HaltsAt p s n) : n ≤ t := by
  apply Nat.le_of_not_gt
  intro h
  exact hn.2 t h ht

theorem nonhalting_not_haltsAt (p : Program) (s : State) (n : Nat)
    (h : Nonhalting p s) : ¬ HaltsAt p s n := by
  intro hh
  exact h n hh.1

def initial (w : Word) : State := ⟨w, 0⟩

def size (p : Program) (w : Word) : Nat :=
  w.length + p.length + (p.map List.length).sum

def fixedSize (p : Program) : Nat := p.length + (p.map List.length).sum

end CyclicTag

namespace CyclicTag

theorem run_cycle_mul (p : Program) (s : State) (period : Nat)
    (h : run p period s = s) (n : Nat) : run p (period*n) s = s := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Nat.mul_succ, run_add, ih, h]

theorem nonhalting_of_cycle (p : Program) (s : State) (period : Nat)
    (hp : 0 < period) (hs : s.word ≠ []) (hc : run p period s = s) :
    Nonhalting p s := by
  intro n hn
  have hle : n ≤ period*n := by
    have hh := Nat.mul_le_mul_right n (Nat.succ_le_of_lt hp)
    simpa using hh
  have he : run p n s = ⟨[], (run p n s).phase⟩ := by
    cases hx : run p n s with
    | mk w i => simp_all
  have hh : (run p (period*n) s).word = [] := by
    have hsub : n+(period*n-n) = period*n := by omega
    rw [← hsub, run_add, he, run_empty]
  rw [run_cycle_mul p s period hc n] at hh
  exact hs hh

end CyclicTag
