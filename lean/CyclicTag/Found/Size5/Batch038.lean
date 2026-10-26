import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case38 : Certificate := .halt 0
noncomputable def record38 : BoundRecord := BoundRecord.ofCertificate #[] [[false,true,true,false]] [] 6 case38 (by decide +kernel)
noncomputable def records38 : Array (Option BoundRecord) := #[(some record38)]
noncomputable def chunk38 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records38.getD (rank (s.drop 5)) none) 6 ([.separator,.zero,.one,.one,.zero] ++ suf))
theorem chunk38_ok : chunk38 = true := by decide +kernel
end CyclicTag.Found.Size5
