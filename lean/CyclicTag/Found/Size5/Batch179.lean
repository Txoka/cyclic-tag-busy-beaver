import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case179 : Certificate := .halt 0
noncomputable def record179 : BoundRecord := BoundRecord.ofCertificate #[] [[],[true,false],[]] [] 6 case179 (by decide +kernel)
noncomputable def records179 : Array (Option BoundRecord) := #[(some record179)]
noncomputable def chunk179 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records179.getD (rank (s.drop 5)) none) 6 ([.separator,.separator,.one,.zero,.separator] ++ suf))
theorem chunk179_ok : chunk179 = true := by decide +kernel
end CyclicTag.Found.Size5
