import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case169 : Certificate := .halt 3
noncomputable def record169 : BoundRecord := BoundRecord.ofCertificate #[] [[false,false],[]] [true] 6 case169 (by decide +kernel)
noncomputable def records169 : Array (Option BoundRecord) := #[(some record169)]
noncomputable def chunk169 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records169.getD (rank (s.drop 5)) none) 6 ([.one,.separator,.zero,.zero,.separator] ++ suf))
theorem chunk169_ok : chunk169 = true := by decide +kernel
end CyclicTag.Found.Size5
