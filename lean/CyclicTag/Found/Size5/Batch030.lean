import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def records30 : Array (Option BoundRecord) := #[none]
noncomputable def chunk30 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records30.getD (rank (s.drop 5)) none) 6 ([.zero,.one,.zero,.one,.zero] ++ suf))
theorem chunk30_ok : chunk30 = true := by decide +kernel
end CyclicTag.Found.Size5
