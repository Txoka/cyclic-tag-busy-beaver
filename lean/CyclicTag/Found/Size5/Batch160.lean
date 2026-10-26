import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case160 : Certificate := .halt 1
noncomputable def record160 : BoundRecord := BoundRecord.ofCertificate #[] [[],[],[true]] [true] 6 case160 (by decide +kernel)
noncomputable def records160 : Array (Option BoundRecord) := #[(some record160)]
noncomputable def chunk160 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records160.getD (rank (s.drop 5)) none) 6 ([.one,.separator,.separator,.separator,.one] ++ suf))
theorem chunk160_ok : chunk160 = true := by decide +kernel
end CyclicTag.Found.Size5
