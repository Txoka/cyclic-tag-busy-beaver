import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def records93 : Array (Option BoundRecord) := #[none]
noncomputable def chunk93 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records93.getD (rank (s.drop 5)) none) 6 ([.zero,.one,.one,.zero,.one] ++ suf))
theorem chunk93_ok : chunk93 = true := by decide +kernel
end CyclicTag.Found.Size5
