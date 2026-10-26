import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case122 : Certificate := .halt 0
noncomputable def record122 : BoundRecord := BoundRecord.ofCertificate #[] [[true,true,true,true]] [] 6 case122 (by decide +kernel)
noncomputable def records122 : Array (Option BoundRecord) := #[(some record122)]
noncomputable def chunk122 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records122.getD (rank (s.drop 5)) none) 6 ([.separator,.one,.one,.one,.one] ++ suf))
theorem chunk122_ok : chunk122 = true := by decide +kernel
end CyclicTag.Found.Size5
