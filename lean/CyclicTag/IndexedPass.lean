import CyclicTag.PassAutomata
import CyclicTag.FastHalt

namespace CyclicTag.IndexedPass

/-- Look up certificate fields without constructing the entire array during kernel reduction. -/
structure Table where
  states : Nat
  nextPair : Nat → Nat × Nat
  final : Nat → Bool
  start : Nat → Nat
  size : Nat → Nat
  seed : Nat → Nat → Nat
  node : Nat → Nat → PassNode

def next (t : Table) (q : Nat) (b : Bool) : Nat :=
  let v := if q < t.states then t.nextPair q else (0,0)
  if b then v.2 else v.1

def accept (t : Table) (q : Nat) : Bool := if q < t.states then t.final q else false

def read (t : Table) : Nat → Word → Nat
  | q, [] => q
  | q, b :: w => read t (next t q b) w

private theorem read_append (t : Table) (q : Nat) (u v : Word) :
    read t q (u ++ v) = read t (read t q u) v := by
  induction u generalizing q with
  | nil => rfl
  | cons b u ih => exact ih _

def Row (p : Program) (t : Table) (f q : Nat) : Prop :=
  let v := t.node f q
  let z := t.node f v.zero
  let o := t.node f v.one
  v.zero < t.size f ∧ v.one < t.size f ∧
  z.left = next t v.left false ∧ z.right = v.right ∧ z.phase = (v.phase+1)%p.length ∧
  o.left = next t v.left true ∧ o.right = read t v.right (p[v.phase]?.getD []) ∧
  o.phase = (v.phase+1)%p.length ∧ (v.phase = f → accept t v.left = true → accept t v.right = true)

instance : Decidable (Row p t f q) := by unfold Row; infer_instance

def Header (p : Program) (t : Table) : Prop :=
  0 < p.length ∧ (∀ i : Fin p.length, accept t (t.start i) = false) ∧
  ∀ f i : Fin p.length, let q := t.seed f i
    q < t.size f ∧ (t.node f q).left = t.start i ∧ (t.node f q).right = t.start f ∧
    (t.node f q).phase = i

instance : Decidable (Header p t) := by unfold Header; infer_instance

def testRow (p : Program) (t : Table) (f q : Nat) : Bool := decide (Row p t f q)

private theorem read_image (p : Program) (t : Table) (f : Nat)
    (rows : ∀ q, q < t.size f → Row p t f q)
    (w : Word) (q : Nat) (hq : q < t.size f)
    (finish : (sweep p (t.node f q).phase w).phase = f)
    (member : accept t (read t (t.node f q).left w) = true) :
    accept t (read t (t.node f q).right (sweep p (t.node f q).phase w).word) = true := by
  induction w generalizing q with
  | nil => exact (rows q hq).2.2.2.2.2.2.2.2 finish member
  | cons b w ih =>
    obtain ⟨hz, ho, zl, zr, zp, ol, oright, op, _⟩ := rows q hq
    cases b with
    | false =>
      have h := ih _ hz
      simp only [zl, zr, zp] at h
      simpa only [sweep, Bool.false_eq_true, ite_false, List.nil_append, read] using h finish member
    | true =>
      have h := ih _ ho
      simp only [ol, oright, op] at h
      simpa only [sweep, ite_true, read, read_append] using h finish member

theorem certified (p : Program) (t : Table) (w : Word) (entry : Nat)
    (header : Header p t) (rows : ∀ f, f < p.length → ∀ q, q < t.size f → Row p t f q)
    (phase : (run p entry (initial w)).phase < p.length)
    (member : let s := run p entry (initial w)
              accept t (read t (t.start s.phase) s.word) = true) :
    Nonhalting p (initial w) := by
  apply nonhalting_of_later p _ entry
  apply sweep_invariant_nonhalting p _ (fun s => s.phase < p.length ∧
    accept t (read t (t.start s.phase) s.word) = true) ⟨phase, member⟩
  · intro s ⟨hi, ha⟩ he
    rw [he] at ha
    change accept t (t.start s.phase) = true at ha
    rw [header.2.1 ⟨s.phase, hi⟩] at ha
    contradiction
  · intro s ⟨hi, ha⟩
    let f := (sweep p s.phase s.word).phase
    have hf : f < p.length := sweep_phase_lt p header.1 _ hi _
    obtain ⟨bound, hl, hr, hp⟩ := header.2.2 ⟨f, hf⟩ ⟨s.phase, hi⟩
    have h := read_image p t f (rows f hf) s.word _ bound
    simp only [hl, hr, hp] at h
    exact ⟨hf, h rfl ha⟩

end CyclicTag.IndexedPass
