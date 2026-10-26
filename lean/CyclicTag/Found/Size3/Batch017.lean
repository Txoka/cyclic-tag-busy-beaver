import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size3
noncomputable def case17 : Certificate := .halt 0
noncomputable def record17 : BoundRecord := BoundRecord.ofCertificate #[] [[],[true]] [] 2 case17 (by decide +kernel)
noncomputable def records17 : Array (Option BoundRecord) := #[(some record17)]
noncomputable def chunk17 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records17.getD (rank (s.drop 3)) none) 2 ([.separator,.separator,.one] ++ suf))
theorem chunk17_ok : chunk17 = true := by decide +kernel
end CyclicTag.Found.Size3
