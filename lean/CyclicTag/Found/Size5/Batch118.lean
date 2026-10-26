import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def records118 : Array (Option BoundRecord) := #[none]
noncomputable def chunk118 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records118.getD (rank (s.drop 5)) none) 6 ([.one,.zero,.one,.one,.one] ++ suf))
theorem chunk118_ok : chunk118 = true := by decide +kernel
end CyclicTag.Found.Size5
