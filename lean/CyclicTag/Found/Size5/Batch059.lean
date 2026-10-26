import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case59 : Certificate := .halt 0
noncomputable def record59 : BoundRecord := BoundRecord.ofCertificate #[] [[true,false],[false]] [] 6 case59 (by decide +kernel)
noncomputable def records59 : Array (Option BoundRecord) := #[(some record59)]
noncomputable def chunk59 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records59.getD (rank (s.drop 5)) none) 6 ([.separator,.one,.zero,.separator,.zero] ++ suf))
theorem chunk59_ok : chunk59 = true := by decide +kernel
end CyclicTag.Found.Size5
