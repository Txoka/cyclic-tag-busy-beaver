import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case143 : Certificate := .halt 0
noncomputable def record143 : BoundRecord := BoundRecord.ofCertificate #[] [[],[false],[true]] [] 6 case143 (by decide +kernel)
noncomputable def records143 : Array (Option BoundRecord) := #[(some record143)]
noncomputable def chunk143 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records143.getD (rank (s.drop 5)) none) 6 ([.separator,.separator,.zero,.separator,.one] ++ suf))
theorem chunk143_ok : chunk143 = true := by decide +kernel
end CyclicTag.Found.Size5
