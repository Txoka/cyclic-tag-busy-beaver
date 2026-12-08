import CyclicTag.PassAutomata

namespace CyclicTag

private theorem length_before_run (p : Program) (s : State) (t : Nat) :
    s.word.length ≤ t + (run p t s).word.length := by
  have one (q : State) : q.word.length ≤ 1 + (step p q).word.length := by
    rcases q with ⟨w, i⟩
    cases w <;> simp [step] <;> omega
  induction t with
  | zero => simp
  | succ t ih =>
    have := one (run p t s)
    rw [run_succ]
    omega

/-- If two full passes leave the queue empty, their lengths sum to the first
halting time. This also covers a queue which empties in the first pass. -/
theorem first_halt_of_two_passes (p : Program) (s : State)
    (empty : let a := sweep p s.phase s.word
             (sweep p a.phase a.word).word = []) :
    HaltsAt p s (s.word.length + (sweep p s.phase s.word).word.length) := by
  let a := sweep p s.phase s.word
  change HaltsAt p s (s.word.length + a.word.length)
  have first : run p s.word.length s = a := run_sweep p s
  constructor
  · rw [run_add, first, run_sweep p a]
    exact empty
  · intro t early halted
    by_cases h : t < s.word.length
    · have length := length_before_run p s t
      rw [halted] at length
      simp at length
      omega
    · let d := t - s.word.length
      have split : t = s.word.length + d := by dsimp [d]; omega
      rw [split, run_add, first] at halted
      have length := length_before_run p a d
      rw [halted] at length
      simp at length
      omega

end CyclicTag
