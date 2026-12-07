import CyclicTag.ProofRecords

namespace CyclicTag.VariableEleven

inductive Entry where
  | cert (c : Certificate)
  | record (r : BoundRecord)
  deriving Inhabited

def test (a b : Bool) (raw : List Symbol) (e : Entry) : Bool :=
  let (v,p) := decode raw
  if p.isEmpty then true else
  match e with
  | .cert c => checkBound #[] p (a::b::v) 1626862 c
  | .record r => checkRecord r p (a::b::v) 1626862

def block (a b : Bool) (pre : List Symbol) (rows : Array Entry) : Bool :=
  (codes 5).all (fun suf => test a b (pre ++ suf) (rows.getD (rank suf) default))

theorem upper (short : FixedUpperBound 10 1626862)
    (blocks : ∀ a b, ∀ pre ∈ codes 4, ∃ rows, block a b pre rows = true) :
    UpperBound 11 1626862 := by
  intro p w hp hs t ht
  cases w with
  | nil => exact Nat.le_trans (first_halt_le_of_empty _ _ 0 _ rfl ht) (by decide)
  | cons a v =>
    cases v with
    | nil =>
      cases a with
      | false => exact Nat.le_trans (first_halt_le_of_empty _ _ 1 _ rfl ht) (by decide)
      | true =>
        apply short p hp _ t ht
        simp [size, fixedSize] at hs ⊢
        omega
    | cons b v =>
      let raw := encode p v
      have len : raw.length = 9 := by
        rw [encode_length]; simp [size] at hs ⊢; omega
      have hpre : raw.take 4 ∈ codes 4 := (mem_codes_iff _ _).mpr (by simp [len])
      have hsuf : raw.drop 4 ∈ codes 5 := (mem_codes_iff _ _).mpr (by simp [len])
      obtain ⟨rows, ok⟩ := blocks a b _ hpre
      have h := List.all_eq_true.mp ok _ hsuf
      simp only [List.take_append_drop, raw, test, decode_encode] at h
      have he : p.isEmpty = false := by cases p <;> simp_all
      rw [he] at h
      cases e : rows.getD (rank (raw.drop 4)) default with
      | cert c =>
        exact checkBound_sound #[] p _ _ c (by simpa [raw, e] using h) t ht
      | record r =>
        exact checkRecord_sound r p _ _ (by simpa [raw, e] using h) t ht
end CyclicTag.VariableEleven
