import CyclicTag.Exact
namespace CyclicTag

/-- A checked finite run, suitable for balanced composition of checkpoints. -/
structure RunRecord (p : Program) where
  first : State
  last : State
  time : Nat
  valid : run p time first=last

def RunRecord.append {p : Program} (a b : RunRecord p) (join : a.last=b.first) : RunRecord p :=
  ⟨a.first,b.last,a.time+b.time,by rw [run_add,a.valid,join,b.valid]⟩

theorem halt_after_last (p : Program) (s last : State) (before : Nat)
    (hr : run p before s=last) (hn : last.word≠[]) (he : (step p last).word=[]) :
    HaltsAt p s (before+1) := by
  refine ⟨?_,?_⟩
  · rw [run,hr]
    exact he
  · intro m hm hempty
    have hmle : m≤before := by omega
    have hs : run p m s=⟨[],(run p m s).phase⟩ := by
      cases hh : run p m s with
      | mk w i => simp_all
    have hsum : m+(before-m)=before := by omega
    have hrun := run_add p m (before-m) s
    rw [hsum,hr,hs,run_empty] at hrun
    have hw := congrArg State.word hrun
    exact hn hw

/-- Each record carries a kernel-checked proof, independent of the discovery algorithm. -/
structure BoundRecord where
  p : Program
  w : Word
  bound : Nat
  valid : ∀ n, HaltsAt p (initial w) n → n≤bound

def BoundRecord.ofCertificate (registry : Array VerifiedInvariant) (p : Program) (w : Word)
    (bound : Nat) (c : Certificate) (h : checkBound registry p w bound c=true) : BoundRecord :=
  ⟨p,w,bound,checkBound_sound registry p w bound c h⟩

def BoundRecord.ofHalts (p : Program) (w : Word) (time : Nat)
    (h : HaltsAt p (initial w) time) : BoundRecord :=
  ⟨p,w,time,fun n hn => first_halt_le_of_empty p (initial w) time n h.1 hn⟩

def checkRecord (r : BoundRecord) (p : Program) (w : Word) (bound : Nat) : Bool :=
  decide (r.p=p) && decide (r.w=w) && decide (r.bound≤bound)

theorem checkRecord_sound (r : BoundRecord) (p : Program) (w : Word) (bound : Nat)
    (h : checkRecord r p w bound=true) : ∀ n, HaltsAt p (initial w) n → n≤bound := by
  simp only [checkRecord,Bool.and_eq_true] at h
  have hp : r.p=p := of_decide_eq_true h.1.1
  have hw : r.w=w := of_decide_eq_true h.1.2
  have hb : r.bound≤bound := of_decide_eq_true h.2
  have hv := r.valid
  rw [hp,hw] at hv
  intro n hn
  exact Nat.le_trans (hv n hn) hb

def checkRecordCode (pick : List Symbol → Option BoundRecord) (bound : Nat) (s : List Symbol) : Bool :=
  let (w,p) := decode s
  if p.isEmpty then true else
    match pick s with
    | none => false
    | some r => checkRecord r p w bound

def checkAllRecords (pick : List Symbol → Option BoundRecord) (bound size : Nat) : Bool :=
  (codes size).all (checkRecordCode pick bound)

theorem checkAllRecords_sound (pick : List Symbol → Option BoundRecord) (bound n : Nat)
    (h : checkAllRecords pick bound n=true) : UpperBound n bound := by
  intro p w hp hn
  have hm : encode p w∈codes n := by rw [← hn,← encode_length]; exact mem_codes _
  have hc := List.all_eq_true.mp h _ hm
  have he : p.isEmpty=false := by cases p <;> simp_all
  simp only [checkRecordCode,decode_encode,he,Bool.false_eq_true,ite_false] at hc
  cases hr : pick (encode p w) with
  | none => simp [hr] at hc
  | some r => exact checkRecord_sound r p w bound (by simpa only [hr] using hc)
end CyclicTag
