import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def certificates40 : Array Certificate := #[.halt 0]
noncomputable def chunk40 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates40[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.one,.one,.one,.zero] ++ suf))
theorem chunk40_ok : chunk40 = true := by decide +kernel
end CyclicTag.Found.Size5
