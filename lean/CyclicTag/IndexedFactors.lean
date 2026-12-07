import CyclicTag.PassFactors

namespace CyclicTag.IndexedFactors

/-- Decode the least significant bit first, including leading zeros in the queue. -/
def unpack : Nat → Nat → Word
  | 0, _ => []
  | n+1, bits => (bits % 2 == 1) :: unpack n (bits / 2)

structure Table where
  size : Nat
  factor : Nat → Nat × Word
  successor : Nat → Nat → FactorMatch

def Matches (p : Program) (t : Table) (phase : Nat) (w : Word) (m : FactorMatch) : Prop :=
  let v := t.factor m.index
  m.index < t.size ∧ m.offset ≤ w.length ∧ (phase + m.offset) % p.length = v.1 ∧
    (w.drop m.offset).take v.2.length = v.2

instance : Decidable (Matches p t i w m) := by unfold Matches; infer_instance

def Row (p : Program) (t : Table) (i : Nat) : Prop :=
  let v := t.factor i
  v.2 ≠ [] ∧ v.1 < p.length ∧ ∀ f : Fin p.length,
    Matches p t f.val (sweep p v.1 v.2).word (t.successor i f.val)

instance : Decidable (Row p t i) := by unfold Row; infer_instance

def factors (t : Table) : Factors := (List.ofFn (fun i : Fin t.size => t.factor i.val)).toArray
def edges (t : Table) (k : Nat) : Array FactorMatch :=
  (List.ofFn (fun i : Fin (t.size * k) => t.successor (i.val / k) (i.val % k))).toArray

theorem factor_at (t : Table) {j : Nat} (hj : j < t.size) :
    (factors t).getD j default = t.factor j := by
  simp [factors, Array.getD, hj, -List.toArray_ofFn]

theorem match_ok {p : Program} {t : Table} {i : Nat} {w : Word} {m : FactorMatch}
    (h : Matches p t i w m) : MatchOK p (factors t) i w m := by
  simp only [MatchOK, factor_at t h.1]
  exact ⟨by simpa [factors, -List.toArray_ofFn] using h.1, h.2⟩

theorem valid {p : Program} {t : Table} (hp : 0 < p.length)
    (h : ∀ i, i < t.size → Row p t i) :
    FactorOK p (factors t) (edges t p.length) := by
  refine ⟨hp, ?_⟩
  intro q
  have hq : q.val < t.size := by simpa [factors, -List.toArray_ofFn] using q.isLt
  rw [factor_at t hq]
  have row := h q.val hq
  refine ⟨row.1, row.2.1, ?_⟩
  intro f
  have he : q.val*p.length+f.val < t.size*p.length := by
    calc
      _ < q.val*p.length+p.length := Nat.add_lt_add_left f.isLt _
      _ = (q.val+1)*p.length := by rw [Nat.add_mul, Nat.one_mul]
      _ ≤ _ := Nat.mul_le_mul_right _ hq
  have eqn : (edges t p.length).getD (q.val*p.length+f.val) default = t.successor q.val f.val := by
    simp [edges, Array.getD, he, -List.toArray_ofFn, Nat.mod_eq_of_lt f.isLt]
    rw [Nat.mul_comm q.val p.length, Nat.mul_add_div hp, Nat.div_eq_of_lt f.isLt, Nat.add_zero]
  rw [eqn]
  exact match_ok (row.2.2 f)

theorem from_entry {p : Program} {t : Table} {s : State} {time : Nat} {m : FactorMatch}
    (ok : FactorOK p (factors t) (edges t p.length))
    (hphase : (run p time s).phase < p.length)
    (h : Matches p t (run p time s).phase (run p time s).word m) :
    Nonhalting p s :=
  nonhalting_of_later p s time
    (protected_pass_nonhalting p _ _ ok _ hphase (match_decompose _ _ _ _ _ (match_ok h)))

/-- Transfer nonhalting between two rotations of the same cyclic program. -/
theorem rotate_nonhalting (p q : Program) (d : Nat) (hk : p.length = q.length)
    (hp : 0 < p.length)
    (rules : ∀ i : Fin p.length, p[i.val]?.getD [] = q[(i.val+d)%q.length]?.getD [])
    (h : Nonhalting q ⟨[true], d % q.length⟩) : Nonhalting p (initial [true]) := by
  let shift (s : State) : State := ⟨s.word, (s.phase+d)%q.length⟩
  have eqstep (s : State) (hs : s.phase < p.length) : shift (step p s) = step q (shift s) := by
    obtain ⟨w,i⟩ := s
    cases w with
    | nil => rfl
    | cons b w =>
      have hr := rules ⟨i, hs⟩
      simp only [shift, step, hr, hk, Nat.mod_add_mod]
      rw [show i+1+d = i+d+1 by omega]
  have sim (n : Nat) : shift (run p n (initial [true])) = run q n ⟨[true], d % q.length⟩ ∧
      (run p n (initial [true])).phase < p.length := by
    induction n with
    | zero => simpa [initial,shift] using hp
    | succ n ih =>
      refine ⟨(eqstep _ ih.2).trans (congrArg (step q) ih.1), ?_⟩
      cases hst : run p n (initial [true]) with
      | mk w i =>
        have hi := ih.2
        rw [hst] at hi
        rw [run_succ, hst]
        cases w with
        | nil => exact hi
        | cons b w => exact Nat.mod_lt _ hp
  intro n hempty
  apply h n
  rw [← (sim n).1]
  exact hempty

end CyclicTag.IndexedFactors
