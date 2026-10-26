import CyclicTag.OneHotSize
import CyclicTag.ZFCQuotient
namespace CyclicTag.ZFCMachine
noncomputable def initialTag : List Nat := [0,0,0,0,1,1,1,1]
noncomputable def sourceInitial : List (Fin 3270) := [0,0,0,0,1075,1075,1075,1075].map (Fin.ofNat 3270)
theorem initial_preserved : sourceInitial.map ZFCQuotient.h = initialTag := by decide +kernel
noncomputable def compiledWord : Word := OneHot.encode 2304 initialTag
noncomputable def compiledProgram : Program := OneHot.program 2304 ZFCQuotient.q
/-- This proves the exact size of the explicitly defined compilation, not its ZFC semantics. -/
theorem compiled_size : size compiledProgram compiledWord = 36202752 := by
  exact OneHot.size_of_counts 2304 ZFCQuotient.q initialTag 8 15701
    (by decide +kernel) ZFCQuotient.output_symbols
#print axioms compiled_size
end CyclicTag.ZFCMachine
