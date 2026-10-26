import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case99 : Certificate := .halt 2
noncomputable def record99 : BoundRecord := BoundRecord.ofCertificate #[] [[false,true]] [false,false] 6 case99 (by decide +kernel)
noncomputable def records99 : Array (Option BoundRecord) := #[(some record99)]
noncomputable def chunk99 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records99.getD (rank (s.drop 5)) none) 6 ([.zero,.zero,.separator,.zero,.one] ++ suf))
theorem chunk99_ok : chunk99 = true := by decide +kernel
end CyclicTag.Found.Size5
