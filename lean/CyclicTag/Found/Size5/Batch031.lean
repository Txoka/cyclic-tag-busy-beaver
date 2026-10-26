import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def certificates31 : Array Certificate := #[.halt 0]
noncomputable def chunk31 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates31[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.one,.zero,.one,.zero] ++ suf))
theorem chunk31_ok : chunk31 = true := by decide +kernel
end CyclicTag.Found.Size5
