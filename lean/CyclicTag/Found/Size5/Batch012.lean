import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def certificates12 : Array Certificate := #[.halt 0]
noncomputable def chunk12 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates12[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.one,.one,.zero,.zero] ++ suf))
theorem chunk12_ok : chunk12 = true := by decide +kernel
end CyclicTag.Found.Size5
