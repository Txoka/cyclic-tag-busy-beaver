import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def records37 : Array (Option BoundRecord) := #[none]
noncomputable def chunk37 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records37.getD (rank (s.drop 5)) none) 6 ([.one,.zero,.one,.one,.zero] ++ suf))
theorem chunk37_ok : chunk37 = true := by decide +kernel
end CyclicTag.Found.Size5
