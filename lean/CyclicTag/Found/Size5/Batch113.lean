import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case113 : Certificate := .halt 0
noncomputable def record113 : BoundRecord := BoundRecord.ofCertificate #[] [[true,false,true,true]] [] 6 case113 (by decide +kernel)
noncomputable def records113 : Array (Option BoundRecord) := #[(some record113)]
noncomputable def chunk113 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records113.getD (rank (s.drop 5)) none) 6 ([.separator,.one,.zero,.one,.one] ++ suf))
theorem chunk113_ok : chunk113 = true := by decide +kernel
end CyclicTag.Found.Size5
