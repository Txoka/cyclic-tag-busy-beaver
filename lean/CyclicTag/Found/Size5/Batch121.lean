import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def certificates121 : Array Certificate := #[.halt 0]
noncomputable def chunk121 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates121[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.one,.one,.one,.one] ++ suf))
theorem chunk121_ok : chunk121 = true := by decide +kernel
end CyclicTag.Found.Size5
