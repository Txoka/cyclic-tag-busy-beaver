import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case77 : Certificate := .halt 0
noncomputable def record77 : BoundRecord := BoundRecord.ofCertificate #[] [[true],[],[false]] [] 6 case77 (by decide +kernel)
noncomputable def records77 : Array (Option BoundRecord) := #[(some record77)]
noncomputable def chunk77 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records77.getD (rank (s.drop 5)) none) 6 ([.separator,.one,.separator,.separator,.zero] ++ suf))
theorem chunk77_ok : chunk77 = true := by decide +kernel
end CyclicTag.Found.Size5
