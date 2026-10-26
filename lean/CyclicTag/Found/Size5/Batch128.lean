import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case128 : Certificate := .halt 0
noncomputable def certificates128 : Array Certificate := #[case128]
noncomputable def chunk128 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates128[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.zero,.separator,.one,.one] ++ suf))
theorem chunk128_ok : chunk128 = true := by decide +kernel
end CyclicTag.Found.Size5
