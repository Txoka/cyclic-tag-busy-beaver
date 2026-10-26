import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case95 : Certificate := .halt 0
noncomputable def record95 : BoundRecord := BoundRecord.ofCertificate #[] [[true,true,false,true]] [] 6 case95 (by decide +kernel)
noncomputable def records95 : Array (Option BoundRecord) := #[(some record95)]
noncomputable def chunk95 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records95.getD (rank (s.drop 5)) none) 6 ([.separator,.one,.one,.zero,.one] ++ suf))
theorem chunk95_ok : chunk95 = true := by decide +kernel
end CyclicTag.Found.Size5
