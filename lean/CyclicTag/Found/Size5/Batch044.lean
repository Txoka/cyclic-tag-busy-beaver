import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case44 : Certificate := .halt 0
noncomputable def record44 : BoundRecord := BoundRecord.ofCertificate #[] [[],[true,true,false]] [] 6 case44 (by decide +kernel)
noncomputable def records44 : Array (Option BoundRecord) := #[(some record44)]
noncomputable def chunk44 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records44.getD (rank (s.drop 5)) none) 6 ([.separator,.separator,.one,.one,.zero] ++ suf))
theorem chunk44_ok : chunk44 = true := by decide +kernel
end CyclicTag.Found.Size5
