import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case24 : Certificate := .halt 1
noncomputable def record24 : BoundRecord := BoundRecord.ofCertificate #[] [[],[false,false]] [false] 6 case24 (by decide +kernel)
noncomputable def records24 : Array (Option BoundRecord) := #[(some record24)]
noncomputable def chunk24 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records24.getD (rank (s.drop 5)) none) 6 ([.zero,.separator,.separator,.zero,.zero] ++ suf))
theorem chunk24_ok : chunk24 = true := by decide +kernel
end CyclicTag.Found.Size5
