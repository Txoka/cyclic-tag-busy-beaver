import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case154 : Certificate := .halt 2
noncomputable def record154 : BoundRecord := BoundRecord.ofCertificate #[] [[],[true]] [true,false] 6 case154 (by decide +kernel)
noncomputable def records154 : Array (Option BoundRecord) := #[(some record154)]
noncomputable def chunk154 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records154.getD (rank (s.drop 5)) none) 6 ([.one,.zero,.separator,.separator,.one] ++ suf))
theorem chunk154_ok : chunk154 = true := by decide +kernel
end CyclicTag.Found.Size5
