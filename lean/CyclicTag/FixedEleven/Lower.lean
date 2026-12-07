import CyclicTag.FixedEleven.Witness.Proof

namespace CyclicTag.FixedEleven

theorem lower_bound {value : Nat} (exact : ExactFixedValue 11 value) : 1859166 ≤ value :=
  exact.1 Witness.prog (by decide) (by decide) _ Witness.halts

end CyclicTag.FixedEleven
