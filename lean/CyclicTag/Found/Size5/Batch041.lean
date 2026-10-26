import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case41 : Certificate := .halt 0
noncomputable def record41 : BoundRecord := BoundRecord.ofCertificate #[] [[true,true,true,false]] [] 6 case41 (by decide +kernel)
noncomputable def records41 : Array (Option BoundRecord) := #[(some record41)]
noncomputable def chunk41 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records41.getD (rank (s.drop 5)) none) 6 ([.separator,.one,.one,.one,.zero] ++ suf))
theorem chunk41_ok : chunk41 = true := by decide +kernel
end CyclicTag.Found.Size5
