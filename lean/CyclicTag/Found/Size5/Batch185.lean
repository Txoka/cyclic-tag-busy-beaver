import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case185 : Certificate := .halt 0
noncomputable def record185 : BoundRecord := BoundRecord.ofCertificate #[] [[true],[false],[]] [] 6 case185 (by decide +kernel)
noncomputable def records185 : Array (Option BoundRecord) := #[(some record185)]
noncomputable def chunk185 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records185.getD (rank (s.drop 5)) none) 6 ([.separator,.one,.separator,.zero,.separator] ++ suf))
theorem chunk185_ok : chunk185 = true := by decide +kernel
end CyclicTag.Found.Size5
