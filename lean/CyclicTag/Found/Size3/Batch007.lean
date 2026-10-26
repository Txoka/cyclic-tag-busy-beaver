import CyclicTag.ProofRecords
import CyclicTag.Found.Size3.Long7.Proof
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size3
noncomputable def record7 : BoundRecord := CyclicTag.Found.Size3.Long7.boundRecord
noncomputable def records7 : Array (Option BoundRecord) := #[(some record7)]
noncomputable def chunk7 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records7.getD (rank (s.drop 3)) none) 2 ([.one,.separator,.zero] ++ suf))
theorem chunk7_ok : chunk7 = true := by decide +kernel
end CyclicTag.Found.Size3
