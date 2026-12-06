import CyclicTag.ProofRecords

namespace CyclicTag

/-- Kernel-evaluate only small slices. Concatenation is proved without evaluating
    the union and therefore does not require the kernel to hold every row live. -/
def checkRange (test : Nat → Bool) (start count : Nat) : Bool :=
  (List.range count).all (fun j => test (start + j))

theorem checkRange_sound {test : Nat → Bool} {start count : Nat}
    (h : checkRange test start count = true) {j : Nat} (hj : j < count) :
    test (start + j) = true :=
  List.all_eq_true.mp h j (List.mem_range.mpr hj)

theorem checkRange_append {test : Nat → Bool} {start n m : Nat}
    (ha : checkRange test start n = true) (hb : checkRange test (start + n) m = true) :
    checkRange test start (n + m) = true := by
  apply List.all_eq_true.mpr
  intro j hj
  have hj' := List.mem_range.mp hj
  by_cases hn : j < n
  · exact checkRange_sound ha hn
  · have hm : j - n < m := by omega
    have hh := checkRange_sound hb hm
    rw [show start + n + (j - n) = start + j by omega] at hh
    exact hh

end CyclicTag
