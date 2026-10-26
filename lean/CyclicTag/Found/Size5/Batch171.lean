import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case171 : Certificate := .halt 4
noncomputable def record171 : BoundRecord := BoundRecord.ofCertificate #[] [[]] [false,false,true,false] 6 case171 (by decide +kernel)
noncomputable def records171 : Array (Option BoundRecord) := #[(some record171)]
noncomputable def chunk171 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records171.getD (rank (s.drop 5)) none) 6 ([.zero,.zero,.one,.zero,.separator] ++ suf))
theorem chunk171_ok : chunk171 = true := by decide +kernel
end CyclicTag.Found.Size5
