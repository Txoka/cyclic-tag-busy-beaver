import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case221 : Certificate := .halt 0
noncomputable def record221 : BoundRecord := BoundRecord.ofCertificate #[] [[true,false],[],[]] [] 6 case221 (by decide +kernel)
noncomputable def records221 : Array (Option BoundRecord) := #[(some record221)]
noncomputable def chunk221 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records221.getD (rank (s.drop 5)) none) 6 ([.separator,.one,.zero,.separator,.separator] ++ suf))
theorem chunk221_ok : chunk221 = true := by decide +kernel
end CyclicTag.Found.Size5
