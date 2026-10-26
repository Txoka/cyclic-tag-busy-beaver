import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case173 : Certificate := .halt 0
noncomputable def certificates173 : Array Certificate := #[case173]
noncomputable def chunk173 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates173[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.zero,.one,.zero,.separator] ++ suf))
theorem chunk173_ok : chunk173 = true := by decide +kernel
end CyclicTag.Found.Size5
