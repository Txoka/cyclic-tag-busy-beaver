import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case25 : Certificate := .halt 1
noncomputable def record25 : BoundRecord := BoundRecord.ofCertificate #[] [[],[false,false]] [true] 6 case25 (by decide +kernel)
noncomputable def records25 : Array (Option BoundRecord) := #[(some record25)]
noncomputable def chunk25 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records25.getD (rank (s.drop 5)) none) 6 ([.one,.separator,.separator,.zero,.zero] ++ suf))
theorem chunk25_ok : chunk25 = true := by decide +kernel
end CyclicTag.Found.Size5
