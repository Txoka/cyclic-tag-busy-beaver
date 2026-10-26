import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size3
noncomputable def records10 : Array (Option BoundRecord) := #[none]
noncomputable def chunk10 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records10.getD (rank (s.drop 3)) none) 2 ([.one,.zero,.one] ++ suf))
theorem chunk10_ok : chunk10 = true := by decide +kernel
end CyclicTag.Found.Size3
