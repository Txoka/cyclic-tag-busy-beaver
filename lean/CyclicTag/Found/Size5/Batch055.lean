import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case55 : Certificate := .halt 4
noncomputable def record55 : BoundRecord := BoundRecord.ofCertificate #[] [[false]] [true,false,false] 6 case55 (by decide +kernel)
noncomputable def records55 : Array (Option BoundRecord) := #[(some record55)]
noncomputable def chunk55 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records55.getD (rank (s.drop 5)) none) 6 ([.one,.zero,.zero,.separator,.zero] ++ suf))
theorem chunk55_ok : chunk55 = true := by decide +kernel
end CyclicTag.Found.Size5
