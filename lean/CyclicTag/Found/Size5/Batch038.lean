import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case38 : Certificate := .halt 0
noncomputable def certificates38 : Array Certificate := #[case38]
noncomputable def chunk38 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates38[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.zero,.one,.one,.zero] ++ suf))
theorem chunk38_ok : chunk38 = true := by decide +kernel
end CyclicTag.Found.Size5
