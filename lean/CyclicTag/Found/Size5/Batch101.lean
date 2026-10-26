import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case101 : Certificate := .halt 0
noncomputable def record101 : BoundRecord := BoundRecord.ofCertificate #[] [[false],[false,true]] [] 6 case101 (by decide +kernel)
noncomputable def records101 : Array (Option BoundRecord) := #[(some record101)]
noncomputable def chunk101 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records101.getD (rank (s.drop 5)) none) 6 ([.separator,.zero,.separator,.zero,.one] ++ suf))
theorem chunk101_ok : chunk101 = true := by decide +kernel
end CyclicTag.Found.Size5
