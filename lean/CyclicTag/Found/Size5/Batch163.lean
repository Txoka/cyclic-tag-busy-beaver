import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case163 : Certificate := .halt 4
noncomputable def record163 : BoundRecord := BoundRecord.ofCertificate #[] [[]] [true,false,false,false] 6 case163 (by decide +kernel)
noncomputable def records163 : Array (Option BoundRecord) := #[(some record163)]
noncomputable def chunk163 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records163.getD (rank (s.drop 5)) none) 6 ([.one,.zero,.zero,.zero,.separator] ++ suf))
theorem chunk163_ok : chunk163 = true := by decide +kernel
end CyclicTag.Found.Size5
