import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case241 : Certificate := .halt 1
noncomputable def record241 : BoundRecord := BoundRecord.ofCertificate #[] [[],[],[],[]] [true] 6 case241 (by decide +kernel)
noncomputable def records241 : Array (Option BoundRecord) := #[(some record241)]
noncomputable def chunk241 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records241.getD (rank (s.drop 5)) none) 6 ([.one,.separator,.separator,.separator,.separator] ++ suf))
theorem chunk241_ok : chunk241 = true := by decide +kernel
end CyclicTag.Found.Size5
