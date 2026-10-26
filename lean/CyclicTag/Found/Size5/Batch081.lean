import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def certificates81 : Array Certificate := #[.halt 0]
noncomputable def chunk81 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates81[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.zero,.zero,.zero,.one] ++ suf))
theorem chunk81_ok : chunk81 = true := by decide +kernel
end CyclicTag.Found.Size5
