import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case159 : Certificate := .halt 1
noncomputable def record159 : BoundRecord := BoundRecord.ofCertificate #[] [[],[],[true]] [false] 6 case159 (by decide +kernel)
noncomputable def records159 : Array (Option BoundRecord) := #[(some record159)]
noncomputable def chunk159 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records159.getD (rank (s.drop 5)) none) 6 ([.zero,.separator,.separator,.separator,.one] ++ suf))
theorem chunk159_ok : chunk159 = true := by decide +kernel
end CyclicTag.Found.Size5
