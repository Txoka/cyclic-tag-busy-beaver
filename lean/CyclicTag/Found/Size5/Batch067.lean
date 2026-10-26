import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case67 : Certificate := .halt 6
noncomputable def record67 : BoundRecord := BoundRecord.ofCertificate #[] [[false]] [true,true,true] 6 case67 (by decide +kernel)
noncomputable def records67 : Array (Option BoundRecord) := #[(some record67)]
noncomputable def chunk67 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records67.getD (rank (s.drop 5)) none) 6 ([.one,.one,.one,.separator,.zero] ++ suf))
theorem chunk67_ok : chunk67 = true := by decide +kernel
end CyclicTag.Found.Size5
