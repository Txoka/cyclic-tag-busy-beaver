import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def certificates109 : Array Certificate := #[.halt 0]
noncomputable def chunk109 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates109[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.zero,.zero,.one,.one] ++ suf))
theorem chunk109_ok : chunk109 = true := by decide +kernel
end CyclicTag.Found.Size5
