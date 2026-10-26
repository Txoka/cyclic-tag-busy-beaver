import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size3
noncomputable def records13 : Array (Option BoundRecord) := #[none]
noncomputable def chunk13 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records13.getD (rank (s.drop 3)) none) 2 ([.one,.one,.one] ++ suf))
theorem chunk13_ok : chunk13 = true := by decide +kernel
end CyclicTag.Found.Size3
