import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case166 : Certificate := .halt 4
noncomputable def record166 : BoundRecord := BoundRecord.ofCertificate #[] [[]] [true,true,false,false] 6 case166 (by decide +kernel)
noncomputable def records166 : Array (Option BoundRecord) := #[(some record166)]
noncomputable def chunk166 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records166.getD (rank (s.drop 5)) none) 6 ([.one,.one,.zero,.zero,.separator] ++ suf))
theorem chunk166_ok : chunk166 = true := by decide +kernel
end CyclicTag.Found.Size5
