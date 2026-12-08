import CyclicTag.SizeTwelve.FixedWitness.Proof
import CyclicTag.SizeTwelve.LongWitness.Proof
import CyclicTag.FixedEleven.Lower

namespace CyclicTag.SizeTwelve

theorem fixed_lower_bound {v : Nat} (h : ExactFixedValue 12 v) : 6328 ≤ v :=
  h.1 FixedWitness.prog (by decide) (by decide) _ FixedWitness.halts

/-- The extra symbol in the variable-input convention pays for the starting `1`. -/
theorem fixedUpper_of_variable {n v : Nat} (h : UpperBound (n + 1) v) : FixedUpperBound n v := by
  intro p hp hs t ht
  apply h p [true] hp _ t ht
  simp [fixedSize, size] at hs ⊢
  omega

theorem variable_lower_bound {v : Nat} (h : ExactValue 12 v) : 1859166 ≤ v :=
  fixedUpper_of_variable (n := 11) h.1 FixedEleven.Witness.prog (by decide) (by decide) _
    FixedEleven.Witness.halts

theorem long_input_witness : ∃ p w, p ≠ [] ∧ size p w = 12 ∧ w.length = 2 ∧
    HaltsAt p (initial w) 1626864 :=
  ⟨LongWitness.prog, LongWitness.w, by decide, by decide, by decide, LongWitness.halts⟩

#print axioms fixed_lower_bound
#print axioms variable_lower_bound
#print axioms long_input_witness
end CyclicTag.SizeTwelve
