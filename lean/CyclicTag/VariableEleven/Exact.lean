import CyclicTag.FixedFound.Size10.Exact
import CyclicTag.VariableEleven.Cover00
import CyclicTag.VariableEleven.Cover01
import CyclicTag.VariableEleven.Cover10
import CyclicTag.VariableEleven.Cover11
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.VariableEleven
theorem exact_value : ExactValue 11 1626862 := by
  obtain ⟨p, hp, hs, ht⟩ := FixedFound.Size10.exact_value.2
  refine ⟨upper FixedFound.Size10.exact_value.1 ?_, p, [true], hp, ?_, ht⟩
  · intro a b; cases a <;> cases b
    · exact cover00
    · exact cover01
    · exact cover10
    · exact cover11
  · simp [size, fixedSize] at hs ⊢; omega
end CyclicTag.VariableEleven
