import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case229 : Certificate := .halt 3
noncomputable def record229 : BoundRecord := BoundRecord.ofCertificate #[] [[],[]] [true,true,true] 6 case229 (by decide +kernel)
noncomputable def records229 : Array (Option BoundRecord) := #[(some record229)]
noncomputable def chunk229 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records229.getD (rank (s.drop 5)) none) 6 ([.one,.one,.one,.separator,.separator] ++ suf))
theorem chunk229_ok : chunk229 = true := by decide +kernel
end CyclicTag.Found.Size5
