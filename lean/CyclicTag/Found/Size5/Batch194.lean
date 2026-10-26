import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case194 : Certificate := .halt 0
noncomputable def record194 : BoundRecord := BoundRecord.ofCertificate #[] [[true,false,true],[]] [] 6 case194 (by decide +kernel)
noncomputable def records194 : Array (Option BoundRecord) := #[(some record194)]
noncomputable def chunk194 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records194.getD (rank (s.drop 5)) none) 6 ([.separator,.one,.zero,.one,.separator] ++ suf))
theorem chunk194_ok : chunk194 = true := by decide +kernel
end CyclicTag.Found.Size5
