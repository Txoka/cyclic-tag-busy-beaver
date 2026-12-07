import CyclicTag.FixedCensusCheck

namespace CyclicTag.FixedCensusCheck

/-- Close the exceptions of a fixed-input upper bound and exhibit a maximizing program.
    The witness itself also resolves an exception if it occurs in the census. -/
theorem exact_of_holdouts {n bound value : Nat} {exceptions : List Program}
    (census : ∀ p, p ≠ [] → fixedSize p = n → p ∉ exceptions →
      ∀ t, HaltsAt p (initial [true]) t → t ≤ bound)
    (leValue : bound ≤ value)
    (witness : Program) (nonempty : witness ≠ []) (size : fixedSize witness = n)
    (halts : HaltsAt witness (initial [true]) value)
    (rows : List {p : Program // p ∈ exceptions ∧ Classified p value})
    (covered : exceptions.all (fun p => decide (p = witness ∨ p ∈ rows.map Subtype.val)) = true) :
    ExactFixedValue n value := by
  refine ⟨?_, witness, nonempty, size, halts⟩
  intro p hp hs t ht
  by_cases hole : p ∈ exceptions
  · have h := of_decide_eq_true (List.all_eq_true.mp covered p hole)
    rcases h with rfl | inRows
    · exact first_halt_le_of_empty _ _ _ _ halts.1 ht
    · obtain ⟨row, _, rfl⟩ := List.mem_map.mp inRows
      exact classified_bound row.property.2 ht
  · exact Nat.le_trans (census p hp hs hole t ht) leValue

end CyclicTag.FixedCensusCheck
