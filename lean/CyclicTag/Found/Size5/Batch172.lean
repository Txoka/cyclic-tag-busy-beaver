import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case172 : Certificate := .halt 4
noncomputable def record172 : BoundRecord := BoundRecord.ofCertificate #[] [[]] [true,false,true,false] 6 case172 (by decide +kernel)
noncomputable def records172 : Array (Option BoundRecord) := #[(some record172)]
noncomputable def chunk172 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records172.getD (rank (s.drop 5)) none) 6 ([.one,.zero,.one,.zero,.separator] ++ suf))
theorem chunk172_ok : chunk172 = true := by decide +kernel
end CyclicTag.Found.Size5
