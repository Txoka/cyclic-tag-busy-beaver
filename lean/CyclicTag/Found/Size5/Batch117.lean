import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def records117 : Array (Option BoundRecord) := #[none]
noncomputable def chunk117 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records117.getD (rank (s.drop 5)) none) 6 ([.zero,.zero,.one,.one,.one] ++ suf))
theorem chunk117_ok : chunk117 = true := by decide +kernel
end CyclicTag.Found.Size5
