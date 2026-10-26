import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case161 : Certificate := .halt 0
noncomputable def record161 : BoundRecord := BoundRecord.ofCertificate #[] [[],[],[],[true]] [] 6 case161 (by decide +kernel)
noncomputable def records161 : Array (Option BoundRecord) := #[(some record161)]
noncomputable def chunk161 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records161.getD (rank (s.drop 5)) none) 6 ([.separator,.separator,.separator,.separator,.one] ++ suf))
theorem chunk161_ok : chunk161 = true := by decide +kernel
end CyclicTag.Found.Size5
