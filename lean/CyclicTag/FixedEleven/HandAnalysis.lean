import CyclicTag.PassFactors
import CyclicTag.TwoPassHalt

/-! Whole-pass rules and halting inputs for the two open fixed-size-eleven programs. -/
namespace CyclicTag.FixedEleven.HandAnalysis

/-- The program `11011_1__0`. -/
def first : Program := [[true,true,false,true,true],[true],[],[false]]
/-- The program `110_111_0_`. -/
def second : Program := [[true,true,false],[true,true,true],[false],[]]

private abbrev tile (p : Program) (i : Nat) (w : Word) : Word := (sweep p i w).word

/-- The three nonempty productions, with Z denoting the single zero. -/
inductive Token | x | y | z deriving DecidableEq, Repr
open Token
def spelling (p : Program) : Token → Word
  | x => p[0]?.getD []
  | y => p[1]?.getD []
  | z => [false]

def expansion (p : Program) (ts : List Token) : Word := ts.flatMap (spelling p)

def nextA : Fin 4 → Token → List Token
  | 0, x => [x,y,z,x]
  | 1, x => [y,x,y]
  | 2, x => [z,y]
  | _, x => [z,x,z]
  | 0, y => [x]
  | 1, y => [y]
  | 2, y => []
  | _, y => [z]
  | _, z => []

def nextB : Fin 4 → Token → List Token
  | 0, x => [x,y]
  | 1, x => [y,z]
  | 2, x => [z]
  | _, x => [x]
  | 0, y => [x,y,z]
  | 1, y => [y,z]
  | 2, y => [z,x]
  | _, y => [x,y]
  | _, z => []

def scan (p : Program) (next : Fin 4 → Token → List Token) (i : Fin 4) :
    List Token → List Token
  | [] => []
  | v :: vs => next i v ++ scan p next ⟨(i.val+(spelling p v).length)%4, by omega⟩ vs

private theorem correct (p : Program) (hp : p.length = 4) (next : Fin 4 → Token → List Token)
    (rules : ∀ (i : Fin 4) (v : Token), tile p i.val (spelling p v) = expansion p (next i v))
    (i : Fin 4) (ts : List Token) :
    tile p i (expansion p ts) = expansion p (scan p next i ts) := by
  induction ts generalizing i with
  | nil => rfl
  | cons v vs ih =>
    have hi : i.val < p.length := by simp [hp]
    have ph := sweep_phase p i hi (spelling p v)
    rw [hp] at ph
    change (sweep p i (spelling p v ++ expansion p vs)).word = _
    rw [sweep_append]
    simp only [ph, scan, expansion, List.flatMap_append]
    change tile p i (spelling p v) ++ tile p _ (expansion p vs) = _
    rw [rules i v, ih ⟨(i.val + (spelling p v).length) % 4, by omega⟩]
    rfl

/-- The token table reproduces a complete bit-level pass of the first program. -/
theorem tableA (i : Fin 4) (ts : List Token) :
    (sweep first i (expansion first ts)).word = expansion first (scan first nextA i ts) :=
  correct first rfl nextA (by intro i v; cases v <;> revert i <;> decide +kernel) i ts

/-- The token table reproduces a complete bit-level pass of the second program. -/
theorem tableB (i : Fin 4) (ts : List Token) :
    (sweep second i (expansion second ts)).word = expansion second (scan second nextB i ts) :=
  correct second rfl nextB (by intro i v; cases v <;> revert i <;> decide +kernel) i ts


private def isZero : Token → Bool
  | z => true
  | _ => false

private def producesOnlyZeros (i : Fin 4) : Token → Bool
  | x => i.val == 2
  | y => false
  | z => true

/-- All X tokens start in phase two, and there are no Y tokens. -/
def twoPassHaltB (i : Fin 4) : List Token → Bool
  | [] => true
  | v :: vs => producesOnlyZeros i v &&
      twoPassHaltB ⟨(i.val + (spelling second v).length) % 4, by omega⟩ vs

private theorem scanB_empty (i : Fin 4) (ts : List Token) :
    scan second nextB i ts = [] ↔ ts.all isZero = true := by
  have atom (j : Fin 4) (v : Token) : nextB j v = [] ↔ isZero v = true := by
    cases v <;> revert j <;> decide +kernel
  induction ts generalizing i with
  | nil => simp [scan]
  | cons v vs ih => simp only [scan, List.append_eq_nil_iff, atom, ih,
      List.all_cons, Bool.and_eq_true]

