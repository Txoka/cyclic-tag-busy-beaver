import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case29 : Certificate := .halt 0
noncomputable def certificates29 : Array Certificate := #[case29]
noncomputable def chunk29 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates29[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.zero,.zero,.one,.zero] ++ suf))
theorem chunk29_ok : chunk29 = true := by decide +kernel
end CyclicTag.Found.Size5
