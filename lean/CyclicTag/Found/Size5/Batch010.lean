import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def certificates10 : Array Certificate := #[.halt 0]
noncomputable def chunk10 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates10[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.zero,.one,.zero,.zero] ++ suf))
theorem chunk10_ok : chunk10 = true := by decide +kernel
end CyclicTag.Found.Size5
