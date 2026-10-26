import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case140 : Certificate := .halt 0
noncomputable def record140 : BoundRecord := BoundRecord.ofCertificate #[] [[true,false],[true]] [] 6 case140 (by decide +kernel)
noncomputable def records140 : Array (Option BoundRecord) := #[(some record140)]
noncomputable def chunk140 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records140.getD (rank (s.drop 5)) none) 6 ([.separator,.one,.zero,.separator,.one] ++ suf))
theorem chunk140_ok : chunk140 = true := by decide +kernel
end CyclicTag.Found.Size5
