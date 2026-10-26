import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case32 : Certificate := .halt 0
noncomputable def record32 : BoundRecord := BoundRecord.ofCertificate #[] [[true,false,true,false]] [] 6 case32 (by decide +kernel)
noncomputable def records32 : Array (Option BoundRecord) := #[(some record32)]
noncomputable def chunk32 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records32.getD (rank (s.drop 5)) none) 6 ([.separator,.one,.zero,.one,.zero] ++ suf))
theorem chunk32_ok : chunk32 = true := by decide +kernel
end CyclicTag.Found.Size5
