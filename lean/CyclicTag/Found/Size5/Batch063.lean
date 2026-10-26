import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case63 : Certificate := .halt 4
noncomputable def record63 : BoundRecord := BoundRecord.ofCertificate #[] [[false]] [false,false,true] 6 case63 (by decide +kernel)
noncomputable def records63 : Array (Option BoundRecord) := #[(some record63)]
noncomputable def chunk63 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records63.getD (rank (s.drop 5)) none) 6 ([.zero,.zero,.one,.separator,.zero] ++ suf))
theorem chunk63_ok : chunk63 = true := by decide +kernel
end CyclicTag.Found.Size5
