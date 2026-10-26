import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case201 : Certificate := .halt 4
noncomputable def record201 : BoundRecord := BoundRecord.ofCertificate #[] [[]] [false,true,true,true] 6 case201 (by decide +kernel)
noncomputable def records201 : Array (Option BoundRecord) := #[(some record201)]
noncomputable def chunk201 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records201.getD (rank (s.drop 5)) none) 6 ([.zero,.one,.one,.one,.separator] ++ suf))
theorem chunk201_ok : chunk201 = true := by decide +kernel
end CyclicTag.Found.Size5
