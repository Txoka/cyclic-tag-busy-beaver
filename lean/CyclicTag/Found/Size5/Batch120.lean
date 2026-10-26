import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def records120 : Array (Option BoundRecord) := #[none]
noncomputable def chunk120 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records120.getD (rank (s.drop 5)) none) 6 ([.zero,.one,.one,.one,.one] ++ suf))
theorem chunk120_ok : chunk120 = true := by decide +kernel
end CyclicTag.Found.Size5
