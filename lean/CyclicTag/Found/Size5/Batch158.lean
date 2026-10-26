import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case158 : Certificate := .halt 0
noncomputable def record158 : BoundRecord := BoundRecord.ofCertificate #[] [[true],[],[true]] [] 6 case158 (by decide +kernel)
noncomputable def records158 : Array (Option BoundRecord) := #[(some record158)]
noncomputable def chunk158 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records158.getD (rank (s.drop 5)) none) 6 ([.separator,.one,.separator,.separator,.one] ++ suf))
theorem chunk158_ok : chunk158 = true := by decide +kernel
end CyclicTag.Found.Size5
