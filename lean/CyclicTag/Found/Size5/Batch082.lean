import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def certificates82 : Array Certificate := #[.halt 0]
noncomputable def chunk82 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates82[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.zero,.zero,.zero,.one] ++ suf))
theorem chunk82_ok : chunk82 = true := by decide +kernel
end CyclicTag.Found.Size5
