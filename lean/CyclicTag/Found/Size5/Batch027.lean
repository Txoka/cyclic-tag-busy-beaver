import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def records27 : Array (Option BoundRecord) := #[none]
noncomputable def chunk27 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records27.getD (rank (s.drop 5)) none) 6 ([.zero,.zero,.zero,.one,.zero] ++ suf))
theorem chunk27_ok : chunk27 = true := by decide +kernel
end CyclicTag.Found.Size5
