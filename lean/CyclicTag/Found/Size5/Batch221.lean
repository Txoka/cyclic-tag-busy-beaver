import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case221 : Certificate := .halt 0
noncomputable def certificates221 : Array Certificate := #[case221]
noncomputable def chunk221 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates221[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.one,.zero,.separator,.separator] ++ suf))
theorem chunk221_ok : chunk221 = true := by decide +kernel
end CyclicTag.Found.Size5
