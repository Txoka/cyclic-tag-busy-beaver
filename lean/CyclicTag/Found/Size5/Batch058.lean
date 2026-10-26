import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case58 : Certificate := .halt 5
noncomputable def record58 : BoundRecord := BoundRecord.ofCertificate #[] [[false]] [true,true,false] 6 case58 (by decide +kernel)
noncomputable def records58 : Array (Option BoundRecord) := #[(some record58)]
noncomputable def chunk58 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records58.getD (rank (s.drop 5)) none) 6 ([.one,.one,.zero,.separator,.zero] ++ suf))
theorem chunk58_ok : chunk58 = true := by decide +kernel
end CyclicTag.Found.Size5
