import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case216 : Certificate := .halt 3
noncomputable def record216 : BoundRecord := BoundRecord.ofCertificate #[] [[],[]] [false,false,false] 6 case216 (by decide +kernel)
noncomputable def records216 : Array (Option BoundRecord) := #[(some record216)]
noncomputable def chunk216 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records216.getD (rank (s.drop 5)) none) 6 ([.zero,.zero,.zero,.separator,.separator] ++ suf))
theorem chunk216_ok : chunk216 = true := by decide +kernel
end CyclicTag.Found.Size5
