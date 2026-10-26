import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def certificates39 : Array Certificate := #[.halt 0]
noncomputable def chunk39 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates39[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.one,.one,.one,.zero] ++ suf))
theorem chunk39_ok : chunk39 = true := by decide +kernel
end CyclicTag.Found.Size5
