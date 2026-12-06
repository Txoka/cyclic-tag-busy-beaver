import CyclicTag.ChunkedCheck

namespace CyclicTag

/-- Consume exactly the old queue, not anything appended during this pass. -/
def sweep (p : Program) : Nat → Word → State
  | i, [] => ⟨[], i⟩
  | i, b :: w =>
    let t := sweep p ((i + 1) % p.length) w
    ⟨(if b then p[i]?.getD [] else []) ++ t.word, t.phase⟩

theorem run_sweep_aux (p : Program) (i : Nat) (w tail : Word) :
    run p w.length ⟨w ++ tail, i⟩ =
      ⟨tail ++ (sweep p i w).word, (sweep p i w).phase⟩ := by
  induction w generalizing i tail with
  | nil => simp [sweep]
  | cons b w ih =>
    simp only [List.length_cons, run_succ_start, List.cons_append, step, sweep]
    rw [List.append_assoc, ih, List.append_assoc]

theorem run_sweep (p : Program) (s : State) :
    run p s.word.length s = sweep p s.phase s.word := by
  rcases s with ⟨w, i⟩
  have h := run_sweep_aux p i w []
  simpa only [List.append_nil, List.nil_append] using h

theorem sweep_phase_lt (p : Program) (hp : 0 < p.length) (i : Nat) (hi : i < p.length)
    (w : Word) : (sweep p i w).phase < p.length := by
  induction w generalizing i with
  | nil => exact hi
  | cons b w ih => exact ih _ (Nat.mod_lt _ hp)

structure PassNode where
  left : Nat
  right : Nat
  phase : Nat
  zero : Nat
  one : Nat
  deriving Inhabited

structure PassCover where
  seeds : Array Nat
  nodes : Array PassNode
  deriving Inhabited

def PassCover.at (g : PassCover) (q : Nat) : PassNode := g.nodes.getD q default

def PassNodeOK (p : Program) (a : DFA) (g : PassCover)
    (finish : Nat) (q : Fin g.nodes.size) : Prop :=
  let v := g.at q.val
  let z := g.at v.zero
  let o := g.at v.one
  v.zero < g.nodes.size ∧ v.one < g.nodes.size ∧
  z.left = a.next v.left false ∧ z.right = v.right ∧
  z.phase = (v.phase + 1) % p.length ∧
  o.left = a.next v.left true ∧ o.right = walk a v.right (p[v.phase]?.getD []) ∧
  o.phase = (v.phase + 1) % p.length ∧
  (v.phase = finish → a.accept v.left = true → a.accept v.right = true)

instance (p : Program) (a : DFA) (g : PassCover) (f : Nat) (q : Fin g.nodes.size) :
    Decidable (PassNodeOK p a g f q) := by unfold PassNodeOK; infer_instance

def PassSeedOK (a : DFA) (g : PassCover) (finish i : Nat) : Prop :=
  let q := g.seeds.getD i 0
  q < g.nodes.size ∧
    (g.at q).left = a.start i ∧ (g.at q).right = a.start finish ∧ (g.at q).phase = i

instance (a : DFA) (g : PassCover) (f i : Nat) : Decidable (PassSeedOK a g f i) := by
  unfold PassSeedOK
  infer_instance

def PassMachineOK (p : Program) (a : DFA) (covers : Array PassCover) : Prop :=
  0 < p.length ∧ (∀ i : Fin p.length, a.accept (a.start i.val) = false) ∧
  ∀ f : Fin p.length,
    let g := covers.getD f.val default
    (∀ i : Fin p.length, PassSeedOK a g f.val i.val) ∧
    ∀ q : Fin g.nodes.size, PassNodeOK p a g f.val q

instance (p : Program) (a : DFA) (g : Array PassCover) :
    Decidable (PassMachineOK p a g) := by unfold PassMachineOK; infer_instance

theorem pass_cover_sound (p : Program) (a : DFA) (g : PassCover) (f : Nat)
    (h : ∀ q : Fin g.nodes.size, PassNodeOK p a g f q) (w : Word)
    (q : Fin g.nodes.size)
    (he : (sweep p (g.at q.val).phase w).phase = f)
    (ha : a.accept (walk a (g.at q.val).left w) = true) :
    a.accept (walk a (g.at q.val).right (sweep p (g.at q.val).phase w).word) = true := by
  induction w generalizing q with
  | nil => exact (h q).2.2.2.2.2.2.2.2 he ha
  | cons b w ih =>
    rcases h q with ⟨hz, ho, hzl, hzr, hzp, hol, hor, hop, _⟩
    cases b with
    | false =>
      have hh := ih ⟨(g.at q.val).zero, hz⟩
      simp only [hzl, hzr, hzp] at hh
      simpa only [sweep, Bool.false_eq_true, ite_false, List.nil_append, walk_cons] using hh he ha
    | true =>
      have hh := ih ⟨(g.at q.val).one, ho⟩
      simp only [hol, hor, hop] at hh
      simpa only [sweep, ite_true, walk_cons, walk_append] using hh he ha

