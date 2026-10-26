import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case123 : Certificate := .halt 1
noncomputable def record123 : BoundRecord := BoundRecord.ofCertificate #[] [[true,true,true]] [false] 6 case123 (by decide +kernel)
noncomputable def records123 : Array (Option BoundRecord) := #[(some record123)]
noncomputable def chunk123 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records123.getD (rank (s.drop 5)) none) 6 ([.zero,.separator,.one,.one,.one] ++ suf))
theorem chunk123_ok : chunk123 = true := by decide +kernel
end CyclicTag.Found.Size5
