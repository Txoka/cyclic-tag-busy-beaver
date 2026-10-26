import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case146 : Certificate := .halt 0
noncomputable def certificates146 : Array Certificate := #[case146]
noncomputable def chunk146 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates146[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.zero,.one,.separator,.one] ++ suf))
theorem chunk146_ok : chunk146 = true := by decide +kernel
end CyclicTag.Found.Size5
