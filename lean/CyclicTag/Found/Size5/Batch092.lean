import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case92 : Certificate := .halt 0
noncomputable def record92 : BoundRecord := BoundRecord.ofCertificate #[] [[false,true,false,true]] [] 6 case92 (by decide +kernel)
noncomputable def records92 : Array (Option BoundRecord) := #[(some record92)]
noncomputable def chunk92 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records92.getD (rank (s.drop 5)) none) 6 ([.separator,.zero,.one,.zero,.one] ++ suf))
theorem chunk92_ok : chunk92 = true := by decide +kernel
end CyclicTag.Found.Size5
