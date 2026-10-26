import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def certificates1 : Array Certificate := #[.halt 0]
noncomputable def chunk1 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates1[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.zero,.zero,.zero,.zero] ++ suf))
theorem chunk1_ok : chunk1 = true := by decide +kernel
end CyclicTag.Found.Size5
