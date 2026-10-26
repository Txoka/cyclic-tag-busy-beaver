import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case168 : Certificate := .halt 1
noncomputable def record168 : BoundRecord := BoundRecord.ofCertificate #[] [[false,false],[]] [false] 6 case168 (by decide +kernel)
noncomputable def records168 : Array (Option BoundRecord) := #[(some record168)]
noncomputable def chunk168 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records168.getD (rank (s.drop 5)) none) 6 ([.zero,.separator,.zero,.zero,.separator] ++ suf))
theorem chunk168_ok : chunk168 = true := by decide +kernel
end CyclicTag.Found.Size5
