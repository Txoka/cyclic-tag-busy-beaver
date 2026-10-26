import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case70 : Certificate := .halt 3
noncomputable def record70 : BoundRecord := BoundRecord.ofCertificate #[] [[true],[false]] [true] 6 case70 (by decide +kernel)
noncomputable def records70 : Array (Option BoundRecord) := #[(some record70)]
noncomputable def chunk70 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records70.getD (rank (s.drop 5)) none) 6 ([.one,.separator,.one,.separator,.zero] ++ suf))
theorem chunk70_ok : chunk70 = true := by decide +kernel
end CyclicTag.Found.Size5
