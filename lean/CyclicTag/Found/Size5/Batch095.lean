import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case95 : Certificate := .halt 0
noncomputable def certificates95 : Array Certificate := #[case95]
noncomputable def chunk95 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates95[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.one,.one,.zero,.one] ++ suf))
theorem chunk95_ok : chunk95 = true := by decide +kernel
end CyclicTag.Found.Size5
