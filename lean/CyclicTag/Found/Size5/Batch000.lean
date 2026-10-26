import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def certificates0 : Array Certificate := #[.halt 0]
noncomputable def chunk0 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates0[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.zero,.zero,.zero,.zero] ++ suf))
theorem chunk0_ok : chunk0 = true := by decide +kernel
end CyclicTag.Found.Size5
