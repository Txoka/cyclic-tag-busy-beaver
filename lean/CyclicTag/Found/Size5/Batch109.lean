import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def records109 : Array (Option BoundRecord) := #[none]
noncomputable def chunk109 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records109.getD (rank (s.drop 5)) none) 6 ([.one,.zero,.zero,.one,.one] ++ suf))
theorem chunk109_ok : chunk109 = true := by decide +kernel
end CyclicTag.Found.Size5
