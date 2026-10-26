import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size3
noncomputable def case15 : Certificate := .halt 1
noncomputable def record15 : BoundRecord := BoundRecord.ofCertificate #[] [[true]] [false] 2 case15 (by decide +kernel)
noncomputable def records15 : Array (Option BoundRecord) := #[(some record15)]
noncomputable def chunk15 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records15.getD (rank (s.drop 3)) none) 2 ([.zero,.separator,.one] ++ suf))
theorem chunk15_ok : chunk15 = true := by decide +kernel
end CyclicTag.Found.Size3
