import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case177 : Certificate := .halt 1
noncomputable def record177 : BoundRecord := BoundRecord.ofCertificate #[] [[true,false],[]] [false] 6 case177 (by decide +kernel)
noncomputable def records177 : Array (Option BoundRecord) := #[(some record177)]
noncomputable def chunk177 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records177.getD (rank (s.drop 5)) none) 6 ([.zero,.separator,.one,.zero,.separator] ++ suf))
theorem chunk177_ok : chunk177 = true := by decide +kernel
end CyclicTag.Found.Size5
