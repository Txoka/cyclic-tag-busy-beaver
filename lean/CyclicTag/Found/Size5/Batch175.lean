import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case175 : Certificate := .halt 4
noncomputable def record175 : BoundRecord := BoundRecord.ofCertificate #[] [[]] [true,true,true,false] 6 case175 (by decide +kernel)
noncomputable def records175 : Array (Option BoundRecord) := #[(some record175)]
noncomputable def chunk175 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records175.getD (rank (s.drop 5)) none) 6 ([.one,.one,.one,.zero,.separator] ++ suf))
theorem chunk175_ok : chunk175 = true := by decide +kernel
end CyclicTag.Found.Size5
