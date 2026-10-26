import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case14 : Certificate := .halt 0
noncomputable def record14 : BoundRecord := BoundRecord.ofCertificate #[] [[true,true,false,false]] [] 6 case14 (by decide +kernel)
noncomputable def records14 : Array (Option BoundRecord) := #[(some record14)]
noncomputable def chunk14 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records14.getD (rank (s.drop 5)) none) 6 ([.separator,.one,.one,.zero,.zero] ++ suf))
theorem chunk14_ok : chunk14 = true := by decide +kernel
end CyclicTag.Found.Size5
