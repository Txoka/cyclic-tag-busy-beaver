import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def records84 : Array (Option BoundRecord) := #[none]
noncomputable def chunk84 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records84.getD (rank (s.drop 5)) none) 6 ([.zero,.one,.zero,.zero,.one] ++ suf))
theorem chunk84_ok : chunk84 = true := by decide +kernel
end CyclicTag.Found.Size5
