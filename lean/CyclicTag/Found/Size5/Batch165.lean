import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case165 : Certificate := .halt 4
noncomputable def record165 : BoundRecord := BoundRecord.ofCertificate #[] [[]] [false,true,false,false] 6 case165 (by decide +kernel)
noncomputable def records165 : Array (Option BoundRecord) := #[(some record165)]
noncomputable def chunk165 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records165.getD (rank (s.drop 5)) none) 6 ([.zero,.one,.zero,.zero,.separator] ++ suf))
theorem chunk165_ok : chunk165 = true := by decide +kernel
end CyclicTag.Found.Size5
