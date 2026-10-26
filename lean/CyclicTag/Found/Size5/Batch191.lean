import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case191 : Certificate := .halt 0
noncomputable def record191 : BoundRecord := BoundRecord.ofCertificate #[] [[false,false,true],[]] [] 6 case191 (by decide +kernel)
noncomputable def records191 : Array (Option BoundRecord) := #[(some record191)]
noncomputable def chunk191 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records191.getD (rank (s.drop 5)) none) 6 ([.separator,.zero,.zero,.one,.separator] ++ suf))
theorem chunk191_ok : chunk191 = true := by decide +kernel
end CyclicTag.Found.Size5
