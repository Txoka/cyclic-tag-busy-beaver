import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case68 : Certificate := .halt 0
noncomputable def record68 : BoundRecord := BoundRecord.ofCertificate #[] [[true,true],[false]] [] 6 case68 (by decide +kernel)
noncomputable def records68 : Array (Option BoundRecord) := #[(some record68)]
noncomputable def chunk68 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records68.getD (rank (s.drop 5)) none) 6 ([.separator,.one,.one,.separator,.zero] ++ suf))
theorem chunk68_ok : chunk68 = true := by decide +kernel
end CyclicTag.Found.Size5
