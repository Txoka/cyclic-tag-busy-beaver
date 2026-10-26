import CyclicTag.Automata

namespace CyclicTag

structure InvariantData where
  p : Program
  a : DFA
  covers : Array Cover

structure VerifiedInvariant extends InvariantData where
  valid : MachineOK p a covers

def pathLast : State → List State → State
  | s, [] => s
  | _, t::ts => pathLast t ts

def pathCheck (p : Program) : State → List State → Bool
  | _, [] => true
  | s, t::ts => decide (step p s = t) && pathCheck p t ts

theorem pathCheck_sound (p : Program) (s : State) (ts : List State)
    (h : pathCheck p s ts = true) : run p ts.length s = pathLast s ts := by
  induction ts generalizing s with
  | nil => rfl
  | cons t ts ih =>
    simp only [pathCheck, Bool.and_eq_true] at h
    have he : step p s = t := of_decide_eq_true h.1
    have hr := run_add p 1 ts.length s
    have hh : run p (ts.length+1) s = run p ts.length (step p s) := by
      simpa [Nat.add_comm 1 ts.length, run] using hr
    simp only [List.length_cons, hh, he, pathLast]
    exact ih t h.2

def haltPathCheck (p : Program) : State → List State → Bool
  | s, [] => s.word.isEmpty
  | s, t::ts => !s.word.isEmpty && decide (step p s = t) && haltPathCheck p t ts

theorem haltPathCheck_sound (p : Program) (s : State) (ts : List State)
    (h : haltPathCheck p s ts = true) : HaltsAt p s ts.length := by
  induction ts generalizing s with
  | nil =>
    exact ⟨List.isEmpty_iff.mp h, by intro m hm; simp at hm⟩
  | cons t ts ih =>
    simp only [haltPathCheck, Bool.and_eq_true] at h
    have hs : s.word ≠ [] := by intro he; simp [he] at h
    have he : step p s = t := of_decide_eq_true h.1.2
    have ht := ih t h.2
    have hh (n : Nat) : run p (n+1) s = run p n t := by
      have hr := run_add p 1 n s
      simpa [Nat.add_comm 1 n, run, he] using hr
    refine ⟨?_, ?_⟩
    · simpa only [List.length_cons, hh] using ht.1
    · intro m hm
      cases m with
      | zero => exact hs
      | succ m =>
        rw [hh]
        exact ht.2 m (by simpa using hm)

inductive Certificate where
  | halt (time : Nat)
  | nonhalt (invariantId entry : Nat)
  | cycle (entry period : Nat)
  | direct (invariant : VerifiedInvariant) (entry : Nat)
  | haltPath (states : List State)
  | cyclePath (entry cycle : List State)
  deriving Inhabited

def checkBound (registry : Array VerifiedInvariant) (p : Program) (w : Word)
    (bound : Nat) (c : Certificate) : Bool :=
  match c with
  | .haltPath ts => decide (ts.length ≤ bound) && haltPathCheck p (initial w) ts
  | .cyclePath es cs =>
    let s := pathLast (initial w) es
    pathCheck p (initial w) es && pathCheck p s cs &&
      decide (0 < cs.length) && !s.word.isEmpty && decide (pathLast s cs = s)
  | .halt time => decide (time ≤ bound) && (run p time (initial w)).word.isEmpty
  | .cycle entry period =>
    let s := run p entry (initial w)
    decide (0 < period) && !s.word.isEmpty && decide (run p period s = s)
  | .direct v entry =>
    let s := run p entry (initial w)
    decide (v.p = p) && decide (s.phase < p.length) &&
      v.a.accept (walk v.a (v.a.start s.phase) s.word)
  | .nonhalt idx entry =>
    match registry[idx]? with
    | none => false
    | some v =>
      let s := run p entry (initial w)
      decide (v.p = p) && decide (s.phase < p.length) &&
        v.a.accept (walk v.a (v.a.start s.phase) s.word)

theorem checkBound_sound (registry : Array VerifiedInvariant) (p : Program)
    (w : Word) (bound : Nat) (c : Certificate)
    (h : checkBound registry p w bound c = true) :
    ∀ n, HaltsAt p (initial w) n → n ≤ bound := by
  cases c with
  | haltPath ts =>
    simp only [checkBound, Bool.and_eq_true] at h
    have hb : ts.length ≤ bound := of_decide_eq_true h.1
    have ht := haltPathCheck_sound p (initial w) ts h.2
    intro n hn
    exact Nat.le_trans (first_halt_le_of_empty p (initial w) ts.length n ht.1 hn) hb
  | cyclePath es cs =>
    simp only [checkBound, Bool.and_eq_true] at h
    have he := pathCheck_sound p (initial w) es h.1.1.1.1
    have hc := pathCheck_sound p (pathLast (initial w) es) cs h.1.1.1.2
    have hp : 0 < cs.length := of_decide_eq_true h.1.1.2
    have hs : (pathLast (initial w) es).word ≠ [] := by
      intro hz
      simp [hz] at h
    have hl : pathLast (pathLast (initial w) es) cs = pathLast (initial w) es :=
      of_decide_eq_true h.2
    have hn := nonhalting_of_cycle p (pathLast (initial w) es) cs.length hp hs (hc.trans hl)
    rw [← he] at hn
    have root := nonhalting_of_later p (initial w) es.length hn
    intro n hh
    exact False.elim (root n hh.1)
  | halt time =>
    simp only [checkBound, Bool.and_eq_true] at h
    have ht : time ≤ bound := of_decide_eq_true h.1
    have he : (run p time (initial w)).word = [] := List.isEmpty_iff.mp h.2
    intro n hn
    exact Nat.le_trans (first_halt_le_of_empty p (initial w) time n he hn) ht
  | cycle entry period =>
    simp only [checkBound, Bool.and_eq_true] at h
    have hp : 0 < period := of_decide_eq_true h.1.1
    have hs : (run p entry (initial w)).word ≠ [] := by
      intro he
      simp [he] at h
    have hc : run p period (run p entry (initial w)) = run p entry (initial w) :=
      of_decide_eq_true h.2
    have root := nonhalting_of_later p (initial w) entry
      (nonhalting_of_cycle p _ period hp hs hc)
    intro n hn
    exact False.elim (root n hn.1)
  | direct v entry =>
    simp only [checkBound, Bool.and_eq_true] at h
    have hp : v.p = p := of_decide_eq_true h.1.1
    have hi : (run p entry (initial w)).phase < p.length := of_decide_eq_true h.1.2
    have ha : StateAccept v.a (run p entry (initial w)) := h.2
    have valid : MachineOK p v.a v.covers := hp ▸ v.valid
    have hh := machine_nonhalting p v.a v.covers valid _ hi ha
    have root := nonhalting_of_later p (initial w) entry hh
    intro n hn
    exact False.elim (root n hn.1)
  | nonhalt idx entry =>
    cases hv : registry[idx]? with
    | none => simp [checkBound, hv] at h
    | some v =>
      simp only [checkBound, hv, Bool.and_eq_true] at h
      have hp : v.p = p := of_decide_eq_true h.1.1
      have hi : (run p entry (initial w)).phase < p.length := of_decide_eq_true h.1.2
      have ha : StateAccept v.a (run p entry (initial w)) := h.2
      have valid : MachineOK p v.a v.covers := hp ▸ v.valid
      have hh := machine_nonhalting p v.a v.covers valid _ hi ha
      have root := nonhalting_of_later p (initial w) entry hh
      intro n hn
      exact False.elim (root n hn.1)

end CyclicTag
