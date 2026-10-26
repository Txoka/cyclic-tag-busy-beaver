import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case155 : Certificate := .halt 0
noncomputable def record155 : BoundRecord := BoundRecord.ofCertificate #[] [[false],[],[true]] [] 6 case155 (by decide +kernel)
noncomputable def records155 : Array (Option BoundRecord) := #[(some record155)]
noncomputable def chunk155 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records155.getD (rank (s.drop 5)) none) 6 ([.separator,.zero,.separator,.separator,.one] ++ suf))
theorem chunk155_ok : chunk155 = true := by decide +kernel
end CyclicTag.Found.Size5
