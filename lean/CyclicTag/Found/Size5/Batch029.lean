import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case29 : Certificate := .halt 0
noncomputable def record29 : BoundRecord := BoundRecord.ofCertificate #[] [[false,false,true,false]] [] 6 case29 (by decide +kernel)
noncomputable def records29 : Array (Option BoundRecord) := #[(some record29)]
noncomputable def chunk29 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records29.getD (rank (s.drop 5)) none) 6 ([.separator,.zero,.zero,.one,.zero] ++ suf))
theorem chunk29_ok : chunk29 = true := by decide +kernel
end CyclicTag.Found.Size5
