import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case22 : Certificate := .halt 6
noncomputable def record22 : BoundRecord := BoundRecord.ofCertificate #[] [[false,false]] [true,true] 6 case22 (by decide +kernel)
noncomputable def records22 : Array (Option BoundRecord) := #[(some record22)]
noncomputable def chunk22 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records22.getD (rank (s.drop 5)) none) 6 ([.one,.one,.separator,.zero,.zero] ++ suf))
theorem chunk22_ok : chunk22 = true := by decide +kernel
end CyclicTag.Found.Size5
