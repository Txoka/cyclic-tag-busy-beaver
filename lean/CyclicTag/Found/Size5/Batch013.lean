import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def certificates13 : Array Certificate := #[.halt 0]
noncomputable def chunk13 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates13[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.one,.one,.zero,.zero] ++ suf))
theorem chunk13_ok : chunk13 = true := by decide +kernel
end CyclicTag.Found.Size5
