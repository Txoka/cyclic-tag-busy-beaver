import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case50 : Certificate := .halt 0
noncomputable def record50 : BoundRecord := BoundRecord.ofCertificate #[] [[true],[true,false]] [] 6 case50 (by decide +kernel)
noncomputable def records50 : Array (Option BoundRecord) := #[(some record50)]
noncomputable def chunk50 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records50.getD (rank (s.drop 5)) none) 6 ([.separator,.one,.separator,.one,.zero] ++ suf))
theorem chunk50_ok : chunk50 = true := by decide +kernel
end CyclicTag.Found.Size5
