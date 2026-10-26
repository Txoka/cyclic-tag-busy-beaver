import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case238 : Certificate := .halt 2
noncomputable def record238 : BoundRecord := BoundRecord.ofCertificate #[] [[],[],[]] [true,true] 6 case238 (by decide +kernel)
noncomputable def records238 : Array (Option BoundRecord) := #[(some record238)]
noncomputable def chunk238 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records238.getD (rank (s.drop 5)) none) 6 ([.one,.one,.separator,.separator,.separator] ++ suf))
theorem chunk238_ok : chunk238 = true := by decide +kernel
end CyclicTag.Found.Size5
