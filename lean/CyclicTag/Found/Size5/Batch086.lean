import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case86 : Certificate := .halt 0
noncomputable def record86 : BoundRecord := BoundRecord.ofCertificate #[] [[true,false,false,true]] [] 6 case86 (by decide +kernel)
noncomputable def records86 : Array (Option BoundRecord) := #[(some record86)]
noncomputable def chunk86 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records86.getD (rank (s.drop 5)) none) 6 ([.separator,.one,.zero,.zero,.one] ++ suf))
theorem chunk86_ok : chunk86 = true := by decide +kernel
end CyclicTag.Found.Size5
