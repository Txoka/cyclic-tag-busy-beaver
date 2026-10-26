import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case167 : Certificate := .halt 0
noncomputable def certificates167 : Array Certificate := #[case167]
noncomputable def chunk167 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates167[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.one,.zero,.zero,.separator] ++ suf))
theorem chunk167_ok : chunk167 = true := by decide +kernel
end CyclicTag.Found.Size5
