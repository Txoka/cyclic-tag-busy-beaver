import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case116 : Certificate := .halt 0
noncomputable def record116 : BoundRecord := BoundRecord.ofCertificate #[] [[],[false,true,true]] [] 6 case116 (by decide +kernel)
noncomputable def records116 : Array (Option BoundRecord) := #[(some record116)]
noncomputable def chunk116 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records116.getD (rank (s.drop 5)) none) 6 ([.separator,.separator,.zero,.one,.one] ++ suf))
theorem chunk116_ok : chunk116 = true := by decide +kernel
end CyclicTag.Found.Size5
