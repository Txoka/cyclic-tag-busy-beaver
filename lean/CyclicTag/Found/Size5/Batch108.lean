import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def certificates108 : Array Certificate := #[.halt 0]
noncomputable def chunk108 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates108[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.zero,.zero,.one,.one] ++ suf))
theorem chunk108_ok : chunk108 = true := by decide +kernel
end CyclicTag.Found.Size5
