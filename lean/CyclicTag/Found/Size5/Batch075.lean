import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case75 : Certificate := .halt 3
noncomputable def record75 : BoundRecord := BoundRecord.ofCertificate #[] [[],[false]] [false,true] 6 case75 (by decide +kernel)
noncomputable def records75 : Array (Option BoundRecord) := #[(some record75)]
noncomputable def chunk75 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records75.getD (rank (s.drop 5)) none) 6 ([.zero,.one,.separator,.separator,.zero] ++ suf))
theorem chunk75_ok : chunk75 = true := by decide +kernel
end CyclicTag.Found.Size5
