import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case235 : Certificate := .halt 2
noncomputable def record235 : BoundRecord := BoundRecord.ofCertificate #[] [[],[],[]] [true,false] 6 case235 (by decide +kernel)
noncomputable def records235 : Array (Option BoundRecord) := #[(some record235)]
noncomputable def chunk235 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records235.getD (rank (s.drop 5)) none) 6 ([.one,.zero,.separator,.separator,.separator] ++ suf))
theorem chunk235_ok : chunk235 = true := by decide +kernel
end CyclicTag.Found.Size5
