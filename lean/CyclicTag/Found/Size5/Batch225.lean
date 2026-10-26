import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case225 : Certificate := .halt 3
noncomputable def record225 : BoundRecord := BoundRecord.ofCertificate #[] [[],[]] [false,false,true] 6 case225 (by decide +kernel)
noncomputable def records225 : Array (Option BoundRecord) := #[(some record225)]
noncomputable def chunk225 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records225.getD (rank (s.drop 5)) none) 6 ([.zero,.zero,.one,.separator,.separator] ++ suf))
theorem chunk225_ok : chunk225 = true := by decide +kernel
end CyclicTag.Found.Size5
