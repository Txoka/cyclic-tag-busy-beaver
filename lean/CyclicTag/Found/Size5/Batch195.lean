import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case195 : Certificate := .halt 1
noncomputable def record195 : BoundRecord := BoundRecord.ofCertificate #[] [[false,true],[]] [false] 6 case195 (by decide +kernel)
noncomputable def records195 : Array (Option BoundRecord) := #[(some record195)]
noncomputable def chunk195 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records195.getD (rank (s.drop 5)) none) 6 ([.zero,.separator,.zero,.one,.separator] ++ suf))
theorem chunk195_ok : chunk195 = true := by decide +kernel
end CyclicTag.Found.Size5
