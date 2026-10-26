import CyclicTag.Semantics

namespace CyclicTag

structure DFA where
  trans : Array (Nat × Nat)
  final : Array Bool
  starts : Array Nat
  deriving Repr, Inhabited

def DFA.next (a : DFA) (q : Nat) (b : Bool) : Nat :=
  let t := a.trans.getD q (0,0)
  if b then t.2 else t.1

def DFA.accept (a : DFA) (q : Nat) : Bool := a.final.getD q false

def DFA.start (a : DFA) (i : Nat) : Nat := a.starts.getD i 0

def walk (a : DFA) : Nat → Word → Nat
  | q, [] => q
  | q, b :: w => walk a (a.next q b) w

@[simp] theorem walk_nil (a : DFA) (q : Nat) : walk a q [] = q := rfl
@[simp] theorem walk_cons (a : DFA) (q : Nat) (b : Bool) (w : Word) :
    walk a q (b::w) = walk a (a.next q b) w := rfl

theorem walk_append (a : DFA) (q : Nat) (u v : Word) :
    walk a q (u++v) = walk a (walk a q u) v := by
  induction u generalizing q with
  | nil => rfl
  | cons b u ih => simp only [List.cons_append, walk_cons, ih]

structure PairNode where
  left : Nat
  right : Nat
  zero : Nat
  one : Nat
  deriving Repr, Inhabited

structure Cover where
  nodes : Array PairNode
  deriving Repr, Inhabited

def Cover.at (g : Cover) (j : Nat) : PairNode := g.nodes.getD j default

def NodeOK (a : DFA) (g : Cover) (suffix : Word) (j : Fin g.nodes.size) : Prop :=
  let n := g.at j.val
  n.zero < g.nodes.size ∧ n.one < g.nodes.size ∧
  (g.at n.zero).left = a.next n.left false ∧
  (g.at n.zero).right = a.next n.right false ∧
  (g.at n.one).left = a.next n.left true ∧
  (g.at n.one).right = a.next n.right true ∧
  (a.accept n.left = true → a.accept (walk a n.right suffix) = true)

instance (a : DFA) (g : Cover) (s : Word) (j : Fin g.nodes.size) :
    Decidable (NodeOK a g s j) := by unfold NodeOK; infer_instance

def CoverOK (a : DFA) (g : Cover) (left right : Nat) (suffix : Word) : Prop :=
  0 < g.nodes.size ∧ (g.at 0).left = left ∧ (g.at 0).right = right ∧
  ∀ j : Fin g.nodes.size, NodeOK a g suffix j

instance (a : DFA) (g : Cover) (l r : Nat) (s : Word) :
    Decidable (CoverOK a g l r s) := by unfold CoverOK; infer_instance

theorem cover_node_sound (a : DFA) (g : Cover) (suffix : Word)
    (h : ∀ j : Fin g.nodes.size, NodeOK a g suffix j) :
    ∀ (w : Word) (j : Fin g.nodes.size),
      a.accept (walk a (g.at j.val).left w) = true →
      a.accept (walk a (walk a (g.at j.val).right w) suffix) = true := by
  intro w
  induction w with
  | nil =>
    intro j ha
    exact (h j).2.2.2.2.2.2 ha
  | cons b w ih =>
    intro j ha
    rcases h j with ⟨hz, ho, hzl, hzr, hol, hor, _⟩
    cases b with
    | false =>
      have hh := ih ⟨(g.at j.val).zero, hz⟩
      rw [hzl, hzr] at hh
      exact hh ha
    | true =>
      have hh := ih ⟨(g.at j.val).one, ho⟩
      rw [hol, hor] at hh
      exact hh ha

theorem cover_sound (a : DFA) (g : Cover) (left right : Nat) (suffix : Word)
    (h : CoverOK a g left right suffix) (w : Word)
    (ha : a.accept (walk a left w) = true) :
    a.accept (walk a (walk a right w) suffix) = true := by
  rcases h with ⟨hp, hl, hr, hall⟩
  have hh := cover_node_sound a g suffix hall w ⟨0,hp⟩
  rw [hl, hr] at hh
  exact hh ha

def StateAccept (a : DFA) (s : State) : Prop :=
  a.accept (walk a (a.start s.phase) s.word) = true

def MachineOK (p : Program) (a : DFA) (covers : Array Cover) : Prop :=
  0 < p.length ∧ ∀ i : Fin p.length,
    a.accept (a.start i.val) = false ∧
    CoverOK a (covers.getD (2*i.val) default)
      (a.next (a.start i.val) false) (a.start ((i.val+1)%p.length)) [] ∧
    CoverOK a (covers.getD (2*i.val+1) default)
      (a.next (a.start i.val) true) (a.start ((i.val+1)%p.length))
      (p[i.val]?.getD [])

instance (p : Program) (a : DFA) (g : Array Cover) :
    Decidable (MachineOK p a g) := by unfold MachineOK; infer_instance

def checkAutomaton (p : Program) (a : DFA) (g : Array Cover) : Bool :=
  decide (MachineOK p a g)

theorem checkAutomaton_correct (p : Program) (a : DFA) (g : Array Cover)
    (h : checkAutomaton p a g = true) : MachineOK p a g :=
  of_decide_eq_true h

theorem machine_step_accept (p : Program) (a : DFA) (g : Array Cover)
    (h : MachineOK p a g) (s : State) (hi : s.phase < p.length)
    (ha : StateAccept a s) : StateAccept a (step p s) := by
  rcases s with ⟨w,i⟩
  cases w with
  | nil => exact ha
  | cons b w =>
    have hc := h.2 ⟨i,hi⟩
    cases b with
    | false =>
      have hh := cover_sound a _ _ _ [] hc.2.1 w ha
      simpa [StateAccept, step, walk] using hh
    | true =>
      have hh := cover_sound a _ _ _ _ hc.2.2 w ha
      simpa [StateAccept, step, walk_append, walk] using hh

theorem step_phase_lt (p : Program) (hp : 0 < p.length) (s : State)
    (hi : s.phase < p.length) : (step p s).phase < p.length := by
  cases s with
  | mk w i =>
    cases w with
    | nil => exact hi
    | cons b w => exact Nat.mod_lt _ hp

theorem machine_nonhalting (p : Program) (a : DFA) (g : Array Cover)
    (h : MachineOK p a g) (s : State) (hi : s.phase < p.length)
    (ha : StateAccept a s) : Nonhalting p s := by
  have hinv : ∀ n, (run p n s).phase < p.length ∧ StateAccept a (run p n s) := by
    intro n
    induction n with
    | zero => exact ⟨hi,ha⟩
    | succ n ih =>
      exact ⟨step_phase_lt p h.1 _ ih.1, machine_step_accept p a g h _ ih.1 ih.2⟩
  intro n hempty
  rcases hinv n with ⟨hn,ha'⟩
  have hf := (h.2 ⟨(run p n s).phase,hn⟩).1
  have ht : a.accept (a.start (run p n s).phase) = true := by
    simpa [StateAccept, hempty, walk] using ha'
  rw [hf] at ht
  contradiction

end CyclicTag
