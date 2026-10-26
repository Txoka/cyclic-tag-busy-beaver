import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case22 : Certificate := .halt 6
noncomputable def certificates22 : Array Certificate := #[case22]
noncomputable def chunk22 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates22[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.one,.separator,.zero,.zero] ++ suf))
theorem chunk22_ok : chunk22 = true := by decide +kernel
end CyclicTag.Found.Size5
