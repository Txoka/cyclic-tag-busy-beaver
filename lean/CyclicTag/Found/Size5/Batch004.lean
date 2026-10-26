import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def certificates4 : Array Certificate := #[.halt 0]
noncomputable def chunk4 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates4[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.one,.zero,.zero,.zero] ++ suf))
theorem chunk4_ok : chunk4 = true := by decide +kernel
end CyclicTag.Found.Size5
