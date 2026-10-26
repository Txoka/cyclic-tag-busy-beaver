import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case80 : Certificate := .halt 0
noncomputable def record80 : BoundRecord := BoundRecord.ofCertificate #[] [[],[],[],[false]] [] 6 case80 (by decide +kernel)
noncomputable def records80 : Array (Option BoundRecord) := #[(some record80)]
noncomputable def chunk80 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records80.getD (rank (s.drop 5)) none) 6 ([.separator,.separator,.separator,.separator,.zero] ++ suf))
theorem chunk80_ok : chunk80 = true := by decide +kernel
end CyclicTag.Found.Size5
