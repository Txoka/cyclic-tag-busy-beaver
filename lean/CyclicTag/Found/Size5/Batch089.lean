import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case89 : Certificate := .halt 0
noncomputable def record89 : BoundRecord := BoundRecord.ofCertificate #[] [[],[false,false,true]] [] 6 case89 (by decide +kernel)
noncomputable def records89 : Array (Option BoundRecord) := #[(some record89)]
noncomputable def chunk89 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records89.getD (rank (s.drop 5)) none) 6 ([.separator,.separator,.zero,.zero,.one] ++ suf))
theorem chunk89_ok : chunk89 = true := by decide +kernel
end CyclicTag.Found.Size5
