import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case204 : Certificate := .halt 1
noncomputable def record204 : BoundRecord := BoundRecord.ofCertificate #[] [[true,true],[]] [false] 6 case204 (by decide +kernel)
noncomputable def records204 : Array (Option BoundRecord) := #[(some record204)]
noncomputable def chunk204 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records204.getD (rank (s.drop 5)) none) 6 ([.zero,.separator,.one,.one,.separator] ++ suf))
theorem chunk204_ok : chunk204 = true := by decide +kernel
end CyclicTag.Found.Size5
