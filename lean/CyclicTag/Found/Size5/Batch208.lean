import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case208 : Certificate := .halt 4
noncomputable def record208 : BoundRecord := BoundRecord.ofCertificate #[] [[true],[]] [true,false] 6 case208 (by decide +kernel)
noncomputable def records208 : Array (Option BoundRecord) := #[(some record208)]
noncomputable def chunk208 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records208.getD (rank (s.drop 5)) none) 6 ([.one,.zero,.separator,.one,.separator] ++ suf))
theorem chunk208_ok : chunk208 = true := by decide +kernel
end CyclicTag.Found.Size5
