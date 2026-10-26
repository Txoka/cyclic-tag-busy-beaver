import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def certificates85 : Array Certificate := #[.halt 0]
noncomputable def chunk85 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates85[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.one,.zero,.zero,.one] ++ suf))
theorem chunk85_ok : chunk85 = true := by decide +kernel
end CyclicTag.Found.Size5
