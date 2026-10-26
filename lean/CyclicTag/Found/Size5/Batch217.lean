import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case217 : Certificate := .halt 3
noncomputable def record217 : BoundRecord := BoundRecord.ofCertificate #[] [[],[]] [true,false,false] 6 case217 (by decide +kernel)
noncomputable def records217 : Array (Option BoundRecord) := #[(some record217)]
noncomputable def chunk217 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records217.getD (rank (s.drop 5)) none) 6 ([.one,.zero,.zero,.separator,.separator] ++ suf))
theorem chunk217_ok : chunk217 = true := by decide +kernel
end CyclicTag.Found.Size5
