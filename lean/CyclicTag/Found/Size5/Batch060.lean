import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case60 : Certificate := .halt 1
noncomputable def record60 : BoundRecord := BoundRecord.ofCertificate #[] [[false],[false]] [false] 6 case60 (by decide +kernel)
noncomputable def records60 : Array (Option BoundRecord) := #[(some record60)]
noncomputable def chunk60 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records60.getD (rank (s.drop 5)) none) 6 ([.zero,.separator,.zero,.separator,.zero] ++ suf))
theorem chunk60_ok : chunk60 = true := by decide +kernel
end CyclicTag.Found.Size5
