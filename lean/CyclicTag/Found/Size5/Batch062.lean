import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case62 : Certificate := .halt 0
noncomputable def record62 : BoundRecord := BoundRecord.ofCertificate #[] [[],[false],[false]] [] 6 case62 (by decide +kernel)
noncomputable def records62 : Array (Option BoundRecord) := #[(some record62)]
noncomputable def chunk62 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records62.getD (rank (s.drop 5)) none) 6 ([.separator,.separator,.zero,.separator,.zero] ++ suf))
theorem chunk62_ok : chunk62 = true := by decide +kernel
end CyclicTag.Found.Size5
