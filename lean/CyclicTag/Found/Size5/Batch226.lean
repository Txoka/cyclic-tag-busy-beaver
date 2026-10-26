import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case226 : Certificate := .halt 3
noncomputable def record226 : BoundRecord := BoundRecord.ofCertificate #[] [[],[]] [true,false,true] 6 case226 (by decide +kernel)
noncomputable def records226 : Array (Option BoundRecord) := #[(some record226)]
noncomputable def chunk226 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records226.getD (rank (s.drop 5)) none) 6 ([.one,.zero,.one,.separator,.separator] ++ suf))
theorem chunk226_ok : chunk226 = true := by decide +kernel
end CyclicTag.Found.Size5
