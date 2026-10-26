import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case20 : Certificate := .halt 0
noncomputable def record20 : BoundRecord := BoundRecord.ofCertificate #[] [[false],[false,false]] [] 6 case20 (by decide +kernel)
noncomputable def records20 : Array (Option BoundRecord) := #[(some record20)]
noncomputable def chunk20 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records20.getD (rank (s.drop 5)) none) 6 ([.separator,.zero,.separator,.zero,.zero] ++ suf))
theorem chunk20_ok : chunk20 = true := by decide +kernel
end CyclicTag.Found.Size5
