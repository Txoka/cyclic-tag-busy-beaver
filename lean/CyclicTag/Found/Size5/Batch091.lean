import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def records91 : Array (Option BoundRecord) := #[none]
noncomputable def chunk91 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records91.getD (rank (s.drop 5)) none) 6 ([.one,.zero,.one,.zero,.one] ++ suf))
theorem chunk91_ok : chunk91 = true := by decide +kernel
end CyclicTag.Found.Size5
