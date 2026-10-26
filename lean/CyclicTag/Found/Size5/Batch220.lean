import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case220 : Certificate := .halt 3
noncomputable def record220 : BoundRecord := BoundRecord.ofCertificate #[] [[],[]] [true,true,false] 6 case220 (by decide +kernel)
noncomputable def records220 : Array (Option BoundRecord) := #[(some record220)]
noncomputable def chunk220 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records220.getD (rank (s.drop 5)) none) 6 ([.one,.one,.zero,.separator,.separator] ++ suf))
theorem chunk220_ok : chunk220 = true := by decide +kernel
end CyclicTag.Found.Size5
