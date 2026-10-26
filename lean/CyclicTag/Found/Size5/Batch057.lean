import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case57 : Certificate := .halt 4
noncomputable def record57 : BoundRecord := BoundRecord.ofCertificate #[] [[false]] [false,true,false] 6 case57 (by decide +kernel)
noncomputable def records57 : Array (Option BoundRecord) := #[(some record57)]
noncomputable def chunk57 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records57.getD (rank (s.drop 5)) none) 6 ([.zero,.one,.zero,.separator,.zero] ++ suf))
theorem chunk57_ok : chunk57 = true := by decide +kernel
end CyclicTag.Found.Size5
