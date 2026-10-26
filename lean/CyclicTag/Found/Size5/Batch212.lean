import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case212 : Certificate := .halt 0
noncomputable def record212 : BoundRecord := BoundRecord.ofCertificate #[] [[true],[true],[]] [] 6 case212 (by decide +kernel)
noncomputable def records212 : Array (Option BoundRecord) := #[(some record212)]
noncomputable def chunk212 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records212.getD (rank (s.drop 5)) none) 6 ([.separator,.one,.separator,.one,.separator] ++ suf))
theorem chunk212_ok : chunk212 = true := by decide +kernel
end CyclicTag.Found.Size5
