import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def records40 : Array (Option BoundRecord) := #[none]
noncomputable def chunk40 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records40.getD (rank (s.drop 5)) none) 6 ([.one,.one,.one,.one,.zero] ++ suf))
theorem chunk40_ok : chunk40 = true := by decide +kernel
end CyclicTag.Found.Size5
