import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def certificates90 : Array Certificate := #[.halt 0]
noncomputable def chunk90 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates90[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.zero,.one,.zero,.one] ++ suf))
theorem chunk90_ok : chunk90 = true := by decide +kernel
end CyclicTag.Found.Size5
