import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case176 : Certificate := .halt 0
noncomputable def record176 : BoundRecord := BoundRecord.ofCertificate #[] [[true,true,false],[]] [] 6 case176 (by decide +kernel)
noncomputable def records176 : Array (Option BoundRecord) := #[(some record176)]
noncomputable def chunk176 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records176.getD (rank (s.drop 5)) none) 6 ([.separator,.one,.one,.zero,.separator] ++ suf))
theorem chunk176_ok : chunk176 = true := by decide +kernel
end CyclicTag.Found.Size5
