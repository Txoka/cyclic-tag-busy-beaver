import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case137 : Certificate := .halt 0
noncomputable def record137 : BoundRecord := BoundRecord.ofCertificate #[] [[false,false],[true]] [] 6 case137 (by decide +kernel)
noncomputable def records137 : Array (Option BoundRecord) := #[(some record137)]
noncomputable def chunk137 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records137.getD (rank (s.drop 5)) none) 6 ([.separator,.zero,.zero,.separator,.one] ++ suf))
theorem chunk137_ok : chunk137 = true := by decide +kernel
end CyclicTag.Found.Size5
