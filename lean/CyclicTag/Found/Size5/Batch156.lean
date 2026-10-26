import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case156 : Certificate := .halt 3
noncomputable def record156 : BoundRecord := BoundRecord.ofCertificate #[] [[],[true]] [false,true] 6 case156 (by decide +kernel)
noncomputable def records156 : Array (Option BoundRecord) := #[(some record156)]
noncomputable def chunk156 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records156.getD (rank (s.drop 5)) none) 6 ([.zero,.one,.separator,.separator,.one] ++ suf))
theorem chunk156_ok : chunk156 = true := by decide +kernel
end CyclicTag.Found.Size5
