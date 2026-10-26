import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case45 : Certificate := .halt 2
noncomputable def record45 : BoundRecord := BoundRecord.ofCertificate #[] [[true,false]] [false,false] 6 case45 (by decide +kernel)
noncomputable def records45 : Array (Option BoundRecord) := #[(some record45)]
noncomputable def chunk45 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records45.getD (rank (s.drop 5)) none) 6 ([.zero,.zero,.separator,.one,.zero] ++ suf))
theorem chunk45_ok : chunk45 = true := by decide +kernel
end CyclicTag.Found.Size5
