import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case211 : Certificate := .halt 4
noncomputable def record211 : BoundRecord := BoundRecord.ofCertificate #[] [[true],[]] [true,true] 6 case211 (by decide +kernel)
noncomputable def records211 : Array (Option BoundRecord) := #[(some record211)]
noncomputable def chunk211 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records211.getD (rank (s.drop 5)) none) 6 ([.one,.one,.separator,.one,.separator] ++ suf))
theorem chunk211_ok : chunk211 = true := by decide +kernel
end CyclicTag.Found.Size5
