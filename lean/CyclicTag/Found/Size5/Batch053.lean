import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case53 : Certificate := .halt 0
noncomputable def record53 : BoundRecord := BoundRecord.ofCertificate #[] [[],[],[true,false]] [] 6 case53 (by decide +kernel)
noncomputable def records53 : Array (Option BoundRecord) := #[(some record53)]
noncomputable def chunk53 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records53.getD (rank (s.drop 5)) none) 6 ([.separator,.separator,.separator,.one,.zero] ++ suf))
theorem chunk53_ok : chunk53 = true := by decide +kernel
end CyclicTag.Found.Size5
