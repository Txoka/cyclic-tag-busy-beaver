import CyclicTag.ProofRecords

namespace CyclicTag.Reuse

/-- The programs read the same periodic rule sequence, possibly with different period lengths. -/
def Compatible (p q : Program) (k d : Nat) : Prop :=
  0 < k ∧ k ∣ p.length ∧ k ∣ q.length ∧
  ∀ i : Fin p.length, ∀ j : Fin q.length, (i.val+d)%k = j.val%k →
    p[i.val]?.getD [] = q[j.val]?.getD []

instance (p q : Program) (k d : Nat) : Decidable (Compatible p q k d) := by
  unfold Compatible; infer_instance

theorem future (p q : Program) (k d : Nat) (ok : Compatible p q k d)
    (s z : State) (hs : s.phase < p.length) (hz : z.phase < q.length)
    (align : (s.phase + d) % k = z.phase % k) (word : s.word = z.word) (n : Nat) :
    (run p n s).word = (run q n z).word := by
  induction n generalizing s z with
  | zero => exact word
  | succ n ih =>
    rw [run_succ_start, run_succ_start]
    obtain ⟨w,i⟩ := s
    obtain ⟨v,j⟩ := z
    change w = v at word
    subst v
    cases w with
    | nil => simp
    | cons b w =>
      apply ih
      · exact Nat.mod_lt _ (by omega)
      · exact Nat.mod_lt _ (by omega)
      · change (((i+1)%p.length+d)%k) = ((j+1)%q.length)%k
        change (i+d)%k = j%k at align
        rw [Nat.add_mod, Nat.mod_mod_of_dvd _ ok.2.1, ← Nat.add_mod, Nat.mod_mod_of_dvd _ ok.2.2.1]
        rw [show i+1+d = i+d+1 by omega, Nat.add_mod, align, ← Nat.add_mod]
      · have rule := ok.2.2.2 ⟨i,hs⟩ ⟨j,hz⟩ align
        simp [step, rule]

/-- A nonempty common state transfers the first halt with the exact prefix offset. -/
theorem halt_of_meeting (p q : Program) (s z : State) (a b k d h : Nat)
    (ok : Compatible p q k d) (hp : (run p a s).phase < p.length)
    (hq : (run q b z).phase < q.length)
    (align : ((run p a s).phase+d)%k = (run q b z).phase%k)
    (word : (run p a s).word = (run q b z).word) (before : b < h)
    (source : HaltsAt q z h) : HaltsAt p s (a+(h-b)) := by
  have same (n : Nat) : (run p (a+n) s).word = (run q (b+n) z).word := by
    rw [run_add, run_add]; exact future _ _ _ _ ok _ _ hp hq align word n
  refine ⟨?_, ?_⟩
  · rw [same, show b+(h-b) = h by omega]; exact source.1
  · intro t ht empty
    by_cases earlier : t < a
    · have eq : run p t s = ⟨[], (run p t s).phase⟩ := by cases x : run p t s <;> simp_all
      have atA : (run p a s).word = [] := by
        rw [show a = t+(a-t) by omega, run_add, eq, run_empty]
      exact source.2 b before (word ▸ atA)
    · have both := same (t-a)
      rw [show a+(t-a) = t by omega, empty] at both
      exact source.2 _ (by omega) both.symm

theorem nonhalt_of_meeting (p q : Program) (s z : State) (a b k d : Nat)
    (ok : Compatible p q k d) (hp : (run p a s).phase < p.length)
    (hq : (run q b z).phase < q.length)
    (align : ((run p a s).phase+d)%k = (run q b z).phase%k)
    (word : (run p a s).word = (run q b z).word) (source : Nonhalting q z) : Nonhalting p s := by
  apply nonhalting_of_later p s a
  intro n empty
  have hw := future p q k d ok _ _ hp hq align word n
  apply source (b+n)
  rw [run_add, ← hw]
  exact empty

/-- Fixed records are indexed by the symbols after the first separator. -/
def fixedRecord (pick : List Symbol → Option BoundRecord) (bound : Nat) (s : List Symbol) : Bool :=
  let (v,p) := decode s
  match pick s with
  | none => false
  | some r => checkRecord r (v::p) [true] bound

theorem fixed_records_sound (pick : List Symbol → Option BoundRecord) (bound n : Nat)
    (all : (codes n).all (fixedRecord pick bound) = true) : FixedUpperBound (n+1) bound := by
  intro p hp hs t ht
  cases p with
  | nil => contradiction
  | cons w tail =>
    have len : (encode tail w).length = n := by
      rw [encode_length]; simp [size,fixedSize] at hs ⊢; omega
    have ok := List.all_eq_true.mp all _ ((mem_codes_iff _ _).mpr len)
    simp only [fixedRecord, decode_encode] at ok
    cases he : pick (encode tail w) with
    | none => simp [he] at ok
    | some r => exact checkRecord_sound r _ _ _ (by simpa [he] using ok) t ht
end CyclicTag.Reuse
