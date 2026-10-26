import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def certificates28 : Array Certificate := #[.halt 0]
noncomputable def chunk28 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates28[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.zero,.zero,.one,.zero] ++ suf))
theorem chunk28_ok : chunk28 = true := by decide +kernel
end CyclicTag.Found.Size5
