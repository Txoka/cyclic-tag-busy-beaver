import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case135 : Certificate := .halt 3
noncomputable def certificates135 : Array Certificate := #[case135]
noncomputable def chunk135 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates135[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.zero,.zero,.separator,.one] ++ suf))
theorem chunk135_ok : chunk135 = true := by decide +kernel
end CyclicTag.Found.Size5
