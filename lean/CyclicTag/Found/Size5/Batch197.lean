import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case197 : Certificate := .halt 0
noncomputable def record197 : BoundRecord := BoundRecord.ofCertificate #[] [[],[false,true],[]] [] 6 case197 (by decide +kernel)
noncomputable def records197 : Array (Option BoundRecord) := #[(some record197)]
noncomputable def chunk197 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records197.getD (rank (s.drop 5)) none) 6 ([.separator,.separator,.zero,.one,.separator] ++ suf))
theorem chunk197_ok : chunk197 = true := by decide +kernel
end CyclicTag.Found.Size5
