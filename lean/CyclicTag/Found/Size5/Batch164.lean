import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case164 : Certificate := .halt 0
noncomputable def record164 : BoundRecord := BoundRecord.ofCertificate #[] [[false,false,false],[]] [] 6 case164 (by decide +kernel)
noncomputable def records164 : Array (Option BoundRecord) := #[(some record164)]
noncomputable def chunk164 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records164.getD (rank (s.drop 5)) none) 6 ([.separator,.zero,.zero,.zero,.separator] ++ suf))
theorem chunk164_ok : chunk164 = true := by decide +kernel
end CyclicTag.Found.Size5
