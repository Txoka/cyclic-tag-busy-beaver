import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case119 : Certificate := .halt 0
noncomputable def record119 : BoundRecord := BoundRecord.ofCertificate #[] [[false,true,true,true]] [] 6 case119 (by decide +kernel)
noncomputable def records119 : Array (Option BoundRecord) := #[(some record119)]
noncomputable def chunk119 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records119.getD (rank (s.drop 5)) none) 6 ([.separator,.zero,.one,.one,.one] ++ suf))
theorem chunk119_ok : chunk119 = true := by decide +kernel
end CyclicTag.Found.Size5
