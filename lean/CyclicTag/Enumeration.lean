import CyclicTag.Checker

namespace CyclicTag

inductive Symbol where
  | zero | one | separator
  deriving DecidableEq, Repr, Inhabited

def bitCode : Word → List Symbol
  | [] => []
  | false :: w => .zero :: bitCode w
  | true :: w => .one :: bitCode w

@[simp] theorem bitCode_length (w : Word) : (bitCode w).length = w.length := by
  induction w with
  | nil => rfl
  | cons b w ih => cases b <;> simp [bitCode, ih]

def ruleCode : Program → List Symbol
  | [] => []
  | w::p => .separator :: (bitCode w ++ ruleCode p)

def encode (p : Program) (w : Word) : List Symbol := bitCode w ++ ruleCode p

def decode : List Symbol → Word × Program
  | [] => ([],[])
  | .zero :: s => let r := decode s; (false :: r.1, r.2)
  | .one :: s => let r := decode s; (true :: r.1, r.2)
  | .separator :: s => let r := decode s; ([],r.1 :: r.2)

theorem decode_bits (w : Word) (s : List Symbol) :
    decode (bitCode w ++ s) = (w ++ (decode s).1, (decode s).2) := by
  induction w with
  | nil => rfl
  | cons b w ih =>
    cases b <;> simp [bitCode, decode, ih]

theorem decode_rules (p : Program) : decode (ruleCode p) = ([],p) := by
  induction p with
  | nil => rfl
  | cons w p ih => simp [ruleCode, decode, decode_bits, ih]

@[simp] theorem decode_encode (p : Program) (w : Word) :
    decode (encode p w) = (w,p) := by
  simp [encode, decode_bits, decode_rules]

theorem ruleCode_length (p : Program) :
    (ruleCode p).length = p.length + (p.map List.length).sum := by
  induction p with
  | nil => rfl
  | cons w p ih =>
    simp [ruleCode, ih]
    omega

@[simp] theorem encode_length (p : Program) (w : Word) :
    (encode p w).length = size p w := by
  simp [encode, ruleCode_length, size, Nat.add_assoc]

def codes : Nat → List (List Symbol)
  | 0 => [[]]
  | n+1 => (codes n).flatMap (fun s => [.zero::s, .one::s, .separator::s])

theorem mem_codes (s : List Symbol) : s ∈ codes s.length := by
  induction s with
  | nil => simp [codes]
  | cons b s ih =>
    apply List.mem_flatMap.mpr
    refine ⟨s,ih,?_⟩
    cases b <;> simp

def digit : Symbol → Nat
  | .zero => 0
  | .one => 1
  | .separator => 2

def rank : List Symbol → Nat
  | [] => 0
  | b::s => digit b + 3*rank s

def checkCode (registry : Array VerifiedInvariant) (certs : Array Certificate)
    (bound : Nat) (s : List Symbol) : Bool :=
  let (w,p) := decode s
  if p.isEmpty then true
  else match certs[rank s]? with
    | none => false
    | some c => checkBound registry p w bound c

def checkAll (registry : Array VerifiedInvariant) (certs : Array Certificate)
    (bound n : Nat) : Bool := (codes n).all (checkCode registry certs bound)

def UpperBound (n bound : Nat) : Prop :=
  ∀ (p : Program) (w : Word), p ≠ [] → size p w = n →
    ∀ t, HaltsAt p (initial w) t → t ≤ bound

def FixedUpperBound (n bound : Nat) : Prop :=
  ∀ p : Program, p ≠ [] → fixedSize p = n →
    ∀ t, HaltsAt p (initial [true]) t → t ≤ bound

theorem checkCode_sound (registry : Array VerifiedInvariant) (certs : Array Certificate)
    (bound : Nat) (p : Program) (w : Word) (hp : p ≠ [])
    (h : checkCode registry certs bound (encode p w) = true) :
    ∀ t, HaltsAt p (initial w) t → t ≤ bound := by
  have he : p.isEmpty = false := by cases p <;> simp_all
  simp only [checkCode, decode_encode, he, Bool.false_eq_true, ite_false] at h
  cases hc : certs[rank (encode p w)]? with
  | none => simp [hc] at h
  | some c =>
    simp only [hc] at h
    exact checkBound_sound registry p w bound c h

theorem checkAll_sound (registry : Array VerifiedInvariant) (certs : Array Certificate)
    (bound n : Nat) (h : checkAll registry certs bound n = true) : UpperBound n bound := by
  intro p w hp hn
  apply checkCode_sound registry certs bound p w hp
  have hm : encode p w ∈ codes n := by
    rw [← hn, ← encode_length]
    exact mem_codes _
  exact List.all_eq_true.mp h _ hm

def checkFixedCode (registry : Array VerifiedInvariant) (certs : Array Certificate)
    (bound : Nat) (s : List Symbol) : Bool :=
  let (w,p) := decode s
  if w.isEmpty && !p.isEmpty then
    match certs[rank (.one::s)]? with
    | none => false
    | some c => checkBound registry p [true] bound c
  else true

def checkAllFixed (registry : Array VerifiedInvariant) (certs : Array Certificate)
    (bound n : Nat) : Bool := (codes n).all (checkFixedCode registry certs bound)

