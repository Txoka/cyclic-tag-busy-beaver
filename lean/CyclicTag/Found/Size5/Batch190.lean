import CyclicTag.ProofRecords
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case190 : Certificate := .halt 4
noncomputable def record190 : BoundRecord := BoundRecord.ofCertificate #[] [[]] [true,false,false,true] 6 case190 (by decide +kernel)
noncomputable def records190 : Array (Option BoundRecord) := #[(some record190)]
noncomputable def chunk190 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records190.getD (rank (s.drop 5)) none) 6 ([.one,.zero,.zero,.one,.separator] ++ suf))
theorem chunk190_ok : chunk190 = true := by decide +kernel
end CyclicTag.Found.Size5
