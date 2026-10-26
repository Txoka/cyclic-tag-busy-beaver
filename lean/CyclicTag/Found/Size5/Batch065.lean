import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case65 : Certificate := .halt 0
noncomputable def record65 : BoundRecord := BoundRecord.ofCertificate #[] [[false,true],[false]] [] 6 case65 (by decide +kernel)
noncomputable def records65 : Array (Option BoundRecord) := #[(some record65)]
noncomputable def chunk65 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records65.getD (rank (s.drop 5)) none) 6 ([.separator,.zero,.one,.separator,.zero] ++ suf))
theorem chunk65_ok : chunk65 = true := by decide +kernel
end CyclicTag.Found.Size5
