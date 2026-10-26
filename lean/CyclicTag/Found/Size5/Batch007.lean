import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case7 : Certificate := .halt 4
noncomputable def record7 : BoundRecord := BoundRecord.ofCertificate #[] [[false,false,false]] [true] 6 case7 (by decide +kernel)
noncomputable def records7 : Array (Option BoundRecord) := #[(some record7)]
noncomputable def chunk7 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records7.getD (rank (s.drop 5)) none) 6 ([.one,.separator,.zero,.zero,.zero] ++ suf))
theorem chunk7_ok : chunk7 = true := by decide +kernel
end CyclicTag.Found.Size5
