import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size3
noncomputable def records3 : Array (Option BoundRecord) := #[none]
noncomputable def chunk3 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records3.getD (rank (s.drop 3)) none) 2 ([.zero,.one,.zero] ++ suf))
theorem chunk3_ok : chunk3 = true := by decide +kernel
end CyclicTag.Found.Size3
