import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case61 : Certificate := .halt 2
noncomputable def record61 : BoundRecord := BoundRecord.ofCertificate #[] [[false],[false]] [true] 6 case61 (by decide +kernel)
noncomputable def records61 : Array (Option BoundRecord) := #[(some record61)]
noncomputable def chunk61 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records61.getD (rank (s.drop 5)) none) 6 ([.one,.separator,.zero,.separator,.zero] ++ suf))
theorem chunk61_ok : chunk61 = true := by decide +kernel
end CyclicTag.Found.Size5
