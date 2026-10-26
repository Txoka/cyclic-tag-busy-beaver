import CyclicTag.Found.Size3.Long22.Segments0000
set_option maxHeartbeats 0
set_option maxRecDepth 1000000
namespace CyclicTag.Found.Size3.Long22
noncomputable def fullRun : RunRecord prog := segment0
theorem time_eq : fullRun.time=1 := by decide +kernel
theorem halts : HaltsAt prog (initial inputWord) 2 := by
  have hr := fullRun.valid
  have hf : fullRun.first=initial inputWord := rfl
  rw [hf] at hr
  have ht := halt_after_last prog (initial inputWord) fullRun.last fullRun.time hr (by decide +kernel) (by decide +kernel)
  rw [time_eq] at ht
  exact ht
noncomputable def boundRecord : BoundRecord := BoundRecord.ofHalts prog inputWord 2 halts
#print axioms halts
end CyclicTag.Found.Size3.Long22
