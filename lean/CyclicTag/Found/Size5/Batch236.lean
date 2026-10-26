import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case236 : Certificate := .halt 0
noncomputable def record236 : BoundRecord := BoundRecord.ofCertificate #[] [[false],[],[],[]] [] 6 case236 (by decide +kernel)
noncomputable def records236 : Array (Option BoundRecord) := #[(some record236)]
noncomputable def chunk236 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records236.getD (rank (s.drop 5)) none) 6 ([.separator,.zero,.separator,.separator,.separator] ++ suf))
theorem chunk236_ok : chunk236 = true := by decide +kernel
end CyclicTag.Found.Size5
