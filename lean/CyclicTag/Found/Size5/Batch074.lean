import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case74 : Certificate := .halt 0
noncomputable def record74 : BoundRecord := BoundRecord.ofCertificate #[] [[false],[],[false]] [] 6 case74 (by decide +kernel)
noncomputable def records74 : Array (Option BoundRecord) := #[(some record74)]
noncomputable def chunk74 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records74.getD (rank (s.drop 5)) none) 6 ([.separator,.zero,.separator,.separator,.zero] ++ suf))
theorem chunk74_ok : chunk74 = true := by decide +kernel
end CyclicTag.Found.Size5
