import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case98 : Certificate := .halt 0
noncomputable def record98 : BoundRecord := BoundRecord.ofCertificate #[] [[],[true,false,true]] [] 6 case98 (by decide +kernel)
noncomputable def records98 : Array (Option BoundRecord) := #[(some record98)]
noncomputable def chunk98 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records98.getD (rank (s.drop 5)) none) 6 ([.separator,.separator,.one,.zero,.one] ++ suf))
theorem chunk98_ok : chunk98 = true := by decide +kernel
end CyclicTag.Found.Size5
