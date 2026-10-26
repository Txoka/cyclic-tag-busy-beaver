import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case193 : Certificate := .halt 4
noncomputable def record193 : BoundRecord := BoundRecord.ofCertificate #[] [[]] [true,true,false,true] 6 case193 (by decide +kernel)
noncomputable def records193 : Array (Option BoundRecord) := #[(some record193)]
noncomputable def chunk193 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records193.getD (rank (s.drop 5)) none) 6 ([.one,.one,.zero,.one,.separator] ++ suf))
theorem chunk193_ok : chunk193 = true := by decide +kernel
end CyclicTag.Found.Size5
