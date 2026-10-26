import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def records90 : Array (Option BoundRecord) := #[none]
noncomputable def chunk90 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records90.getD (rank (s.drop 5)) none) 6 ([.zero,.zero,.one,.zero,.one] ++ suf))
theorem chunk90_ok : chunk90 = true := by decide +kernel
end CyclicTag.Found.Size5
