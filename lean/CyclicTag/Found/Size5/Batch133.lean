import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case133 : Certificate := .halt 1
noncomputable def record133 : BoundRecord := BoundRecord.ofCertificate #[] [[],[true,true]] [true] 6 case133 (by decide +kernel)
noncomputable def records133 : Array (Option BoundRecord) := #[(some record133)]
noncomputable def chunk133 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records133.getD (rank (s.drop 5)) none) 6 ([.one,.separator,.separator,.one,.one] ++ suf))
theorem chunk133_ok : chunk133 = true := by decide +kernel
end CyclicTag.Found.Size5
