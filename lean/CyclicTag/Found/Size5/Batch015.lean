import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case15 : Certificate := .halt 1
noncomputable def record15 : BoundRecord := BoundRecord.ofCertificate #[] [[true,false,false]] [false] 6 case15 (by decide +kernel)
noncomputable def records15 : Array (Option BoundRecord) := #[(some record15)]
noncomputable def chunk15 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records15.getD (rank (s.drop 5)) none) 6 ([.zero,.separator,.one,.zero,.zero] ++ suf))
theorem chunk15_ok : chunk15 = true := by decide +kernel
end CyclicTag.Found.Size5
