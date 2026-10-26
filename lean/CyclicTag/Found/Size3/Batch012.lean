import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size3
noncomputable def records12 : Array (Option BoundRecord) := #[none]
noncomputable def chunk12 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records12.getD (rank (s.drop 3)) none) 2 ([.zero,.one,.one] ++ suf))
theorem chunk12_ok : chunk12 = true := by decide +kernel
end CyclicTag.Found.Size3
