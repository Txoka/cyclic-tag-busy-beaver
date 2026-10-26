import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size3
noncomputable def case2 : Certificate := .halt 0
noncomputable def record2 : BoundRecord := BoundRecord.ofCertificate #[] [[false,false]] [] 2 case2 (by decide +kernel)
noncomputable def records2 : Array (Option BoundRecord) := #[(some record2)]
noncomputable def chunk2 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records2.getD (rank (s.drop 3)) none) 2 ([.separator,.zero,.zero] ++ suf))
theorem chunk2_ok : chunk2 = true := by decide +kernel
end CyclicTag.Found.Size3
