import CyclicTag.ProofRecords

namespace CyclicTag.FastHalt

/-- Two-stack queue: the logical front is followed by the reverse of the back. -/
structure Queue where
  front : Word
  back : Word
  phase : Nat
  deriving DecidableEq

def toState (q : Queue) : State :=
  ⟨q.front ++ q.back.reverse, q.phase⟩

def advance (p : Program) (i : Nat) (rest back : Word) (b : Bool) : Queue :=
  ⟨rest, (if b then p[i]?.getD [] else []).reverse ++ back, (i+1) % p.length⟩

def stepQueue (p : Program) (q : Queue) : Queue :=
  match q.front with
  | b::w => advance p q.phase w q.back b
  | [] =>
    match q.back.reverse with
    | [] => q
    | b::w => advance p q.phase w [] b

theorem step_correct (p : Program) (q : Queue) :
    toState (stepQueue p q) = step p (toState q) := by
  cases q with
  | mk front back i =>
    cases front with
    | nil =>
      cases h : back.reverse with
      | nil => simp [stepQueue, toState, h]
      | cons b w => simp [stepQueue, toState, h, step, advance]
    | cons b w =>
      simp [stepQueue, toState, step, advance, List.reverse_append, List.append_assoc]

def runQueue (p : Program) : Nat → Queue → Queue
  | 0, q => q
  | n+1, q => runQueue p n (stepQueue p q)

theorem run_correct (p : Program) (n : Nat) (q : Queue) :
    toState (runQueue p n q) = run p n (toState q) := by
  induction n generalizing q with
  | zero => rfl
  | succ n ih =>
    rw [runQueue, ih, step_correct, Nat.add_comm n 1, run_add]
    rfl

/-- Compact literal encoding; the low bit is the head. -/
def unpack : Nat → Nat → Word
  | 0, _ => []
  | n+1, x => (x % 2 == 1) :: unpack n (x / 2)

def packed (lengthFront valueFront lengthBack valueBack phase : Nat) : Queue :=
  ⟨unpack lengthFront valueFront, unpack lengthBack valueBack, phase⟩

def segment (p : Program) (n : Nat) (a b : Queue) (h : runQueue p n a = b) : RunRecord p :=
  ⟨toState a, toState b, n, by rw [← run_correct, h]⟩

end CyclicTag.FastHalt