theorem pass_accept (p : Program) (a : DFA) (g : Array PassCover)
    (h : PassMachineOK p a g) (s : State) (hi : s.phase < p.length)
    (ha : StateAccept a s) : StateAccept a (sweep p s.phase s.word) := by
  let f : Fin p.length :=
    ⟨(sweep p s.phase s.word).phase, sweep_phase_lt p h.1 _ hi _⟩
  let c := g.getD f.val default
  have hs : PassSeedOK a c f.val s.phase := (h.2.2 f).1 ⟨s.phase, hi⟩
  rcases hs with ⟨hs, hl, hr, hp⟩
  have hh := pass_cover_sound p a c f.val (h.2.2 f).2 s.word
    ⟨c.seeds.getD s.phase 0, hs⟩
  simp only [hl, hr, hp] at hh
  exact hh rfl ha

theorem sweep_invariant_nonhalting (p : Program) (s : State) (I : State → Prop)
    (hi : I s) (safe : ∀ t, I t → t.word ≠ [])
    (closed : ∀ t, I t → I (sweep p t.phase t.word)) : Nonhalting p s := by
  have hlong (m : Nat) : ∃ t, m ≤ t ∧ I (run p t s) := by
    induction m with
    | zero => exact ⟨0, Nat.le_refl _, hi⟩
    | succ m ih =>
      rcases ih with ⟨t, ht, hI⟩
      let st := run p t s
      have hw : 0 < st.word.length := List.length_pos_iff.mpr (safe st hI)
      refine ⟨t + st.word.length, by omega, ?_⟩
      rw [run_add, run_sweep]
      exact closed _ hI
  intro m he
  rcases hlong m with ⟨t, ht, hI⟩
  have hs : run p m s = ⟨[], (run p m s).phase⟩ := by
    cases hx : run p m s with
    | mk w i => simp_all
  have hd : m + (t - m) = t := Nat.add_sub_of_le ht
  have he' : (run p t s).word = [] := by rw [← hd, run_add, hs, run_empty]
  exact safe _ hI he'

theorem pass_machine_nonhalting (p : Program) (a : DFA) (g : Array PassCover)
    (h : PassMachineOK p a g) (s : State) (hi : s.phase < p.length)
    (ha : StateAccept a s) : Nonhalting p s := by
  apply sweep_invariant_nonhalting p s (fun t => t.phase < p.length ∧ StateAccept a t) ⟨hi, ha⟩
  · intro t ⟨hp, ha⟩ he
    have hh := (h.2.1 ⟨t.phase, hp⟩)
    simp only [StateAccept, he, walk_nil] at ha
    rw [hh] at ha
    contradiction
  · intro t ⟨hp, ha⟩
    exact ⟨sweep_phase_lt p h.1 _ hp _, pass_accept p a g h _ hp ha⟩


def PassHeadersOK (p : Program) (a : DFA) (g : Array PassCover) (width : Nat) : Prop :=
  0 < p.length ∧ (∀ i : Fin p.length, a.accept (a.start i.val) = false) ∧
  ∀ f : Fin p.length, let c := g.getD f.val default
    c.nodes.size ≤ width ∧ ∀ i : Fin p.length, PassSeedOK a c f.val i.val

instance (p : Program) (a : DFA) (g : Array PassCover) (width : Nat) :
    Decidable (PassHeadersOK p a g width) := by unfold PassHeadersOK; infer_instance

def passRow (p : Program) (a : DFA) (g : Array PassCover) (idx : Nat) : Bool :=
  let f := idx % p.length
  let c := g.getD f default
  let j := idx / p.length
  if hj : j < c.nodes.size then decide (PassNodeOK p a c f ⟨j, hj⟩) else true

theorem passOK_of_checks (p : Program) (a : DFA) (g : Array PassCover) (width : Nat)
    (header : PassHeadersOK p a g width)
    (rows : checkRange (passRow p a g) 0 (width * p.length) = true) : PassMachineOK p a g := by
  refine ⟨header.1, header.2.1, ?_⟩
  intro f
  refine ⟨(header.2.2 f).2, ?_⟩
  intro q
  let i := q.val * p.length + f.val
  have hq : q.val < width := Nat.lt_of_lt_of_le q.isLt (header.2.2 f).1
  have hi : i < width * p.length := by
    have hh := Nat.mul_le_mul_right p.length (Nat.succ_le_of_lt hq)
    rw [Nat.succ_mul] at hh
    dsimp [i]
    omega
  have hmod : i % p.length = f.val := by
    simp [i, Nat.add_comm, Nat.mod_eq_of_lt f.isLt]
  have hdiv : i / p.length = q.val := by
    rw [show i = f.val + p.length * q.val by simp [i, Nat.add_comm, Nat.mul_comm],
        Nat.add_mul_div_left _ _ header.1, Nat.div_eq_of_lt f.isLt]
    simp
  have h : passRow p a g i = true := by simpa only [Nat.zero_add] using checkRange_sound rows hi
  unfold passRow at h
  rw [hmod, hdiv] at h
  simp only [dite_eq_left q.isLt] at h
  exact of_decide_eq_true h

theorem certified_pass_nonhalting (p : Program) (w : Word) (entry : Nat) (a : DFA)
    (g : Array PassCover) (ok : PassMachineOK p a g)
    (hi : (run p entry (initial w)).phase < p.length)
    (ha : StateAccept a (run p entry (initial w))) : Nonhalting p (initial w) :=
  nonhalting_of_later p (initial w) entry
    (pass_machine_nonhalting p a g ok _ hi ha)

end CyclicTag
