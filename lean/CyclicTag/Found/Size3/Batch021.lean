import CyclicTag.ProofRecords
import CyclicTag.Found.Size3.Long21.Proof
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size3
noncomputable def record21 : BoundRecord := CyclicTag.Found.Size3.Long21.boundRecord
noncomputable def records21 : Array (Option BoundRecord) := #[(some record21)]
noncomputable def chunk21 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records21.getD (rank (s.drop 3)) none) 2 ([.zero,.one,.separator] ++ suf))
theorem chunk21_ok : chunk21 = true := by decide +kernel
end CyclicTag.Found.Size3
