import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case222 : Certificate := .halt 1
noncomputable def record222 : BoundRecord := BoundRecord.ofCertificate #[] [[false],[],[]] [false] 6 case222 (by decide +kernel)
noncomputable def records222 : Array (Option BoundRecord) := #[(some record222)]
noncomputable def chunk222 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records222.getD (rank (s.drop 5)) none) 6 ([.zero,.separator,.zero,.separator,.separator] ++ suf))
theorem chunk222_ok : chunk222 = true := by decide +kernel
end CyclicTag.Found.Size5
