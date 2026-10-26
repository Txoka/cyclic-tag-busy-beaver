import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case152 : Certificate := .halt 0
noncomputable def record152 : BoundRecord := BoundRecord.ofCertificate #[] [[],[true],[true]] [] 6 case152 (by decide +kernel)
noncomputable def records152 : Array (Option BoundRecord) := #[(some record152)]
noncomputable def chunk152 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records152.getD (rank (s.drop 5)) none) 6 ([.separator,.separator,.one,.separator,.one] ++ suf))
theorem chunk152_ok : chunk152 = true := by decide +kernel
end CyclicTag.Found.Size5
