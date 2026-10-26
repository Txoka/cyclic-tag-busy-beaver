import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case131 : Certificate := .halt 0
noncomputable def record131 : BoundRecord := BoundRecord.ofCertificate #[] [[true],[true,true]] [] 6 case131 (by decide +kernel)
noncomputable def records131 : Array (Option BoundRecord) := #[(some record131)]
noncomputable def chunk131 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records131.getD (rank (s.drop 5)) none) 6 ([.separator,.one,.separator,.one,.one] ++ suf))
theorem chunk131_ok : chunk131 = true := by decide +kernel
end CyclicTag.Found.Size5
