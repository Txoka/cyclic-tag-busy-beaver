import CyclicTag.FixedCensusCheck
open CyclicTag CyclicTag.FixedCensusCheck

namespace CyclicTag.TestInputs

-- A complete census at size one consists of the one empty appendant.
private def emptyRow : Record := ⟨[[]], .halt 1, exactCheck_sound _ _ _ (by decide)⟩

theorem oneBound : FixedUpperBound 1 1 := by
  intro p hp hs t ht
  apply classified_bound (classified_except_of_blocks [] 1 0 0 ?_ p hp hs (by simp)) ht
  intro suffix member
  obtain rfl : suffix = [] := by simpa [codes] using member
  exact ⟨#[some emptyRow], by decide⟩

-- Leave all three size-two programs open to exercise each way to resolve a holdout.
def holes : List Program := [[[false]], [[true]], [[], []]]

theorem twoExcept (p : Program) (hp : p ≠ []) (hs : fixedSize p = 2) (ho : p ∉ holes)
    (t : Nat) (ht : HaltsAt p (initial [true]) t) : t ≤ 0 := by
  apply classified_bound (classified_except_of_blocks holes 0 1 0 ?_ p hp hs ho) ht
  intro suffix member
  obtain rfl : suffix = [] := by simpa [codes] using member
  exact ⟨#[none, none, none], by decide⟩

theorem haltEmptyPair : HaltsAt [[], []] (initial [true]) 1 :=
  exactCheck_sound _ _ _ (by decide)

theorem loopOne : Nonhalting [[true]] (initial [true]) :=
  nonhalting_of_cycle _ _ 1 (by decide) (by decide) rfl

end CyclicTag.TestInputs
