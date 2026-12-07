import CyclicTag.Exact
import CyclicTag.FixedCensus.Aggregate.Census
import CyclicTag.FixedCensus.Long1891.Proof
import CyclicTag.Frontier.P01011_0_1.Proof
import CyclicTag.Frontier.P01_0_1101.Proof
import CyclicTag.Frontier.P1011_00_1.Proof
import CyclicTag.Frontier.P10_1011_0.Proof
import CyclicTag.Frontier.P11010_1_0.Proof

namespace CyclicTag.Results

open FixedCensus.Aggregate

theorem size_ten_exceptions_nonhalting (p : Program) (h : p ∈ openPrograms) :
    Nonhalting p (initial [true]) := by
  simp only [openPrograms, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact Frontier.P01011_0_1.nonhalting_01011_0_1
  · exact Frontier.P01_0_1101.nonhalting_01_0_1101
  · exact Frontier.P1011_00_1.nonhalting_1011_00_1
  · exact Frontier.P10_1011_0.nonhalting_1011_0_10
  · exact Frontier.P10_1011_0.nonhalting_10_1011_0
  · exact Frontier.P11010_1_0.nonhalting_11010_1_0
  · exact Frontier.P01_0_1101.nonhalting_1101_01_0
  · exact Frontier.P01011_0_1.nonhalting_1_01011_0
  · exact Frontier.P1011_00_1.nonhalting_1_1011_00

/-- The maximum first halting time at fixed size ten, starting with the single bit one. -/
theorem fixed_10 : ExactFixedValue 10 1626862 := by
  constructor
  · intro p hp hs n hn
    by_cases h : p ∈ openPrograms
    · exact False.elim (nonhalting_not_haltsAt _ _ _ (size_ten_exceptions_nonhalting p h) hn)
    · exact bounded_except p hp hs h n hn
  · exact ⟨FixedCensus.Long1891.prog, by decide, by decide, FixedCensus.Long1891.halts⟩

#print axioms fixed_10
end CyclicTag.Results
