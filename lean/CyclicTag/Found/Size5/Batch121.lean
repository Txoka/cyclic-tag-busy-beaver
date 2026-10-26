import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def records121 : Array (Option BoundRecord) := #[none]
noncomputable def chunk121 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records121.getD (rank (s.drop 5)) none) 6 ([.one,.one,.one,.one,.one] ++ suf))
theorem chunk121_ok : chunk121 = true := by decide +kernel
end CyclicTag.Found.Size5
