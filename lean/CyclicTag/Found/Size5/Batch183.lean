import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case183 : Certificate := .halt 2
noncomputable def record183 : BoundRecord := BoundRecord.ofCertificate #[] [[false],[]] [false,true] 6 case183 (by decide +kernel)
noncomputable def records183 : Array (Option BoundRecord) := #[(some record183)]
noncomputable def chunk183 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records183.getD (rank (s.drop 5)) none) 6 ([.zero,.one,.separator,.zero,.separator] ++ suf))
theorem chunk183_ok : chunk183 = true := by decide +kernel
end CyclicTag.Found.Size5
