import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case200 : Certificate := .halt 0
noncomputable def record200 : BoundRecord := BoundRecord.ofCertificate #[] [[false,true,true],[]] [] 6 case200 (by decide +kernel)
noncomputable def records200 : Array (Option BoundRecord) := #[(some record200)]
noncomputable def chunk200 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records200.getD (rank (s.drop 5)) none) 6 ([.separator,.zero,.one,.one,.separator] ++ suf))
theorem chunk200_ok : chunk200 = true := by decide +kernel
end CyclicTag.Found.Size5
