import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case79 : Certificate := .halt 1
noncomputable def record79 : BoundRecord := BoundRecord.ofCertificate #[] [[],[],[false]] [true] 6 case79 (by decide +kernel)
noncomputable def records79 : Array (Option BoundRecord) := #[(some record79)]
noncomputable def chunk79 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records79.getD (rank (s.drop 5)) none) 6 ([.one,.separator,.separator,.separator,.zero] ++ suf))
theorem chunk79_ok : chunk79 = true := by decide +kernel
end CyclicTag.Found.Size5
