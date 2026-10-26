import CyclicTag.Enumeration

namespace CyclicTag

theorem run_succ_start (p : Program) (n : Nat) (s : State) :
    run p (n+1) s = run p n (step p s) := by
  have h := run_add p 1 n s
  simpa [Nat.add_comm 1 n, run] using h

def exactCheck (p : Program) : Nat → State → Bool
  | 0, s => s.word.isEmpty
  | n+1, s => !s.word.isEmpty && exactCheck p n (step p s)

theorem exactCheck_sound (p : Program) (n : Nat) (s : State)
    (h : exactCheck p n s = true) : HaltsAt p s n := by
  induction n generalizing s with
  | zero =>
    refine ⟨List.isEmpty_iff.mp h, ?_⟩
    intro m hm
    omega
  | succ n ih =>
    simp only [exactCheck, Bool.and_eq_true] at h
    have hs : s.word ≠ [] := by
      intro he
      simp [he] at h
    have hn := ih (step p s) h.2
    refine ⟨?_,?_⟩
    · rw [run_succ_start]
      exact hn.1
    · intro m hm
      cases m with
      | zero => exact hs
      | succ m =>
        rw [run_succ_start]
        exact hn.2 m (Nat.lt_of_succ_lt_succ hm)

def ExactValue (n value : Nat) : Prop :=
  UpperBound n value ∧ ∃ p w, p ≠ [] ∧ size p w = n ∧ HaltsAt p (initial w) value

def ExactFixedValue (n value : Nat) : Prop :=
  FixedUpperBound n value ∧ ∃ p, p ≠ [] ∧ fixedSize p = n ∧ HaltsAt p (initial [true]) value

theorem exactValue_of_checks (registry : Array VerifiedInvariant) (certs : Array Certificate)
    (n value : Nat) (p : Program) (w : Word) (hp : p ≠ []) (hn : size p w = n)
    (hall : checkAll registry certs value n = true)
    (hw : exactCheck p value (initial w) = true) : ExactValue n value := by
  exact ⟨checkAll_sound registry certs value n hall, p, w, hp, hn, exactCheck_sound p value _ hw⟩

theorem exactFixedValue_of_checks (registry : Array VerifiedInvariant) (certs : Array Certificate)
    (n value : Nat) (p : Program) (hp : p ≠ []) (hn : fixedSize p = n)
    (hall : checkAllFixed registry certs value n = true)
    (hw : exactCheck p value (initial [true]) = true) : ExactFixedValue n value := by
  exact ⟨checkAllFixed_sound registry certs value n hall, p, hp, hn, exactCheck_sound p value _ hw⟩

end CyclicTag

namespace CyclicTag

theorem ExactValue.unique {n a b : Nat} (ha : ExactValue n a) (hb : ExactValue n b) : a = b := by
  rcases ha.2 with ⟨pa,wa,hpa,hna,hta⟩
  rcases hb.2 with ⟨pb,wb,hpb,hnb,htb⟩
  exact Nat.le_antisymm (hb.1 pa wa hpa hna a hta) (ha.1 pb wb hpb hnb b htb)

theorem ExactFixedValue.unique {n a b : Nat} (ha : ExactFixedValue n a)
    (hb : ExactFixedValue n b) : a = b := by
  rcases ha.2 with ⟨pa,hpa,hna,hta⟩
  rcases hb.2 with ⟨pb,hpb,hnb,htb⟩
  exact Nat.le_antisymm (hb.1 pa hpa hna a hta) (ha.1 pb hpb hnb b htb)

end CyclicTag

namespace CyclicTag

theorem exactValue_of_supplier (registry : Array VerifiedInvariant) (pick : List Symbol → Certificate)
    (n value : Nat) (p : Program) (w : Word) (hp : p ≠ []) (hn : size p w = n)
    (hall : checkAllUsing registry pick value n = true)
    (hw : exactCheck p value (initial w) = true) : ExactValue n value :=
  ⟨checkAllUsing_sound registry pick value n hall, p, w, hp, hn, exactCheck_sound p value _ hw⟩

theorem exactFixedValue_of_supplier (registry : Array VerifiedInvariant) (pick : List Symbol → Certificate)
    (n value : Nat) (p : Program) (hp : p ≠ []) (hn : fixedSize p = n)
    (hall : checkAllFixedUsing registry pick value n = true)
    (hw : exactCheck p value (initial [true]) = true) : ExactFixedValue n value :=
  ⟨checkAllFixedUsing_sound registry pick value n hall, p, hp, hn, exactCheck_sound p value _ hw⟩

end CyclicTag
