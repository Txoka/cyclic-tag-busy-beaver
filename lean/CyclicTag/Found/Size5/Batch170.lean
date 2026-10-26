import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case170 : Certificate := .halt 0
noncomputable def record170 : BoundRecord := BoundRecord.ofCertificate #[] [[],[false,false],[]] [] 6 case170 (by decide +kernel)
noncomputable def records170 : Array (Option BoundRecord) := #[(some record170)]
noncomputable def chunk170 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records170.getD (rank (s.drop 5)) none) 6 ([.separator,.separator,.zero,.zero,.separator] ++ suf))
theorem chunk170_ok : chunk170 = true := by decide +kernel
end CyclicTag.Found.Size5
