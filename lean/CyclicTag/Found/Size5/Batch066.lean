import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case66 : Certificate := .halt 5
noncomputable def certificates66 : Array Certificate := #[case66]
noncomputable def chunk66 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates66[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.one,.one,.separator,.zero] ++ suf))
theorem chunk66_ok : chunk66 = true := by decide +kernel
end CyclicTag.Found.Size5
