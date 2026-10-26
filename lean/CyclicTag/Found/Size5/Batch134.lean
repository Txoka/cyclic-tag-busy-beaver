import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case134 : Certificate := .halt 0
noncomputable def record134 : BoundRecord := BoundRecord.ofCertificate #[] [[],[],[true,true]] [] 6 case134 (by decide +kernel)
noncomputable def records134 : Array (Option BoundRecord) := #[(some record134)]
noncomputable def chunk134 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records134.getD (rank (s.drop 5)) none) 6 ([.separator,.separator,.separator,.one,.one] ++ suf))
theorem chunk134_ok : chunk134 = true := by decide +kernel
end CyclicTag.Found.Size5
