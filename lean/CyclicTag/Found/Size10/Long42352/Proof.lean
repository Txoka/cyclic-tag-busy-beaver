import CyclicTag.Found.Size10.Long42352.Segments0000
set_option maxHeartbeats 0
set_option maxRecDepth 1000000
namespace CyclicTag.Found.Size10.Long42352
noncomputable def entryRun : RunRecord prog := segment0
noncomputable def cycleRunJoin0_0 : RunRecord prog := RunRecord.append segment1 segment2 rfl
noncomputable def cycleRunJoin0_1 : RunRecord prog := RunRecord.append segment3 segment4 rfl
noncomputable def cycleRunJoin1_0 : RunRecord prog := RunRecord.append cycleRunJoin0_0 cycleRunJoin0_1 rfl
noncomputable def cycleRun : RunRecord prog := cycleRunJoin1_0
theorem nonhalting : Nonhalting prog (initial inputWord) := by
  have hc : run prog cycleRun.time cycleRun.first=cycleRun.first := cycleRun.valid.trans (by decide +kernel)
  have hn := nonhalting_of_cycle prog cycleRun.first cycleRun.time (by decide +kernel) (by decide +kernel) hc
  have hj : entryRun.last=cycleRun.first := rfl
  rw [← hj] at hn
  have hr := entryRun.valid
  have hf : entryRun.first=initial inputWord := rfl
  rw [hf] at hr
  rw [← hr] at hn
  exact nonhalting_of_later prog (initial inputWord) entryRun.time hn
noncomputable def boundRecord : BoundRecord := ⟨prog,inputWord,0,fun n hn => False.elim (nonhalting n hn.1)⟩
#print axioms nonhalting
end CyclicTag.Found.Size10.Long42352
