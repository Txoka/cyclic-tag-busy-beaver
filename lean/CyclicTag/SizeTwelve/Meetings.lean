import CyclicTag.Semantics

namespace CyclicTag.SizeTwelve

private def shift (q : Program) (d : Nat) (s : State) : State :=
  ⟨s.word, (s.phase + d) % q.length⟩

/-- Once two queues and their cyclic rule orders agree, every future queue agrees. -/
theorem joined_words (p q : Program) (s z : State) (t u d : Nat)
    (hk : p.length = q.length) (hp : 0 < p.length)
    (rules : ∀ i : Fin p.length, p[i.val]?.getD [] = q[(i.val + d) % q.length]?.getD [])
    (hi : (run p t s).phase < p.length) (meet : shift q d (run p t s) = run q u z)
    (n : Nat) : (run p (t+n) s).word = (run q (u+n) z).word := by
  have step_eq (a : State) (ha : a.phase < p.length) :
      shift q d (step p a) = step q (shift q d a) := by
    obtain ⟨word, i⟩ := a
    cases word with
    | nil => rfl
    | cons b w =>
      have hr := rules ⟨i, ha⟩
      simp only [shift, step, hr, hk, Nat.mod_add_mod]
      rw [show i+1+d = i+d+1 by omega]
  have sim (m : Nat) : shift q d (run p (t+m) s) = run q (u+m) z ∧
      (run p (t+m) s).phase < p.length := by
    induction m with
    | zero => exact ⟨meet, hi⟩
    | succ m ih =>
      refine ⟨(step_eq _ ih.2).trans (congrArg (step q) ih.1), ?_⟩
      change (step p (run p (t+m) s)).phase < p.length
      cases e : run p (t+m) s with
      | mk w i =>
        have h := ih.2
        rw [e] at h
        cases w with
        | nil => exact h
        | cons b w => exact Nat.mod_lt _ hp
  have words := congrArg State.word (sim n).1
  exact words

/-- Either both original machines run forever or both halt. -/
theorem nonhalting_iff_of_join {p q : Program} {s z : State} {t u : Nat}
    (words : ∀ n, (run p (t+n) s).word = (run q (u+n) z).word) :
    Nonhalting p s ↔ Nonhalting q z := by
  constructor
  · intro hn
    apply nonhalting_of_later q z u
    intro n
    rw [← run_add, ← words]
    exact hn _
  · intro hn
    apply nonhalting_of_later p s t
    intro n
    rw [← run_add, words]
    exact hn _

/-- `111:11011__0` at step 2 meets `101:11011__0` at step 2. -/
theorem inputs_101_111 (n : Nat) :
    (run [[true,true,false,true,true],[],[false]] (2+n) (initial [true,true,true])).word =
    (run [[true,true,false,true,true],[],[false]] (2+n) (initial [true,false,true])).word :=
  joined_words _ _ _ _ _ _ 0 (by decide) (by decide) (by decide) (by decide) (by decide) n

/-- `11:1_01101_0` at step 1 meets `11:01101_0_1` at step 0. -/
theorem rotate_01101 (n : Nat) :
    (run [[true],[false,true,true,false,true],[false]] (1+n) (initial [true,true])).word =
    (run [[false,true,true,false,true],[false],[true]] (0+n) (initial [true,true])).word :=
  joined_words _ _ _ _ _ _ 2 (by decide) (by decide) (by decide) (by decide) (by decide) n

/-- `10:1101_10_0` at step 0 meets `10:10_0_1101` at step 2. -/
theorem rotate_1101_input_10 (n : Nat) :
    (run [[true,true,false,true],[true,false],[false]] (0+n) (initial [true,false])).word =
    (run [[true,false],[false],[true,true,false,true]] (2+n) (initial [true,false])).word :=
  joined_words _ _ _ _ _ _ 2 (by decide) (by decide) (by decide) (by decide) (by decide) n

/-- `11:0_1101_10` at step 1 meets `10:10_0_1101` at step 2. -/
theorem rotate_1101_input_11 (n : Nat) :
    (run [[false],[true,true,false,true],[true,false]] (1+n) (initial [true,true])).word =
    (run [[true,false],[false],[true,true,false,true]] (2+n) (initial [true,false])).word :=
  joined_words _ _ _ _ _ _ 1 (by decide) (by decide) (by decide) (by decide) (by decide) n

#print axioms joined_words
#print axioms nonhalting_iff_of_join
end CyclicTag.SizeTwelve
