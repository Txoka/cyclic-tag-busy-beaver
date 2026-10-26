import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case162 : Certificate := .halt 4
noncomputable def record162 : BoundRecord := BoundRecord.ofCertificate #[] [[]] [false,false,false,false] 6 case162 (by decide +kernel)
noncomputable def records162 : Array (Option BoundRecord) := #[(some record162)]
noncomputable def chunk162 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records162.getD (rank (s.drop 5)) none) 6 ([.zero,.zero,.zero,.zero,.separator] ++ suf))
theorem chunk162_ok : chunk162 = true := by decide +kernel
end CyclicTag.Found.Size5
