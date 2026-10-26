import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case107 : Certificate := .halt 0
noncomputable def record107 : BoundRecord := BoundRecord.ofCertificate #[] [[],[],[false,true]] [] 6 case107 (by decide +kernel)
noncomputable def records107 : Array (Option BoundRecord) := #[(some record107)]
noncomputable def chunk107 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records107.getD (rank (s.drop 5)) none) 6 ([.separator,.separator,.separator,.zero,.one] ++ suf))
theorem chunk107_ok : chunk107 = true := by decide +kernel
end CyclicTag.Found.Size5
