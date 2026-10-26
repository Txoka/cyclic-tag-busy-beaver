import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size3
noncomputable def case5 : Certificate := .halt 0
noncomputable def record5 : BoundRecord := BoundRecord.ofCertificate #[] [[true,false]] [] 2 case5 (by decide +kernel)
noncomputable def records5 : Array (Option BoundRecord) := #[(some record5)]
noncomputable def chunk5 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records5.getD (rank (s.drop 3)) none) 2 ([.separator,.one,.zero] ++ suf))
theorem chunk5_ok : chunk5 = true := by decide +kernel
end CyclicTag.Found.Size3
