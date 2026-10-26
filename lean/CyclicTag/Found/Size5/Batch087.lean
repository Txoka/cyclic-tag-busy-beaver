import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case87 : Certificate := .halt 1
noncomputable def record87 : BoundRecord := BoundRecord.ofCertificate #[] [[false,false,true]] [false] 6 case87 (by decide +kernel)
noncomputable def records87 : Array (Option BoundRecord) := #[(some record87)]
noncomputable def chunk87 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records87.getD (rank (s.drop 5)) none) 6 ([.zero,.separator,.zero,.zero,.one] ++ suf))
theorem chunk87_ok : chunk87 = true := by decide +kernel
end CyclicTag.Found.Size5
