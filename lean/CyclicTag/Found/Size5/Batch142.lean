import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case142 : Certificate := .halt 2
noncomputable def record142 : BoundRecord := BoundRecord.ofCertificate #[] [[false],[true]] [true] 6 case142 (by decide +kernel)
noncomputable def records142 : Array (Option BoundRecord) := #[(some record142)]
noncomputable def chunk142 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records142.getD (rank (s.drop 5)) none) 6 ([.one,.separator,.zero,.separator,.one] ++ suf))
theorem chunk142_ok : chunk142 = true := by decide +kernel
end CyclicTag.Found.Size5
