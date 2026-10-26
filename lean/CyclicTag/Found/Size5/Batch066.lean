import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case66 : Certificate := .halt 5
noncomputable def record66 : BoundRecord := BoundRecord.ofCertificate #[] [[false]] [false,true,true] 6 case66 (by decide +kernel)
noncomputable def records66 : Array (Option BoundRecord) := #[(some record66)]
noncomputable def chunk66 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records66.getD (rank (s.drop 5)) none) 6 ([.zero,.one,.one,.separator,.zero] ++ suf))
theorem chunk66_ok : chunk66 = true := by decide +kernel
end CyclicTag.Found.Size5
