import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def records85 : Array (Option BoundRecord) := #[none]
noncomputable def chunk85 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records85.getD (rank (s.drop 5)) none) 6 ([.one,.one,.zero,.zero,.one] ++ suf))
theorem chunk85_ok : chunk85 = true := by decide +kernel
end CyclicTag.Found.Size5