theorem checkAllFixed_sound (registry : Array VerifiedInvariant) (certs : Array Certificate)
    (bound n : Nat) (h : checkAllFixed registry certs bound n = true) :
    FixedUpperBound n bound := by
  intro p hp hn
  have hm : encode p [] ∈ codes n := by
    have hl : (encode p []).length = n := by simpa [size, fixedSize] using hn
    rw [← hl]
    exact mem_codes _
  have hc := List.all_eq_true.mp h _ hm
  have he : p.isEmpty = false := by cases p <;> simp_all
  simp only [checkFixedCode, decode_encode, List.isEmpty_nil, he, Bool.not_false,
    Bool.and_self, ite_true] at hc
  cases hg : certs[rank (.one :: encode p [])]? with
  | none => simp [hg] at hc
  | some c =>
    simp only [hg] at hc
    exact checkBound_sound registry p [true] bound c hc

end CyclicTag

namespace CyclicTag

theorem length_of_mem_codes {n : Nat} {s : List Symbol} (h : s ∈ codes n) : s.length = n := by
  induction n generalizing s with
  | zero => simp [codes] at h; subst s; rfl
  | succ n ih =>
    simp only [codes, List.mem_flatMap] at h
    rcases h with ⟨w,hw,hs⟩
    have hl := ih hw
    simp at hs
    rcases hs with hs | hs | hs <;> subst s <;> simp [hl]

theorem mem_codes_iff (s : List Symbol) (n : Nat) : s ∈ codes n ↔ s.length = n := by
  constructor
  · exact length_of_mem_codes
  · intro h; rw [← h]; exact mem_codes s

theorem all_of_chunks (f : List Symbol → Bool) (n d : Nat)
    (h : (codes d).all (fun pre => (codes n).all (fun suf => f (pre++suf))) = true) :
    (codes (n+d)).all f = true := by
  apply List.all_eq_true.mpr
  intro s hs
  have hl := length_of_mem_codes hs
  have hd : d ≤ s.length := by omega
  have hp : s.take d ∈ codes d := by
    apply (mem_codes_iff _ _).mpr
    simp [List.length_take, Nat.min_eq_left hd]
  have ht : s.drop d ∈ codes n := by
    apply (mem_codes_iff _ _).mpr
    simp [List.length_drop, hl]
  have hh := List.all_eq_true.mp h _ hp
  have he := List.all_eq_true.mp hh _ ht
  simpa using he

theorem fixedUpper_of_variable (n bound : Nat) (h : UpperBound (n+1) bound) :
    FixedUpperBound n bound := by
  intro p hp hn
  apply h p [true] hp
  simp [size, fixedSize] at *
  omega

end CyclicTag

namespace CyclicTag

/-- A certificate supplier is untrusted; every supplied certificate is checked. -/
def checkCodeUsing (registry : Array VerifiedInvariant) (pick : List Symbol → Certificate)
    (bound : Nat) (s : List Symbol) : Bool :=
  let (w,p) := decode s
  if p.isEmpty then true else checkBound registry p w bound (pick s)

def checkFixedCodeUsing (registry : Array VerifiedInvariant) (pick : List Symbol → Certificate)
    (bound : Nat) (s : List Symbol) : Bool :=
  let (w,p) := decode s
  if w.isEmpty && !p.isEmpty then checkBound registry p [true] bound (pick (.one::s))
  else true

def checkAllUsing (registry : Array VerifiedInvariant) (pick : List Symbol → Certificate)
    (bound n : Nat) : Bool := (codes n).all (checkCodeUsing registry pick bound)

def checkAllFixedUsing (registry : Array VerifiedInvariant) (pick : List Symbol → Certificate)
    (bound n : Nat) : Bool := (codes n).all (checkFixedCodeUsing registry pick bound)

theorem checkAllUsing_sound (registry : Array VerifiedInvariant) (pick : List Symbol → Certificate)
    (bound n : Nat) (h : checkAllUsing registry pick bound n = true) : UpperBound n bound := by
  intro p w hp hn
  have hm : encode p w ∈ codes n := by
    rw [← hn, ← encode_length]
    exact mem_codes _
  have hc := List.all_eq_true.mp h _ hm
  have he : p.isEmpty = false := by cases p <;> simp_all
  simp only [checkCodeUsing, decode_encode, he, Bool.false_eq_true, ite_false] at hc
  exact checkBound_sound registry p w bound _ hc

theorem checkAllFixedUsing_sound (registry : Array VerifiedInvariant) (pick : List Symbol → Certificate)
    (bound n : Nat) (h : checkAllFixedUsing registry pick bound n = true) : FixedUpperBound n bound := by
  intro p hp hn
  have hm : encode p [] ∈ codes n := by
    have hl : (encode p []).length = n := by simpa [size, fixedSize] using hn
    rw [← hl]
    exact mem_codes _
  have hc := List.all_eq_true.mp h _ hm
  have he : p.isEmpty = false := by cases p <;> simp_all
  simp only [checkFixedCodeUsing, decode_encode, List.isEmpty_nil, he, Bool.not_false,
    Bool.and_self, ite_true] at hc
  exact checkBound_sound registry p [true] bound _ hc

end CyclicTag
