import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case106 : Certificate := .halt 1
noncomputable def record106 : BoundRecord := BoundRecord.ofCertificate #[] [[],[false,true]] [true] 6 case106 (by decide +kernel)
noncomputable def records106 : Array (Option BoundRecord) := #[(some record106)]
noncomputable def chunk106 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records106.getD (rank (s.drop 5)) none) 6 ([.one,.separator,.separator,.zero,.one] ++ suf))
theorem chunk106_ok : chunk106 = true := by decide +kernel
end CyclicTag.Found.Size5
