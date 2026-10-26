import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case189 : Certificate := .halt 4
noncomputable def record189 : BoundRecord := BoundRecord.ofCertificate #[] [[]] [false,false,false,true] 6 case189 (by decide +kernel)
noncomputable def records189 : Array (Option BoundRecord) := #[(some record189)]
noncomputable def chunk189 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records189.getD (rank (s.drop 5)) none) 6 ([.zero,.zero,.zero,.one,.separator] ++ suf))
theorem chunk189_ok : chunk189 = true := by decide +kernel
end CyclicTag.Found.Size5
