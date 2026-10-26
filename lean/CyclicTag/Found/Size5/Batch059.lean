import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case59 : Certificate := .halt 0
noncomputable def certificates59 : Array Certificate := #[case59]
noncomputable def chunk59 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates59[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.one,.zero,.separator,.zero] ++ suf))
theorem chunk59_ok : chunk59 = true := by decide +kernel
end CyclicTag.Found.Size5
