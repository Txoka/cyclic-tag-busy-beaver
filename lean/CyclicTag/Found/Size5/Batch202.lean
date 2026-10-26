import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case202 : Certificate := .halt 4
noncomputable def record202 : BoundRecord := BoundRecord.ofCertificate #[] [[]] [true,true,true,true] 6 case202 (by decide +kernel)
noncomputable def records202 : Array (Option BoundRecord) := #[(some record202)]
noncomputable def chunk202 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records202.getD (rank (s.drop 5)) none) 6 ([.one,.one,.one,.one,.separator] ++ suf))
theorem chunk202_ok : chunk202 = true := by decide +kernel
end CyclicTag.Found.Size5
