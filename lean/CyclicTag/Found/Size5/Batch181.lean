import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case181 : Certificate := .halt 3
noncomputable def record181 : BoundRecord := BoundRecord.ofCertificate #[] [[false],[]] [true,false] 6 case181 (by decide +kernel)
noncomputable def records181 : Array (Option BoundRecord) := #[(some record181)]
noncomputable def chunk181 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records181.getD (rank (s.drop 5)) none) 6 ([.one,.zero,.separator,.zero,.separator] ++ suf))
theorem chunk181_ok : chunk181 = true := by decide +kernel
end CyclicTag.Found.Size5
