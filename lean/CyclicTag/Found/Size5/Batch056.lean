import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case56 : Certificate := .halt 0
noncomputable def record56 : BoundRecord := BoundRecord.ofCertificate #[] [[false,false],[false]] [] 6 case56 (by decide +kernel)
noncomputable def records56 : Array (Option BoundRecord) := #[(some record56)]
noncomputable def chunk56 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records56.getD (rank (s.drop 5)) none) 6 ([.separator,.zero,.zero,.separator,.zero] ++ suf))
theorem chunk56_ok : chunk56 = true := by decide +kernel
end CyclicTag.Found.Size5
