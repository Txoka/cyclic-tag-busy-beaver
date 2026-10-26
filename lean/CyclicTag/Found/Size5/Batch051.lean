import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case51 : Certificate := .halt 1
noncomputable def record51 : BoundRecord := BoundRecord.ofCertificate #[] [[],[true,false]] [false] 6 case51 (by decide +kernel)
noncomputable def records51 : Array (Option BoundRecord) := #[(some record51)]
noncomputable def chunk51 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records51.getD (rank (s.drop 5)) none) 6 ([.zero,.separator,.separator,.one,.zero] ++ suf))
theorem chunk51_ok : chunk51 = true := by decide +kernel
end CyclicTag.Found.Size5
