import CyclicTag.ProofRecords
import CyclicTag.Found.Size3.Long19.Proof
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size3
noncomputable def record19 : BoundRecord := CyclicTag.Found.Size3.Long19.boundRecord
noncomputable def records19 : Array (Option BoundRecord) := #[(some record19)]
noncomputable def chunk19 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records19.getD (rank (s.drop 3)) none) 2 ([.one,.zero,.separator] ++ suf))
theorem chunk19_ok : chunk19 = true := by decide +kernel
end CyclicTag.Found.Size3
