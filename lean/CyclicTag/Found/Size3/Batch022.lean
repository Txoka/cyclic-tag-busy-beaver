import CyclicTag.ProofRecords
import CyclicTag.Found.Size3.Long22.Proof
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size3
noncomputable def record22 : BoundRecord := CyclicTag.Found.Size3.Long22.boundRecord
noncomputable def records22 : Array (Option BoundRecord) := #[(some record22)]
noncomputable def chunk22 : Bool := (codes 0).all (fun suf => checkRecordCode (fun s => records22.getD (rank (s.drop 3)) none) 2 ([.one,.one,.separator] ++ suf))
theorem chunk22_ok : chunk22 = true := by decide +kernel
end CyclicTag.Found.Size3
