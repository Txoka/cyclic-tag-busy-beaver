import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case11 : Certificate := .halt 0
noncomputable def record11 : BoundRecord := BoundRecord.ofCertificate #[] [[false,true,false,false]] [] 6 case11 (by decide +kernel)
noncomputable def records11 : Array (Option BoundRecord) := #[(some record11)]
noncomputable def chunk11 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records11.getD (rank (s.drop 5)) none) 6 ([.separator,.zero,.one,.zero,.zero] ++ suf))
theorem chunk11_ok : chunk11 = true := by decide +kernel
end CyclicTag.Found.Size5
