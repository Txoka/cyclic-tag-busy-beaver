import CyclicTag.Found.Size4.Long43.Segments0000
set_option maxHeartbeats 0
set_option maxRecDepth 1000000
namespace CyclicTag.Found.Size4.Long43
noncomputable def entryRunJoin0_0 : RunRecord prog := RunRecord.append segment0 segment1 rfl
noncomputable def entryRun : RunRecord prog := entryRunJoin0_0
noncomputable def data : InvariantData := ⟨[[true,true]],⟨#[(0,1),(1,1)],#[false,true],#[0]⟩,#[⟨#[⟨0,0,0,1⟩,⟨1,1,1,1⟩]⟩,⟨#[⟨1,0,0,1⟩,⟨1,1,1,1⟩]⟩]⟩
noncomputable def invariant : VerifiedInvariant := { toInvariantData := data, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }
theorem nonhalting : Nonhalting prog (initial inputWord) := by
  have hn := machine_nonhalting prog invariant.a invariant.covers invariant.valid entryRun.last (by decide +kernel) (by unfold StateAccept; decide +kernel)
  have hr := entryRun.valid
  have hf : entryRun.first=initial inputWord := rfl
  rw [hf] at hr
  rw [← hr] at hn
  exact nonhalting_of_later prog (initial inputWord) entryRun.time hn
noncomputable def boundRecord : BoundRecord := ⟨prog,inputWord,0,fun n hn => False.elim (nonhalting n hn.1)⟩
#print axioms nonhalting
end CyclicTag.Found.Size4.Long43
