import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case227 : Certificate := .halt 0
noncomputable def record227 : BoundRecord := BoundRecord.ofCertificate #[] [[false,true],[],[]] [] 6 case227 (by decide +kernel)
noncomputable def records227 : Array (Option BoundRecord) := #[(some record227)]
noncomputable def chunk227 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records227.getD (rank (s.drop 5)) none) 6 ([.separator,.zero,.one,.separator,.separator] ++ suf))
theorem chunk227_ok : chunk227 = true := by decide +kernel
end CyclicTag.Found.Size5
