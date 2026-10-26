import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case41 : Certificate := .halt 0
noncomputable def certificates41 : Array Certificate := #[case41]
noncomputable def chunk41 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates41[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.one,.one,.one,.zero] ++ suf))
theorem chunk41_ok : chunk41 = true := by decide +kernel
end CyclicTag.Found.Size5
