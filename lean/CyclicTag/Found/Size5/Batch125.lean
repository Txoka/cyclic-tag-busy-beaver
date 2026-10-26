import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case125 : Certificate := .halt 0
noncomputable def record125 : BoundRecord := BoundRecord.ofCertificate #[] [[],[true,true,true]] [] 6 case125 (by decide +kernel)
noncomputable def records125 : Array (Option BoundRecord) := #[(some record125)]
noncomputable def chunk125 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records125.getD (rank (s.drop 5)) none) 6 ([.separator,.separator,.one,.one,.one] ++ suf))
theorem chunk125_ok : chunk125 = true := by decide +kernel
end CyclicTag.Found.Size5
