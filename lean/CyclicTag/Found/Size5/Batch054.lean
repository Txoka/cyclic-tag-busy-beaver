import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case54 : Certificate := .halt 3
noncomputable def record54 : BoundRecord := BoundRecord.ofCertificate #[] [[false]] [false,false,false] 6 case54 (by decide +kernel)
noncomputable def records54 : Array (Option BoundRecord) := #[(some record54)]
noncomputable def chunk54 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records54.getD (rank (s.drop 5)) none) 6 ([.zero,.zero,.zero,.separator,.zero] ++ suf))
theorem chunk54_ok : chunk54 = true := by decide +kernel
end CyclicTag.Found.Size5
