import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case19 : Certificate := .halt 4
noncomputable def record19 : BoundRecord := BoundRecord.ofCertificate #[] [[false,false]] [true,false] 6 case19 (by decide +kernel)
noncomputable def records19 : Array (Option BoundRecord) := #[(some record19)]
noncomputable def chunk19 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records19.getD (rank (s.drop 5)) none) 6 ([.one,.zero,.separator,.zero,.zero] ++ suf))
theorem chunk19_ok : chunk19 = true := by decide +kernel
end CyclicTag.Found.Size5
