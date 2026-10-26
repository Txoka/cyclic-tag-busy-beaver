import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def records28 : Array (Option BoundRecord) := #[none]
noncomputable def chunk28 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records28.getD (rank (s.drop 5)) none) 6 ([.one,.zero,.zero,.one,.zero] ++ suf))
theorem chunk28_ok : chunk28 = true := by decide +kernel
end CyclicTag.Found.Size5
