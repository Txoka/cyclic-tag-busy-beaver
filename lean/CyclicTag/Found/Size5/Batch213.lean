import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case213 : Certificate := .halt 1
noncomputable def record213 : BoundRecord := BoundRecord.ofCertificate #[] [[],[true],[]] [false] 6 case213 (by decide +kernel)
noncomputable def records213 : Array (Option BoundRecord) := #[(some record213)]
noncomputable def chunk213 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records213.getD (rank (s.drop 5)) none) 6 ([.zero,.separator,.separator,.one,.separator] ++ suf))
theorem chunk213_ok : chunk213 = true := by decide +kernel
end CyclicTag.Found.Size5
