import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case149 : Certificate := .halt 0
noncomputable def record149 : BoundRecord := BoundRecord.ofCertificate #[] [[true,true],[true]] [] 6 case149 (by decide +kernel)
noncomputable def records149 : Array (Option BoundRecord) := #[(some record149)]
noncomputable def chunk149 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records149.getD (rank (s.drop 5)) none) 6 ([.separator,.one,.one,.separator,.one] ++ suf))
theorem chunk149_ok : chunk149 = true := by decide +kernel
end CyclicTag.Found.Size5
