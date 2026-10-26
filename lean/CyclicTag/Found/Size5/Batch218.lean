import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case218 : Certificate := .halt 0
noncomputable def record218 : BoundRecord := BoundRecord.ofCertificate #[] [[false,false],[],[]] [] 6 case218 (by decide +kernel)
noncomputable def records218 : Array (Option BoundRecord) := #[(some record218)]
noncomputable def chunk218 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records218.getD (rank (s.drop 5)) none) 6 ([.separator,.zero,.zero,.separator,.separator] ++ suf))
theorem chunk218_ok : chunk218 = true := by decide +kernel
end CyclicTag.Found.Size5
