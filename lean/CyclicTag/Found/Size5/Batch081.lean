import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def records81 : Array (Option BoundRecord) := #[none]
noncomputable def chunk81 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records81.getD (rank (s.drop 5)) none) 6 ([.zero,.zero,.zero,.zero,.one] ++ suf))
theorem chunk81_ok : chunk81 = true := by decide +kernel
end CyclicTag.Found.Size5
