import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case199 : Certificate := .halt 4
noncomputable def record199 : BoundRecord := BoundRecord.ofCertificate #[] [[]] [true,false,true,true] 6 case199 (by decide +kernel)
noncomputable def records199 : Array (Option BoundRecord) := #[(some record199)]
noncomputable def chunk199 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records199.getD (rank (s.drop 5)) none) 6 ([.one,.zero,.one,.one,.separator] ++ suf))
theorem chunk199_ok : chunk199 = true := by decide +kernel
end CyclicTag.Found.Size5
