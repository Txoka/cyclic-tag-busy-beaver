import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case83 : Certificate := .halt 0
noncomputable def record83 : BoundRecord := BoundRecord.ofCertificate #[] [[false,false,false,true]] [] 6 case83 (by decide +kernel)
noncomputable def records83 : Array (Option BoundRecord) := #[(some record83)]
noncomputable def chunk83 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records83.getD (rank (s.drop 5)) none) 6 ([.separator,.zero,.zero,.zero,.one] ++ suf))
theorem chunk83_ok : chunk83 = true := by decide +kernel
end CyclicTag.Found.Size5
