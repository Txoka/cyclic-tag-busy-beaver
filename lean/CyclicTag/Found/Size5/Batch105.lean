import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case105 : Certificate := .halt 1
noncomputable def record105 : BoundRecord := BoundRecord.ofCertificate #[] [[],[false,true]] [false] 6 case105 (by decide +kernel)
noncomputable def records105 : Array (Option BoundRecord) := #[(some record105)]
noncomputable def chunk105 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records105.getD (rank (s.drop 5)) none) 6 ([.zero,.separator,.separator,.zero,.one] ++ suf))
theorem chunk105_ok : chunk105 = true := by decide +kernel
end CyclicTag.Found.Size5
