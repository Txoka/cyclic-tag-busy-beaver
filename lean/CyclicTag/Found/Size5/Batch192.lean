import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case192 : Certificate := .halt 4
noncomputable def record192 : BoundRecord := BoundRecord.ofCertificate #[] [[]] [false,true,false,true] 6 case192 (by decide +kernel)
noncomputable def records192 : Array (Option BoundRecord) := #[(some record192)]
noncomputable def chunk192 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records192.getD (rank (s.drop 5)) none) 6 ([.zero,.one,.zero,.one,.separator] ++ suf))
theorem chunk192_ok : chunk192 = true := by decide +kernel
end CyclicTag.Found.Size5
