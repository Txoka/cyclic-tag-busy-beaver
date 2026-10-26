import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case47 : Certificate := .halt 0
noncomputable def record47 : BoundRecord := BoundRecord.ofCertificate #[] [[false],[true,false]] [] 6 case47 (by decide +kernel)
noncomputable def records47 : Array (Option BoundRecord) := #[(some record47)]
noncomputable def chunk47 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records47.getD (rank (s.drop 5)) none) 6 ([.separator,.zero,.separator,.one,.zero] ++ suf))
theorem chunk47_ok : chunk47 = true := by decide +kernel
end CyclicTag.Found.Size5
