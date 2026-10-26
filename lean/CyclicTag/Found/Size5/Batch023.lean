import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case23 : Certificate := .halt 0
noncomputable def record23 : BoundRecord := BoundRecord.ofCertificate #[] [[true],[false,false]] [] 6 case23 (by decide +kernel)
noncomputable def records23 : Array (Option BoundRecord) := #[(some record23)]
noncomputable def chunk23 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records23.getD (rank (s.drop 5)) none) 6 ([.separator,.one,.separator,.zero,.zero] ++ suf))
theorem chunk23_ok : chunk23 = true := by decide +kernel
end CyclicTag.Found.Size5
