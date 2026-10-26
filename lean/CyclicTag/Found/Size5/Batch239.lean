import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case239 : Certificate := .halt 0
noncomputable def record239 : BoundRecord := BoundRecord.ofCertificate #[] [[true],[],[],[]] [] 6 case239 (by decide +kernel)
noncomputable def records239 : Array (Option BoundRecord) := #[(some record239)]
noncomputable def chunk239 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records239.getD (rank (s.drop 5)) none) 6 ([.separator,.one,.separator,.separator,.separator] ++ suf))
theorem chunk239_ok : chunk239 = true := by decide +kernel
end CyclicTag.Found.Size5
