import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case232 : Certificate := .halt 2
noncomputable def record232 : BoundRecord := BoundRecord.ofCertificate #[] [[true],[],[]] [true] 6 case232 (by decide +kernel)
noncomputable def records232 : Array (Option BoundRecord) := #[(some record232)]
noncomputable def chunk232 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records232.getD (rank (s.drop 5)) none) 6 ([.one,.separator,.one,.separator,.separator] ++ suf))
theorem chunk232_ok : chunk232 = true := by decide +kernel
end CyclicTag.Found.Size5
