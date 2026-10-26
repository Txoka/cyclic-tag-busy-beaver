import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size3
noncomputable def case6 : Certificate := .halt 1
noncomputable def record6 : BoundRecord := BoundRecord.ofCertificate #[] [[false]] [false] 2 case6 (by decide +kernel)
noncomputable def records6 : Array (Option BoundRecord) := #[(some record6)]
noncomputable def chunk6 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records6.getD (rank (s.drop 3)) none) 2 ([.zero,.separator,.zero] ++ suf))
theorem chunk6_ok : chunk6 = true := by decide +kernel
end CyclicTag.Found.Size3
