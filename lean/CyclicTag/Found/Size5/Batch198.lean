import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case198 : Certificate := .halt 4
noncomputable def record198 : BoundRecord := BoundRecord.ofCertificate #[] [[]] [false,false,true,true] 6 case198 (by decide +kernel)
noncomputable def records198 : Array (Option BoundRecord) := #[(some record198)]
noncomputable def chunk198 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records198.getD (rank (s.drop 5)) none) 6 ([.zero,.zero,.one,.one,.separator] ++ suf))
theorem chunk198_ok : chunk198 = true := by decide +kernel
end CyclicTag.Found.Size5
