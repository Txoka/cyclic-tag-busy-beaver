import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case33 : Certificate := .halt 1
noncomputable def record33 : BoundRecord := BoundRecord.ofCertificate #[] [[false,true,false]] [false] 6 case33 (by decide +kernel)
noncomputable def records33 : Array (Option BoundRecord) := #[(some record33)]
noncomputable def chunk33 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records33.getD (rank (s.drop 5)) none) 6 ([.zero,.separator,.zero,.one,.zero] ++ suf))
theorem chunk33_ok : chunk33 = true := by decide +kernel
end CyclicTag.Found.Size5
