import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def records111 : Array (Option BoundRecord) := #[none]
noncomputable def chunk111 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records111.getD (rank (s.drop 5)) none) 6 ([.zero,.one,.zero,.one,.one] ++ suf))
theorem chunk111_ok : chunk111 = true := by decide +kernel
end CyclicTag.Found.Size5
