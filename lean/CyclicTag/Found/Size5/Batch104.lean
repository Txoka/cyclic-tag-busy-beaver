import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case104 : Certificate := .halt 0
noncomputable def record104 : BoundRecord := BoundRecord.ofCertificate #[] [[true],[false,true]] [] 6 case104 (by decide +kernel)
noncomputable def records104 : Array (Option BoundRecord) := #[(some record104)]
noncomputable def chunk104 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records104.getD (rank (s.drop 5)) none) 6 ([.separator,.one,.separator,.zero,.one] ++ suf))
theorem chunk104_ok : chunk104 = true := by decide +kernel
end CyclicTag.Found.Size5
