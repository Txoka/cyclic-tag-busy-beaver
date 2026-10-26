import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def certificates91 : Array Certificate := #[.halt 0]
noncomputable def chunk91 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates91[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.zero,.one,.zero,.one] ++ suf))
theorem chunk91_ok : chunk91 = true := by decide +kernel
end CyclicTag.Found.Size5
