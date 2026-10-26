import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case210 : Certificate := .halt 2
noncomputable def record210 : BoundRecord := BoundRecord.ofCertificate #[] [[true],[]] [false,true] 6 case210 (by decide +kernel)
noncomputable def records210 : Array (Option BoundRecord) := #[(some record210)]
noncomputable def chunk210 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records210.getD (rank (s.drop 5)) none) 6 ([.zero,.one,.separator,.one,.separator] ++ suf))
theorem chunk210_ok : chunk210 = true := by decide +kernel
end CyclicTag.Found.Size5
