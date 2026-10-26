import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case234 : Certificate := .halt 2
noncomputable def record234 : BoundRecord := BoundRecord.ofCertificate #[] [[],[],[]] [false,false] 6 case234 (by decide +kernel)
noncomputable def records234 : Array (Option BoundRecord) := #[(some record234)]
noncomputable def chunk234 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records234.getD (rank (s.drop 5)) none) 6 ([.zero,.zero,.separator,.separator,.separator] ++ suf))
theorem chunk234_ok : chunk234 = true := by decide +kernel
end CyclicTag.Found.Size5
