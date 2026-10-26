import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case167 : Certificate := .halt 0
noncomputable def record167 : BoundRecord := BoundRecord.ofCertificate #[] [[true,false,false],[]] [] 6 case167 (by decide +kernel)
noncomputable def records167 : Array (Option BoundRecord) := #[(some record167)]
noncomputable def chunk167 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records167.getD (rank (s.drop 5)) none) 6 ([.separator,.one,.zero,.zero,.separator] ++ suf))
theorem chunk167_ok : chunk167 = true := by decide +kernel
end CyclicTag.Found.Size5
