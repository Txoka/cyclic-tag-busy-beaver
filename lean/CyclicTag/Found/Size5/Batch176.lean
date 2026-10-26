import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case176 : Certificate := .halt 0
noncomputable def certificates176 : Array Certificate := #[case176]
noncomputable def chunk176 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates176[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.one,.one,.zero,.separator] ++ suf))
theorem chunk176_ok : chunk176 = true := by decide +kernel
end CyclicTag.Found.Size5
