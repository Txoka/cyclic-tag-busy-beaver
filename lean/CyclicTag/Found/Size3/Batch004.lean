import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size3
noncomputable def records4 : Array (Option BoundRecord) := #[none]
noncomputable def chunk4 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records4.getD (rank (s.drop 3)) none) 2 ([.one,.one,.zero] ++ suf))
theorem chunk4_ok : chunk4 = true := by decide +kernel
end CyclicTag.Found.Size3
