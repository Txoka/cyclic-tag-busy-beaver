import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def certificates112 : Array Certificate := #[.halt 0]
noncomputable def chunk112 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates112[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.one,.zero,.one,.one] ++ suf))
theorem chunk112_ok : chunk112 = true := by decide +kernel
end CyclicTag.Found.Size5
