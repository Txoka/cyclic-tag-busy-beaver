import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def certificates9 : Array Certificate := #[.halt 0]
noncomputable def chunk9 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates9[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.zero,.one,.zero,.zero] ++ suf))
theorem chunk9_ok : chunk9 = true := by decide +kernel
end CyclicTag.Found.Size5
