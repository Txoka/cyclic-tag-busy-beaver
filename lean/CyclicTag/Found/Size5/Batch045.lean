import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case45 : Certificate := .halt 2
noncomputable def certificates45 : Array Certificate := #[case45]
noncomputable def chunk45 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates45[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.zero,.separator,.one,.zero] ++ suf))
theorem chunk45_ok : chunk45 = true := by decide +kernel
end CyclicTag.Found.Size5
