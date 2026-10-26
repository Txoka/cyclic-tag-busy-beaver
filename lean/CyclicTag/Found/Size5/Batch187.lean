import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case187 : Certificate := .halt 1
noncomputable def record187 : BoundRecord := BoundRecord.ofCertificate #[] [[],[false],[]] [true] 6 case187 (by decide +kernel)
noncomputable def records187 : Array (Option BoundRecord) := #[(some record187)]
noncomputable def chunk187 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records187.getD (rank (s.drop 5)) none) 6 ([.one,.separator,.separator,.zero,.separator] ++ suf))
theorem chunk187_ok : chunk187 = true := by decide +kernel
end CyclicTag.Found.Size5
