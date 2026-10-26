import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case150 : Certificate := .halt 1
noncomputable def record150 : BoundRecord := BoundRecord.ofCertificate #[] [[true],[true]] [false] 6 case150 (by decide +kernel)
noncomputable def records150 : Array (Option BoundRecord) := #[(some record150)]
noncomputable def chunk150 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records150.getD (rank (s.drop 5)) none) 6 ([.zero,.separator,.one,.separator,.one] ++ suf))
theorem chunk150_ok : chunk150 = true := by decide +kernel
end CyclicTag.Found.Size5
