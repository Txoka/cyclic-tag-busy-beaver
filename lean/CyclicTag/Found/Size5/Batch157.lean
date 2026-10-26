import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case157 : Certificate := .halt 3
noncomputable def record157 : BoundRecord := BoundRecord.ofCertificate #[] [[],[true]] [true,true] 6 case157 (by decide +kernel)
noncomputable def records157 : Array (Option BoundRecord) := #[(some record157)]
noncomputable def chunk157 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records157.getD (rank (s.drop 5)) none) 6 ([.one,.one,.separator,.separator,.one] ++ suf))
theorem chunk157_ok : chunk157 = true := by decide +kernel
end CyclicTag.Found.Size5
