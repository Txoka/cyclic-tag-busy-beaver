import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def records0 : Array (Option BoundRecord) := #[none]
noncomputable def chunk0 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records0.getD (rank (s.drop 5)) none) 6 ([.zero,.zero,.zero,.zero,.zero] ++ suf))
theorem chunk0_ok : chunk0 = true := by decide +kernel
end CyclicTag.Found.Size5
