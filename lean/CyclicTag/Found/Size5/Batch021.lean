import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case21 : Certificate := .halt 4
noncomputable def record21 : BoundRecord := BoundRecord.ofCertificate #[] [[false,false]] [false,true] 6 case21 (by decide +kernel)
noncomputable def records21 : Array (Option BoundRecord) := #[(some record21)]
noncomputable def chunk21 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records21.getD (rank (s.drop 5)) none) 6 ([.zero,.one,.separator,.zero,.zero] ++ suf))
theorem chunk21_ok : chunk21 = true := by decide +kernel
end CyclicTag.Found.Size5
