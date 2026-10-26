import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def records36 : Array (Option BoundRecord) := #[none]
noncomputable def chunk36 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records36.getD (rank (s.drop 5)) none) 6 ([.zero,.zero,.one,.one,.zero] ++ suf))
theorem chunk36_ok : chunk36 = true := by decide +kernel
end CyclicTag.Found.Size5
