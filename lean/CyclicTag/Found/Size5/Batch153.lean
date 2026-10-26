import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case153 : Certificate := .halt 2
noncomputable def record153 : BoundRecord := BoundRecord.ofCertificate #[] [[],[true]] [false,false] 6 case153 (by decide +kernel)
noncomputable def records153 : Array (Option BoundRecord) := #[(some record153)]
noncomputable def chunk153 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records153.getD (rank (s.drop 5)) none) 6 ([.zero,.zero,.separator,.separator,.one] ++ suf))
theorem chunk153_ok : chunk153 = true := by decide +kernel
end CyclicTag.Found.Size5
