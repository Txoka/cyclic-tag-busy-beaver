import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case203 : Certificate := .halt 0
noncomputable def record203 : BoundRecord := BoundRecord.ofCertificate #[] [[true,true,true],[]] [] 6 case203 (by decide +kernel)
noncomputable def records203 : Array (Option BoundRecord) := #[(some record203)]
noncomputable def chunk203 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records203.getD (rank (s.drop 5)) none) 6 ([.separator,.one,.one,.one,.separator] ++ suf))
theorem chunk203_ok : chunk203 = true := by decide +kernel
end CyclicTag.Found.Size5
