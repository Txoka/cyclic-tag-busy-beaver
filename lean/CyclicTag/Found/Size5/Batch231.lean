import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case231 : Certificate := .halt 1
noncomputable def record231 : BoundRecord := BoundRecord.ofCertificate #[] [[true],[],[]] [false] 6 case231 (by decide +kernel)
noncomputable def records231 : Array (Option BoundRecord) := #[(some record231)]
noncomputable def chunk231 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records231.getD (rank (s.drop 5)) none) 6 ([.zero,.separator,.one,.separator,.separator] ++ suf))
theorem chunk231_ok : chunk231 = true := by decide +kernel
end CyclicTag.Found.Size5
