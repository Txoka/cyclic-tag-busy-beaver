import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case96 : Certificate := .halt 1
noncomputable def record96 : BoundRecord := BoundRecord.ofCertificate #[] [[true,false,true]] [false] 6 case96 (by decide +kernel)
noncomputable def records96 : Array (Option BoundRecord) := #[(some record96)]
noncomputable def chunk96 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records96.getD (rank (s.drop 5)) none) 6 ([.zero,.separator,.one,.zero,.one] ++ suf))
theorem chunk96_ok : chunk96 = true := by decide +kernel
end CyclicTag.Found.Size5
