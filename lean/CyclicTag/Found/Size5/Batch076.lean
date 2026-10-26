import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case76 : Certificate := .halt 3
noncomputable def record76 : BoundRecord := BoundRecord.ofCertificate #[] [[],[false]] [true,true] 6 case76 (by decide +kernel)
noncomputable def records76 : Array (Option BoundRecord) := #[(some record76)]
noncomputable def chunk76 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records76.getD (rank (s.drop 5)) none) 6 ([.one,.one,.separator,.separator,.zero] ++ suf))
theorem chunk76_ok : chunk76 = true := by decide +kernel
end CyclicTag.Found.Size5
