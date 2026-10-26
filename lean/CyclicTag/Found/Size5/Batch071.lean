import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case71 : Certificate := .halt 0
noncomputable def record71 : BoundRecord := BoundRecord.ofCertificate #[] [[],[true],[false]] [] 6 case71 (by decide +kernel)
noncomputable def records71 : Array (Option BoundRecord) := #[(some record71)]
noncomputable def chunk71 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records71.getD (rank (s.drop 5)) none) 6 ([.separator,.separator,.one,.separator,.zero] ++ suf))
theorem chunk71_ok : chunk71 = true := by decide +kernel
end CyclicTag.Found.Size5
