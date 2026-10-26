import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case141 : Certificate := .halt 1
noncomputable def record141 : BoundRecord := BoundRecord.ofCertificate #[] [[false],[true]] [false] 6 case141 (by decide +kernel)
noncomputable def records141 : Array (Option BoundRecord) := #[(some record141)]
noncomputable def chunk141 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records141.getD (rank (s.drop 5)) none) 6 ([.zero,.separator,.zero,.separator,.one] ++ suf))
theorem chunk141_ok : chunk141 = true := by decide +kernel
end CyclicTag.Found.Size5
