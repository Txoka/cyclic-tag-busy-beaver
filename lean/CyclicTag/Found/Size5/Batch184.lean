import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case184 : Certificate := .halt 3
noncomputable def record184 : BoundRecord := BoundRecord.ofCertificate #[] [[false],[]] [true,true] 6 case184 (by decide +kernel)
noncomputable def records184 : Array (Option BoundRecord) := #[(some record184)]
noncomputable def chunk184 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records184.getD (rank (s.drop 5)) none) 6 ([.one,.one,.separator,.zero,.separator] ++ suf))
theorem chunk184_ok : chunk184 = true := by decide +kernel
end CyclicTag.Found.Size5
