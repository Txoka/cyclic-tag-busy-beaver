import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case52 : Certificate := .halt 1
noncomputable def record52 : BoundRecord := BoundRecord.ofCertificate #[] [[],[true,false]] [true] 6 case52 (by decide +kernel)
noncomputable def records52 : Array (Option BoundRecord) := #[(some record52)]
noncomputable def chunk52 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records52.getD (rank (s.drop 5)) none) 6 ([.one,.separator,.separator,.one,.zero] ++ suf))
theorem chunk52_ok : chunk52 = true := by decide +kernel
end CyclicTag.Found.Size5
