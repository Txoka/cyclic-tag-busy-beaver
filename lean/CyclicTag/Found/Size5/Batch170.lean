import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case170 : Certificate := .halt 0
noncomputable def certificates170 : Array Certificate := #[case170]
noncomputable def chunk170 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates170[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.separator,.zero,.zero,.separator] ++ suf))
theorem chunk170_ok : chunk170 = true := by decide +kernel
end CyclicTag.Found.Size5
