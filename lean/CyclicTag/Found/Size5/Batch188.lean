import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case188 : Certificate := .halt 0
noncomputable def record188 : BoundRecord := BoundRecord.ofCertificate #[] [[],[],[false],[]] [] 6 case188 (by decide +kernel)
noncomputable def records188 : Array (Option BoundRecord) := #[(some record188)]
noncomputable def chunk188 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records188.getD (rank (s.drop 5)) none) 6 ([.separator,.separator,.separator,.zero,.separator] ++ suf))
theorem chunk188_ok : chunk188 = true := by decide +kernel
end CyclicTag.Found.Size5
