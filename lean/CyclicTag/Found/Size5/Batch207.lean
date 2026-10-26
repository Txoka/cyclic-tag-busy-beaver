import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case207 : Certificate := .halt 2
noncomputable def record207 : BoundRecord := BoundRecord.ofCertificate #[] [[true],[]] [false,false] 6 case207 (by decide +kernel)
noncomputable def records207 : Array (Option BoundRecord) := #[(some record207)]
noncomputable def chunk207 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records207.getD (rank (s.drop 5)) none) 6 ([.zero,.zero,.separator,.one,.separator] ++ suf))
theorem chunk207_ok : chunk207 = true := by decide +kernel
end CyclicTag.Found.Size5
