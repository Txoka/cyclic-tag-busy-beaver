import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case42 : Certificate := .halt 1
noncomputable def record42 : BoundRecord := BoundRecord.ofCertificate #[] [[true,true,false]] [false] 6 case42 (by decide +kernel)
noncomputable def records42 : Array (Option BoundRecord) := #[(some record42)]
noncomputable def chunk42 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records42.getD (rank (s.drop 5)) none) 6 ([.zero,.separator,.one,.one,.zero] ++ suf))
theorem chunk42_ok : chunk42 = true := by decide +kernel
end CyclicTag.Found.Size5
