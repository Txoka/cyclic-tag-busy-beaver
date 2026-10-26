import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case233 : Certificate := .halt 0
noncomputable def record233 : BoundRecord := BoundRecord.ofCertificate #[] [[],[true],[],[]] [] 6 case233 (by decide +kernel)
noncomputable def records233 : Array (Option BoundRecord) := #[(some record233)]
noncomputable def chunk233 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records233.getD (rank (s.drop 5)) none) 6 ([.separator,.separator,.one,.separator,.separator] ++ suf))
theorem chunk233_ok : chunk233 = true := by decide +kernel
end CyclicTag.Found.Size5
