import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def records108 : Array (Option BoundRecord) := #[none]
noncomputable def chunk108 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records108.getD (rank (s.drop 5)) none) 6 ([.zero,.zero,.zero,.one,.one] ++ suf))
theorem chunk108_ok : chunk108 = true := by decide +kernel
end CyclicTag.Found.Size5