private theorem scanB_zero (i : Fin 4) (ts : List Token) :
    (scan second nextB i ts).all isZero = twoPassHaltB i ts := by
  have atom (j : Fin 4) (v : Token) :
      (nextB j v).all isZero = producesOnlyZeros j v := by
    cases v <;> revert j <;> decide +kernel
  induction ts generalizing i with
  | nil => rfl
  | cons v vs ih => simp only [scan, List.all_append, atom, ih, twoPassHaltB]

private theorem expansionB_empty (ts : List Token) : expansion second ts = [] ↔ ts = [] := by
  cases ts with
  | nil => simp [expansion]
  | cons v vs => cases v <;> simp [expansion, spelling, second]

/-- Characterize extinction by the second pass. The criterion even holds for
an arbitrary phase at the start of the second pass. -/
theorem twoPassesB (i j : Fin 4) (ts : List Token) :
    (sweep second j (sweep second i (expansion second ts)).word).word = [] ↔
      twoPassHaltB i ts = true := by
  rw [tableB, tableB, expansionB_empty, scanB_empty, scanB_zero]

/-- Starting at a production boundary, the bit machine has emptied by the end
of its second pass exactly when the token criterion holds. -/
theorem runTwoPassesB (i : Fin 4) (ts : List Token) :
    let start : State := ⟨expansion second ts, i⟩
    let after := sweep second i start.word
    (run second (start.word.length + after.word.length) start).word = [] ↔
      twoPassHaltB i ts = true := by
  dsimp only
  rw [run_add, run_sweep second ⟨expansion second ts, i⟩,
      run_sweep second (sweep second i (expansion second ts))]
  let phase := (sweep second i (expansion second ts)).phase
  have bound : phase < 4 :=
    sweep_phase_lt second (by decide) i i.isLt (expansion second ts)
  exact twoPassesB i ⟨phase, bound⟩ ts

theorem haltB_of_token_test (i : Fin 4) (ts : List Token) (h : twoPassHaltB i ts = true) :
    let start : State := ⟨expansion second ts, i⟩
    let after := sweep second i start.word
    HaltsAt second start (start.word.length + after.word.length) := by
  apply first_halt_of_two_passes
  let phase := (sweep second i (expansion second ts)).phase
  have bound : phase < 4 :=
    sweep_phase_lt second (by decide) i i.isLt (expansion second ts)
  exact (twoPassesB i ⟨phase, bound⟩ ts).2 h

def repeated0011 : Nat → Word
  | 0 => []
  | m + 1 => [false, false, true, true] ++ repeated0011 m

private theorem repeated_length (m : Nat) : (repeated0011 m).length = 4 * m := by
  induction m with
  | zero => rfl
  | succ m ih => simp [repeated0011, ih, Nat.mul_succ, Nat.add_comm]; omega

private theorem repeated_pass (p : Program)
    (block : sweep p 0 [false, false, true, true] = ⟨[false], 0⟩) (m : Nat) :
    sweep p 0 (repeated0011 m) = ⟨List.replicate m false, 0⟩ := by
  induction m with
  | zero => rfl
  | succ m ih => rw [repeated0011, sweep_append, block]; simp [ih, List.replicate_succ]

private theorem run_zero_prefix (p : Program) (n i : Nat) :
    ∃ j, run p n ⟨List.replicate (n+1) false, i⟩ = ⟨[false], j⟩ := by
  induction n generalizing i with
  | zero => exact ⟨i, rfl⟩
  | succ n ih =>
    rw [run_succ_start, List.replicate_succ]
    simpa [step] using ih ((i+1) % p.length)

private theorem repeated_halt (p : Program)
    (block : sweep p 0 [false, false, true, true] = ⟨[false], 0⟩) (m : Nat) :
    HaltsAt p (initial (repeated0011 m)) (5*m) := by
  cases m with
  | zero => exact ⟨rfl, by omega⟩
  | succ m =>
    have pass := run_sweep p (initial (repeated0011 (m+1)))
    change run p (repeated0011 (m+1)).length _ = sweep p 0 (repeated0011 (m+1)) at pass
    rw [repeated_length, repeated_pass p block] at pass
    obtain ⟨j, hj⟩ := run_zero_prefix p m 0
    rw [show 5*(m+1) = (4*(m+1)+m)+1 by omega]
    apply halt_after_last p _ ⟨[false],j⟩
    · rw [run_add, pass, hj]
    · simp
    · rfl

/-- Both holdout programs have arbitrarily large halting inputs with one half of
their bits set. The time is the first empty queue, including m = 0. -/
theorem repeated0011_halts (m : Nat) :
    HaltsAt first (initial (repeated0011 m)) (5*m) ∧
    HaltsAt second (initial (repeated0011 m)) (5*m) :=
  ⟨repeated_halt first (by decide +kernel) m, repeated_halt second (by decide +kernel) m⟩

end CyclicTag.FixedEleven.HandAnalysis
