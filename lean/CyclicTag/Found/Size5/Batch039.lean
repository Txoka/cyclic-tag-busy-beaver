import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def records39 : Array (Option BoundRecord) := #[none]
noncomputable def chunk39 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records39.getD (rank (s.drop 5)) none) 6 ([.zero,.one,.one,.one,.zero] ++ suf))
theorem chunk39_ok : chunk39 = true := by decide +kernel
end CyclicTag.Found.Size5
