import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case78 : Certificate := .halt 1
noncomputable def record78 : BoundRecord := BoundRecord.ofCertificate #[] [[],[],[false]] [false] 6 case78 (by decide +kernel)
noncomputable def records78 : Array (Option BoundRecord) := #[(some record78)]
noncomputable def chunk78 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records78.getD (rank (s.drop 5)) none) 6 ([.zero,.separator,.separator,.separator,.zero] ++ suf))
theorem chunk78_ok : chunk78 = true := by decide +kernel
end CyclicTag.Found.Size5
