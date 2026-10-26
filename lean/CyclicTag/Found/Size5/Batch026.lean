import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case26 : Certificate := .halt 0
noncomputable def record26 : BoundRecord := BoundRecord.ofCertificate #[] [[],[],[false,false]] [] 6 case26 (by decide +kernel)
noncomputable def records26 : Array (Option BoundRecord) := #[(some record26)]
noncomputable def chunk26 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records26.getD (rank (s.drop 5)) none) 6 ([.separator,.separator,.separator,.zero,.zero] ++ suf))
theorem chunk26_ok : chunk26 = true := by decide +kernel
end CyclicTag.Found.Size5
