import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case173 : Certificate := .halt 0
noncomputable def record173 : BoundRecord := BoundRecord.ofCertificate #[] [[false,true,false],[]] [] 6 case173 (by decide +kernel)
noncomputable def records173 : Array (Option BoundRecord) := #[(some record173)]
noncomputable def chunk173 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records173.getD (rank (s.drop 5)) none) 6 ([.separator,.zero,.one,.zero,.separator] ++ suf))
theorem chunk173_ok : chunk173 = true := by decide +kernel
end CyclicTag.Found.Size5
