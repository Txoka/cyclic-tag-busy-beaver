import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case14 : Certificate := .halt 0
noncomputable def certificates14 : Array Certificate := #[case14]
noncomputable def chunk14 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates14[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.one,.one,.zero,.zero] ++ suf))
theorem chunk14_ok : chunk14 = true := by decide +kernel
end CyclicTag.Found.Size5
