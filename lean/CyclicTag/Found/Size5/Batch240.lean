import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case240 : Certificate := .halt 1
noncomputable def record240 : BoundRecord := BoundRecord.ofCertificate #[] [[],[],[],[]] [false] 6 case240 (by decide +kernel)
noncomputable def records240 : Array (Option BoundRecord) := #[(some record240)]
noncomputable def chunk240 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records240.getD (rank (s.drop 5)) none) 6 ([.zero,.separator,.separator,.separator,.separator] ++ suf))
theorem chunk240_ok : chunk240 = true := by decide +kernel
end CyclicTag.Found.Size5
