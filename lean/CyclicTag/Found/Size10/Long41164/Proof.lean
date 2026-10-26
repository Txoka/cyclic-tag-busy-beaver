import CyclicTag.Found.Size10.Long41164.Segments0000
set_option maxHeartbeats 0
set_option maxRecDepth 1000000
namespace CyclicTag.Found.Size10.Long41164
noncomputable def join0_0 : RunRecord prog := RunRecord.append segment0 segment1 rfl
noncomputable def join1_0 : RunRecord prog := RunRecord.append join0_0 segment2 rfl
noncomputable def fullRun : RunRecord prog := join1_0
theorem time_eq : fullRun.time=716 := by decide +kernel
theorem halts : HaltsAt prog (initial inputWord) 717 := by
  have hr := fullRun.valid
  have hf : fullRun.first=initial inputWord := rfl
  rw [hf] at hr
  have ht := halt_after_last prog (initial inputWord) fullRun.last fullRun.time hr (by decide +kernel) (by decide +kernel)
  rw [time_eq] at ht
  exact ht
noncomputable def boundRecord : BoundRecord := BoundRecord.ofHalts prog inputWord 717 halts
#print axioms halts
end CyclicTag.Found.Size10.Long41164
