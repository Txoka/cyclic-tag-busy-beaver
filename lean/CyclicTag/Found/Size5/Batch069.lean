import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case69 : Certificate := .halt 1
noncomputable def record69 : BoundRecord := BoundRecord.ofCertificate #[] [[true],[false]] [false] 6 case69 (by decide +kernel)
noncomputable def records69 : Array (Option BoundRecord) := #[(some record69)]
noncomputable def chunk69 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records69.getD (rank (s.drop 5)) none) 6 ([.zero,.separator,.one,.separator,.zero] ++ suf))
theorem chunk69_ok : chunk69 = true := by decide +kernel
end CyclicTag.Found.Size5
