import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def certificates93 : Array Certificate := #[.halt 0]
noncomputable def chunk93 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates93[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.one,.one,.zero,.one] ++ suf))
theorem chunk93_ok : chunk93 = true := by decide +kernel
end CyclicTag.Found.Size5
