import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def records9 : Array (Option BoundRecord) := #[none]
noncomputable def chunk9 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records9.getD (rank (s.drop 5)) none) 6 ([.zero,.zero,.one,.zero,.zero] ++ suf))
theorem chunk9_ok : chunk9 = true := by decide +kernel
end CyclicTag.Found.Size5
