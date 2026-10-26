import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case47 : Certificate := .halt 0
noncomputable def certificates47 : Array Certificate := #[case47]
noncomputable def chunk47 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates47[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.zero,.separator,.one,.zero] ++ suf))
theorem chunk47_ok : chunk47 = true := by decide +kernel
end CyclicTag.Found.Size5
