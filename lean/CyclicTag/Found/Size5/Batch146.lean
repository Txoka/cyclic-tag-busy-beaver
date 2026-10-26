import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case146 : Certificate := .halt 0
noncomputable def record146 : BoundRecord := BoundRecord.ofCertificate #[] [[false,true],[true]] [] 6 case146 (by decide +kernel)
noncomputable def records146 : Array (Option BoundRecord) := #[(some record146)]
noncomputable def chunk146 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records146.getD (rank (s.drop 5)) none) 6 ([.separator,.zero,.one,.separator,.one] ++ suf))
theorem chunk146_ok : chunk146 = true := by decide +kernel
end CyclicTag.Found.Size5
