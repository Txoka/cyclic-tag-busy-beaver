import CyclicTag.PassAutomata

namespace CyclicTag

structure FactorMatch where
  index : Nat
  offset : Nat
  deriving Inhabited

abbrev Factors := Array (Nat × Word)

def MatchOK (p : Program) (fs : Factors) (i : Nat) (w : Word) (m : FactorMatch) : Prop :=
  let v := fs.getD m.index default
  m.index < fs.size ∧ m.offset ≤ w.length ∧ (i + m.offset) % p.length = v.1 ∧
  (w.drop m.offset).take v.2.length = v.2

instance (p : Program) (fs : Factors) (i : Nat) (w : Word) (m : FactorMatch) :
    Decidable (MatchOK p fs i w m) := by unfold MatchOK; infer_instance

def FactorOK (p : Program) (fs : Factors) (table : Array FactorMatch) : Prop :=
  0 < p.length ∧ ∀ q : Fin fs.size,
    let v := fs.getD q.val default
    v.2 ≠ [] ∧ v.1 < p.length ∧ ∀ f : Fin p.length,
      MatchOK p fs f.val (sweep p v.1 v.2).word
        (table.getD (q.val * p.length + f.val) default)

instance (p : Program) (fs : Factors) (table : Array FactorMatch) :
    Decidable (FactorOK p fs table) := by unfold FactorOK; infer_instance

theorem sweep_append (p : Program) (i : Nat) (u v : Word) :
    sweep p i (u ++ v) =
      let a := sweep p i u
      let b := sweep p a.phase v
      ⟨a.word ++ b.word, b.phase⟩ := by
  induction u generalizing i with
  | nil => simp [sweep]
  | cons b u ih => simp [sweep, ih, List.append_assoc]

theorem sweep_phase (p : Program) (i : Nat) (hi : i < p.length) (w : Word) :
    (sweep p i w).phase = (i + w.length) % p.length := by
  induction w generalizing i with
  | nil => simp [sweep, Nat.mod_eq_of_lt hi]
  | cons b w ih =>
    simp only [sweep, List.length_cons]
    rw [ih _ (Nat.mod_lt _ (by omega)), Nat.mod_add_mod]
    congr 1
    omega

theorem match_decompose (p : Program) (fs : Factors) (i : Nat) (w : Word) (m : FactorMatch)
    (h : MatchOK p fs i w m) :
    ∃ (q : Fin fs.size) (pre post : Word),
      w = pre ++ (fs.getD q.val default).2 ++ post ∧
      (i + pre.length) % p.length = (fs.getD q.val default).1 := by
  rcases h with ⟨hq, hlen, hphase, htake⟩
  let pre := w.take m.offset
  let suf := w.drop m.offset
  let v := fs.getD m.index default
  refine ⟨⟨m.index, hq⟩, pre, suf.drop v.2.length, ?_, ?_⟩
  · have hmid : suf.take v.2.length = v.2 := htake
    have hcat := List.take_append_drop v.2.length suf
    rw [hmid] at hcat
    change w = pre ++ v.2 ++ suf.drop v.2.length
    rw [List.append_assoc, hcat]
    exact (List.take_append_drop _ _).symm
  · simpa only [pre, List.length_take, Nat.min_eq_left hlen] using hphase

def ContainsProtected (p : Program) (fs : Factors) (s : State) : Prop :=
  ∃ (q : Fin fs.size) (pre post : Word),
    s.word = pre ++ (fs.getD q.val default).2 ++ post ∧
    (s.phase + pre.length) % p.length = (fs.getD q.val default).1

theorem protected_pass_nonhalting (p : Program) (fs : Factors) (ms : Array FactorMatch)
    (ok : FactorOK p fs ms) (s : State) (hi : s.phase < p.length)
    (ha : ContainsProtected p fs s) : Nonhalting p s := by
  apply sweep_invariant_nonhalting p s
    (fun s => s.phase < p.length ∧ ContainsProtected p fs s) ⟨hi, ha⟩
  · intro t ⟨_, q, pre, post, h, _⟩ he
    rw [he] at h
    simp at h
    exact (ok.2 q).1 (by simpa using h.2.1)
  · intro t ⟨ht, q, pre, post, hw, hp⟩
    let out := sweep p t.phase t.word
    have hout : out.phase < p.length := sweep_phase_lt p ok.1 _ ht _
    refine ⟨hout, ?_⟩
    let u := sweep p t.phase pre
    let f : Fin p.length := ⟨(out.phase + u.word.length) % p.length, Nat.mod_lt _ ok.1⟩
    have hq := (ok.2 q).2.2 f
    rcases match_decompose p fs f.val _ _ hq with ⟨r, pfx, sfx, hv, hh⟩
    let v := fs.getD q.val default
    have hu : u.phase = v.1 := (sweep_phase p t.phase ht pre).trans hp
    have ho : out.word = u.word ++ (sweep p v.1 v.2).word ++
        (sweep p (sweep p v.1 v.2).phase post).word := by
      change (sweep p t.phase t.word).word = _
      rw [hw, sweep_append, sweep_append]
      change u.word ++ (sweep p u.phase v.2).word ++
        (sweep p (sweep p u.phase v.2).phase post).word = _
      rw [hu]
    refine ⟨r, u.word ++ pfx, sfx ++ (sweep p (sweep p v.1 v.2).phase post).word, ?_, ?_⟩
    · change out.word = _
      rw [ho, hv]
      simp only [List.append_assoc]
    · change (out.phase + (u.word ++ pfx).length) % p.length = _
      simpa only [f, List.length_append, Nat.mod_add_mod, Nat.add_assoc] using hh


def FactorRowOK (p : Program) (fs : Factors) (ms : Array FactorMatch) (idx : Nat) : Prop :=
  let v := fs.getD idx default
  v.2 ≠ [] ∧ v.1 < p.length ∧ ∀ f : Fin p.length,
    MatchOK p fs f.val (sweep p v.1 v.2).word
      (ms.getD (idx * p.length + f.val) default)

instance (p : Program) (fs : Factors) (ms : Array FactorMatch) (idx : Nat) :
    Decidable (FactorRowOK p fs ms idx) := by unfold FactorRowOK; infer_instance

def factorRow (p : Program) (fs : Factors) (ms : Array FactorMatch) (idx : Nat) : Bool :=
  decide (FactorRowOK p fs ms idx)

theorem factorOK_of_checks (p : Program) (fs : Factors) (ms : Array FactorMatch)
    (hp : 0 < p.length)
    (rows : checkRange (factorRow p fs ms) 0 fs.size = true) : FactorOK p fs ms := by
  refine ⟨hp, ?_⟩
  intro j
  have h := checkRange_sound rows j.isLt
  simp only [Nat.zero_add, factorRow] at h
  exact of_decide_eq_true h

theorem certified_factor_nonhalting (p : Program) (w : Word) (entry : Nat)
    (fs : Factors) (ms : Array FactorMatch) (m : FactorMatch)
    (ok : FactorOK p fs ms)
    (hp : (run p entry (initial w)).phase < p.length)
    (hm : MatchOK p fs (run p entry (initial w)).phase (run p entry (initial w)).word m) :
    Nonhalting p (initial w) :=
  nonhalting_of_later p (initial w) entry
    (protected_pass_nonhalting p fs ms ok _ hp (match_decompose p fs _ _ m hm))

end CyclicTag
