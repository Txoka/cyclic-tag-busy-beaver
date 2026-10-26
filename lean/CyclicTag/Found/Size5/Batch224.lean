import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case224 : Certificate := .halt 0
noncomputable def record224 : BoundRecord := BoundRecord.ofCertificate #[] [[],[false],[],[]] [] 6 case224 (by decide +kernel)
noncomputable def records224 : Array (Option BoundRecord) := #[(some record224)]
noncomputable def chunk224 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records224.getD (rank (s.drop 5)) none) 6 ([.separator,.separator,.zero,.separator,.separator] ++ suf))
theorem chunk224_ok : chunk224 = true := by decide +kernel
end CyclicTag.Found.Size5
