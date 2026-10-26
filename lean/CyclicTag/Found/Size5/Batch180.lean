import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case180 : Certificate := .halt 2
noncomputable def record180 : BoundRecord := BoundRecord.ofCertificate #[] [[false],[]] [false,false] 6 case180 (by decide +kernel)
noncomputable def records180 : Array (Option BoundRecord) := #[(some record180)]
noncomputable def chunk180 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records180.getD (rank (s.drop 5)) none) 6 ([.zero,.zero,.separator,.zero,.separator] ++ suf))
theorem chunk180_ok : chunk180 = true := by decide +kernel
end CyclicTag.Found.Size5
