import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case223 : Certificate := .halt 2
noncomputable def record223 : BoundRecord := BoundRecord.ofCertificate #[] [[false],[],[]] [true] 6 case223 (by decide +kernel)
noncomputable def records223 : Array (Option BoundRecord) := #[(some record223)]
noncomputable def chunk223 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records223.getD (rank (s.drop 5)) none) 6 ([.one,.separator,.zero,.separator,.separator] ++ suf))
theorem chunk223_ok : chunk223 = true := by decide +kernel
end CyclicTag.Found.Size5
