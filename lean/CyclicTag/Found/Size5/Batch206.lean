import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case206 : Certificate := .halt 0
noncomputable def record206 : BoundRecord := BoundRecord.ofCertificate #[] [[],[true,true],[]] [] 6 case206 (by decide +kernel)
noncomputable def records206 : Array (Option BoundRecord) := #[(some record206)]
noncomputable def chunk206 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records206.getD (rank (s.drop 5)) none) 6 ([.separator,.separator,.one,.one,.separator] ++ suf))
theorem chunk206_ok : chunk206 = true := by decide +kernel
end CyclicTag.Found.Size5
