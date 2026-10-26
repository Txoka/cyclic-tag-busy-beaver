import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def certificates84 : Array Certificate := #[.halt 0]
noncomputable def chunk84 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates84[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.one,.zero,.zero,.one] ++ suf))
theorem chunk84_ok : chunk84 = true := by decide +kernel
end CyclicTag.Found.Size5
