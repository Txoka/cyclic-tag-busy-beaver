import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case214 : Certificate := .halt 1
noncomputable def record214 : BoundRecord := BoundRecord.ofCertificate #[] [[],[true],[]] [true] 6 case214 (by decide +kernel)
noncomputable def records214 : Array (Option BoundRecord) := #[(some record214)]
noncomputable def chunk214 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records214.getD (rank (s.drop 5)) none) 6 ([.one,.separator,.separator,.one,.separator] ++ suf))
theorem chunk214_ok : chunk214 = true := by decide +kernel
end CyclicTag.Found.Size5
