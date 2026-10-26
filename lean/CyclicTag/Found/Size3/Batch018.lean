import CyclicTag.ProofRecords
import CyclicTag.Found.Size3.Long18.Proof
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size3
noncomputable def record18 : BoundRecord := CyclicTag.Found.Size3.Long18.boundRecord
noncomputable def records18 : Array (Option BoundRecord) := #[(some record18)]
noncomputable def chunk18 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records18.getD (rank (s.drop 3)) none) 2 ([.zero,.zero,.separator] ++ suf))
theorem chunk18_ok : chunk18 = true := by decide +kernel
end CyclicTag.Found.Size3
