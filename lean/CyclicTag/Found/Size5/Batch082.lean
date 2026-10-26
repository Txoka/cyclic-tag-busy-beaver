import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def records82 : Array (Option BoundRecord) := #[none]
noncomputable def chunk82 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records82.getD (rank (s.drop 5)) none) 6 ([.one,.zero,.zero,.zero,.one] ++ suf))
theorem chunk82_ok : chunk82 = true := by decide +kernel
end CyclicTag.Found.Size5
