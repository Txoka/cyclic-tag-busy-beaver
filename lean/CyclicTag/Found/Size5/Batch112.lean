import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def records112 : Array (Option BoundRecord) := #[none]
noncomputable def chunk112 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records112.getD (rank (s.drop 5)) none) 6 ([.one,.one,.zero,.one,.one] ++ suf))
theorem chunk112_ok : chunk112 = true := by decide +kernel
end CyclicTag.Found.Size5
