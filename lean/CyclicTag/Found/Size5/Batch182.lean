import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case182 : Certificate := .halt 0
noncomputable def record182 : BoundRecord := BoundRecord.ofCertificate #[] [[false],[false],[]] [] 6 case182 (by decide +kernel)
noncomputable def records182 : Array (Option BoundRecord) := #[(some record182)]
noncomputable def chunk182 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records182.getD (rank (s.drop 5)) none) 6 ([.separator,.zero,.separator,.zero,.separator] ++ suf))
theorem chunk182_ok : chunk182 = true := by decide +kernel
end CyclicTag.Found.Size5
