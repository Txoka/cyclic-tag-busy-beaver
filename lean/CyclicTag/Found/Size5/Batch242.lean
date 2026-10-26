import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case242 : Certificate := .halt 0
noncomputable def record242 : BoundRecord := BoundRecord.ofCertificate #[] [[],[],[],[],[]] [] 6 case242 (by decide +kernel)
noncomputable def records242 : Array (Option BoundRecord) := #[(some record242)]
noncomputable def chunk242 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records242.getD (rank (s.drop 5)) none) 6 ([.separator,.separator,.separator,.separator,.separator] ++ suf))
theorem chunk242_ok : chunk242 = true := by decide +kernel
end CyclicTag.Found.Size5
