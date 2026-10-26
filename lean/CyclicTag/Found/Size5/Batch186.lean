import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case186 : Certificate := .halt 1
noncomputable def record186 : BoundRecord := BoundRecord.ofCertificate #[] [[],[false],[]] [false] 6 case186 (by decide +kernel)
noncomputable def records186 : Array (Option BoundRecord) := #[(some record186)]
noncomputable def chunk186 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records186.getD (rank (s.drop 5)) none) 6 ([.zero,.separator,.separator,.zero,.separator] ++ suf))
theorem chunk186_ok : chunk186 = true := by decide +kernel
end CyclicTag.Found.Size5
