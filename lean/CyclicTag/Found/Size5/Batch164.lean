import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case164 : Certificate := .halt 0
noncomputable def certificates164 : Array Certificate := #[case164]
noncomputable def chunk164 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates164[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.zero,.zero,.zero,.separator] ++ suf))
theorem chunk164_ok : chunk164 = true := by decide +kernel
end CyclicTag.Found.Size5
