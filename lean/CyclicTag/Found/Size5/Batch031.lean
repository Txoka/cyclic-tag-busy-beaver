import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def records31 : Array (Option BoundRecord) := #[none]
noncomputable def chunk31 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records31.getD (rank (s.drop 5)) none) 6 ([.one,.one,.zero,.one,.zero] ++ suf))
theorem chunk31_ok : chunk31 = true := by decide +kernel
end CyclicTag.Found.Size5
