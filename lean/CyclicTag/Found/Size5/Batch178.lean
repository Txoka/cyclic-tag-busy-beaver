import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case178 : Certificate := .halt 3
noncomputable def record178 : BoundRecord := BoundRecord.ofCertificate #[] [[true,false],[]] [true] 6 case178 (by decide +kernel)
noncomputable def records178 : Array (Option BoundRecord) := #[(some record178)]
noncomputable def chunk178 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records178.getD (rank (s.drop 5)) none) 6 ([.one,.separator,.one,.zero,.separator] ++ suf))
theorem chunk178_ok : chunk178 = true := by decide +kernel
end CyclicTag.Found.Size5
