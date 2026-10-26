import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case126 : Certificate := .halt 2
noncomputable def record126 : BoundRecord := BoundRecord.ofCertificate #[] [[true,true]] [false,false] 6 case126 (by decide +kernel)
noncomputable def records126 : Array (Option BoundRecord) := #[(some record126)]
noncomputable def chunk126 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records126.getD (rank (s.drop 5)) none) 6 ([.zero,.zero,.separator,.one,.one] ++ suf))
theorem chunk126_ok : chunk126 = true := by decide +kernel
end CyclicTag.Found.Size5
