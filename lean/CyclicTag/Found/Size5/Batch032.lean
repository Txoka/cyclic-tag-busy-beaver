import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case32 : Certificate := .halt 0
noncomputable def certificates32 : Array Certificate := #[case32]
noncomputable def chunk32 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates32[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.one,.zero,.one,.zero] ++ suf))
theorem chunk32_ok : chunk32 = true := by decide +kernel
end CyclicTag.Found.Size5
