import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def certificates118 : Array Certificate := #[.halt 0]
noncomputable def chunk118 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates118[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.zero,.one,.one,.one] ++ suf))
theorem chunk118_ok : chunk118 = true := by decide +kernel
end CyclicTag.Found.Size5
