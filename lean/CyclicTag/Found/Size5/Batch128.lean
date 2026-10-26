import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case128 : Certificate := .halt 0
noncomputable def record128 : BoundRecord := BoundRecord.ofCertificate #[] [[false],[true,true]] [] 6 case128 (by decide +kernel)
noncomputable def records128 : Array (Option BoundRecord) := #[(some record128)]
noncomputable def chunk128 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records128.getD (rank (s.drop 5)) none) 6 ([.separator,.zero,.separator,.one,.one] ++ suf))
theorem chunk128_ok : chunk128 = true := by decide +kernel
end CyclicTag.Found.Size5
