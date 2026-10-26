import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def records94 : Array (Option BoundRecord) := #[none]
noncomputable def chunk94 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records94.getD (rank (s.drop 5)) none) 6 ([.one,.one,.one,.zero,.one] ++ suf))
theorem chunk94_ok : chunk94 = true := by decide +kernel
end CyclicTag.Found.Size5
