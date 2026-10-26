import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case132 : Certificate := .halt 1
noncomputable def record132 : BoundRecord := BoundRecord.ofCertificate #[] [[],[true,true]] [false] 6 case132 (by decide +kernel)
noncomputable def records132 : Array (Option BoundRecord) := #[(some record132)]
noncomputable def chunk132 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records132.getD (rank (s.drop 5)) none) 6 ([.zero,.separator,.separator,.one,.one] ++ suf))
theorem chunk132_ok : chunk132 = true := by decide +kernel
end CyclicTag.Found.Size5
