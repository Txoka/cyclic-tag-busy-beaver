import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size3
noncomputable def case26 : Certificate := .halt 0
noncomputable def record26 : BoundRecord := BoundRecord.ofCertificate #[] [[],[],[]] [] 2 case26 (by decide +kernel)
noncomputable def records26 : Array (Option BoundRecord) := #[(some record26)]
noncomputable def chunk26 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records26.getD (rank (s.drop 3)) none) 2 ([.separator,.separator,.separator] ++ suf))
theorem chunk26_ok : chunk26 = true := by decide +kernel
end CyclicTag.Found.Size3
