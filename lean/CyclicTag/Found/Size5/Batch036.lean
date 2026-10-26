import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def certificates36 : Array Certificate := #[.halt 0]
noncomputable def chunk36 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates36[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.zero,.one,.one,.zero] ++ suf))
theorem chunk36_ok : chunk36 = true := by decide +kernel
end CyclicTag.Found.Size5
