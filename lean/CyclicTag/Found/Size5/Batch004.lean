import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def records4 : Array (Option BoundRecord) := #[none]
noncomputable def chunk4 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records4.getD (rank (s.drop 5)) none) 6 ([.one,.one,.zero,.zero,.zero] ++ suf))
theorem chunk4_ok : chunk4 = true := by decide +kernel
end CyclicTag.Found.Size5
