import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case209 : Certificate := .halt 0
noncomputable def record209 : BoundRecord := BoundRecord.ofCertificate #[] [[false],[true],[]] [] 6 case209 (by decide +kernel)
noncomputable def records209 : Array (Option BoundRecord) := #[(some record209)]
noncomputable def chunk209 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records209.getD (rank (s.drop 5)) none) 6 ([.separator,.zero,.separator,.one,.separator] ++ suf))
theorem chunk209_ok : chunk209 = true := by decide +kernel
end CyclicTag.Found.Size5
