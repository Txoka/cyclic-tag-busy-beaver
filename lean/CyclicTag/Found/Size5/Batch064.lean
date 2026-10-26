import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case64 : Certificate := .halt 5
noncomputable def record64 : BoundRecord := BoundRecord.ofCertificate #[] [[false]] [true,false,true] 6 case64 (by decide +kernel)
noncomputable def records64 : Array (Option BoundRecord) := #[(some record64)]
noncomputable def chunk64 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records64.getD (rank (s.drop 5)) none) 6 ([.one,.zero,.one,.separator,.zero] ++ suf))
theorem chunk64_ok : chunk64 = true := by decide +kernel
end CyclicTag.Found.Size5
