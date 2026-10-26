import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def certificates3 : Array Certificate := #[.halt 0]
noncomputable def chunk3 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates3[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.one,.zero,.zero,.zero] ++ suf))
theorem chunk3_ok : chunk3 = true := by decide +kernel
end CyclicTag.Found.Size5
