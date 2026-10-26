import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def certificates27 : Array Certificate := #[.halt 0]
noncomputable def chunk27 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates27[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.zero,.zero,.one,.zero] ++ suf))
theorem chunk27_ok : chunk27 = true := by decide +kernel
end CyclicTag.Found.Size5
