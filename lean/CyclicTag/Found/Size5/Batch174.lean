import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case174 : Certificate := .halt 4
noncomputable def record174 : BoundRecord := BoundRecord.ofCertificate #[] [[]] [false,true,true,false] 6 case174 (by decide +kernel)
noncomputable def records174 : Array (Option BoundRecord) := #[(some record174)]
noncomputable def chunk174 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records174.getD (rank (s.drop 5)) none) 6 ([.zero,.one,.one,.zero,.separator] ++ suf))
theorem chunk174_ok : chunk174 = true := by decide +kernel
end CyclicTag.Found.Size5
