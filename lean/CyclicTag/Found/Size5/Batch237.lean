import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case237 : Certificate := .halt 2
noncomputable def record237 : BoundRecord := BoundRecord.ofCertificate #[] [[],[],[]] [false,true] 6 case237 (by decide +kernel)
noncomputable def records237 : Array (Option BoundRecord) := #[(some record237)]
noncomputable def chunk237 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records237.getD (rank (s.drop 5)) none) 6 ([.zero,.one,.separator,.separator,.separator] ++ suf))
theorem chunk237_ok : chunk237 = true := by decide +kernel
end CyclicTag.Found.Size5
