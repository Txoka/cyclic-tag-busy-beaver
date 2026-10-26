import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case110 : Certificate := .halt 0
noncomputable def record110 : BoundRecord := BoundRecord.ofCertificate #[] [[false,false,true,true]] [] 6 case110 (by decide +kernel)
noncomputable def records110 : Array (Option BoundRecord) := #[(some record110)]
noncomputable def chunk110 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records110.getD (rank (s.drop 5)) none) 6 ([.separator,.zero,.zero,.one,.one] ++ suf))
theorem chunk110_ok : chunk110 = true := by decide +kernel
end CyclicTag.Found.Size5
