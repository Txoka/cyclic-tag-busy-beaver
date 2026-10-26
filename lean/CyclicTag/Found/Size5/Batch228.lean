import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case228 : Certificate := .halt 3
noncomputable def record228 : BoundRecord := BoundRecord.ofCertificate #[] [[],[]] [false,true,true] 6 case228 (by decide +kernel)
noncomputable def records228 : Array (Option BoundRecord) := #[(some record228)]
noncomputable def chunk228 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records228.getD (rank (s.drop 5)) none) 6 ([.zero,.one,.one,.separator,.separator] ++ suf))
theorem chunk228_ok : chunk228 = true := by decide +kernel
end CyclicTag.Found.Size5
