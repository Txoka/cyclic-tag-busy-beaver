import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case219 : Certificate := .halt 3
noncomputable def record219 : BoundRecord := BoundRecord.ofCertificate #[] [[],[]] [false,true,false] 6 case219 (by decide +kernel)
noncomputable def records219 : Array (Option BoundRecord) := #[(some record219)]
noncomputable def chunk219 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records219.getD (rank (s.drop 5)) none) 6 ([.zero,.one,.zero,.separator,.separator] ++ suf))
theorem chunk219_ok : chunk219 = true := by decide +kernel
end CyclicTag.Found.Size5
