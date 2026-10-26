import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case73 : Certificate := .halt 2
noncomputable def record73 : BoundRecord := BoundRecord.ofCertificate #[] [[],[false]] [true,false] 6 case73 (by decide +kernel)
noncomputable def records73 : Array (Option BoundRecord) := #[(some record73)]
noncomputable def chunk73 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records73.getD (rank (s.drop 5)) none) 6 ([.one,.zero,.separator,.separator,.zero] ++ suf))
theorem chunk73_ok : chunk73 = true := by decide +kernel
end CyclicTag.Found.Size5
