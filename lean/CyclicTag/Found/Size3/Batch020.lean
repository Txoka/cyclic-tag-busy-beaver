import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size3
noncomputable def case20 : Certificate := .halt 0
noncomputable def record20 : BoundRecord := BoundRecord.ofCertificate #[] [[false],[]] [] 2 case20 (by decide +kernel)
noncomputable def records20 : Array (Option BoundRecord) := #[(some record20)]
noncomputable def chunk20 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records20.getD (rank (s.drop 3)) none) 2 ([.separator,.zero,.separator] ++ suf))
theorem chunk20_ok : chunk20 = true := by decide +kernel
end CyclicTag.Found.Size3
