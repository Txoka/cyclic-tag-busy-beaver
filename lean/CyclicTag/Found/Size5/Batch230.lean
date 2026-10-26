import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case230 : Certificate := .halt 0
noncomputable def record230 : BoundRecord := BoundRecord.ofCertificate #[] [[true,true],[],[]] [] 6 case230 (by decide +kernel)
noncomputable def records230 : Array (Option BoundRecord) := #[(some record230)]
noncomputable def chunk230 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records230.getD (rank (s.drop 5)) none) 6 ([.separator,.one,.one,.separator,.separator] ++ suf))
theorem chunk230_ok : chunk230 = true := by decide +kernel
end CyclicTag.Found.Size5
