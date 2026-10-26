import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case135 : Certificate := .halt 3
noncomputable def record135 : BoundRecord := BoundRecord.ofCertificate #[] [[true]] [false,false,false] 6 case135 (by decide +kernel)
noncomputable def records135 : Array (Option BoundRecord) := #[(some record135)]
noncomputable def chunk135 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records135.getD (rank (s.drop 5)) none) 6 ([.zero,.zero,.zero,.separator,.one] ++ suf))
theorem chunk135_ok : chunk135 = true := by decide +kernel
end CyclicTag.Found.Size5
