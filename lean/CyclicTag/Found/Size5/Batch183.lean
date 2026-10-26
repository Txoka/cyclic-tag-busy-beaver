import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case183 : Certificate := .halt 2
noncomputable def certificates183 : Array Certificate := #[case183]
noncomputable def chunk183 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates183[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.one,.separator,.zero,.separator] ++ suf))
theorem chunk183_ok : chunk183 = true := by decide +kernel
end CyclicTag.Found.Size5
