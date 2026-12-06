import CyclicTag.FixedCensusCheck

namespace CyclicTag.FixedCensusCheck.Test

def sampleProgram : Program := [[]]

def genuine : Record :=
  ⟨sampleProgram, .halt 1, exactCheck_sound _ _ _ (by decide +kernel)⟩

example : checkSlot [] 1 [] (some genuine) = true := by decide +kernel
example : checkSlot [] 1 [] none = false := by decide +kernel
example : checkSlot [] 0 [] (some genuine) = false := by decide +kernel
example : checkSlot [] 1 [.zero] (some genuine) = false := by decide +kernel
example : checkSlot [sampleProgram] 1 [] none = true := by decide +kernel
example : checkSlot [sampleProgram] 1 [] (some genuine) = false := by decide +kernel

end CyclicTag.FixedCensusCheck.Test
