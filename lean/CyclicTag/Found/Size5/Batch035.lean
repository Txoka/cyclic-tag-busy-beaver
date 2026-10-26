import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case35 : Certificate := .halt 0
noncomputable def record35 : BoundRecord := BoundRecord.ofCertificate #[] [[],[false,true,false]] [] 6 case35 (by decide +kernel)
noncomputable def records35 : Array (Option BoundRecord) := #[(some record35)]
noncomputable def chunk35 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records35.getD (rank (s.drop 5)) none) 6 ([.separator,.separator,.zero,.one,.zero] ++ suf))
theorem chunk35_ok : chunk35 = true := by decide +kernel
end CyclicTag.Found.Size5
