import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case8 : Certificate := .halt 0
noncomputable def record8 : BoundRecord := BoundRecord.ofCertificate #[] [[],[false,false,false]] [] 6 case8 (by decide +kernel)
noncomputable def records8 : Array (Option BoundRecord) := #[(some record8)]
noncomputable def chunk8 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records8.getD (rank (s.drop 5)) none) 6 ([.separator,.separator,.zero,.zero,.zero] ++ suf))
theorem chunk8_ok : chunk8 = true := by decide +kernel
end CyclicTag.Found.Size5
