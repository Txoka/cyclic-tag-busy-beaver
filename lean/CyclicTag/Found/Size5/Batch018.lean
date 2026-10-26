import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case18 : Certificate := .halt 2
noncomputable def record18 : BoundRecord := BoundRecord.ofCertificate #[] [[false,false]] [false,false] 6 case18 (by decide +kernel)
noncomputable def records18 : Array (Option BoundRecord) := #[(some record18)]
noncomputable def chunk18 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records18.getD (rank (s.drop 5)) none) 6 ([.zero,.zero,.separator,.zero,.zero] ++ suf))
theorem chunk18_ok : chunk18 = true := by decide +kernel
end CyclicTag.Found.Size5
