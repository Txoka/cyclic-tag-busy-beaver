import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case72 : Certificate := .halt 2
noncomputable def record72 : BoundRecord := BoundRecord.ofCertificate #[] [[],[false]] [false,false] 6 case72 (by decide +kernel)
noncomputable def records72 : Array (Option BoundRecord) := #[(some record72)]
noncomputable def chunk72 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records72.getD (rank (s.drop 5)) none) 6 ([.zero,.zero,.separator,.separator,.zero] ++ suf))
theorem chunk72_ok : chunk72 = true := by decide +kernel
end CyclicTag.Found.Size5
