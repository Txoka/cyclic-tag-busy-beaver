import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case215 : Certificate := .halt 0
noncomputable def record215 : BoundRecord := BoundRecord.ofCertificate #[] [[],[],[true],[]] [] 6 case215 (by decide +kernel)
noncomputable def records215 : Array (Option BoundRecord) := #[(some record215)]
noncomputable def chunk215 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records215.getD (rank (s.drop 5)) none) 6 ([.separator,.separator,.separator,.one,.separator] ++ suf))
theorem chunk215_ok : chunk215 = true := by decide +kernel
end CyclicTag.Found.Size5
