import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case237 : Certificate := .halt 2
noncomputable def certificates237 : Array Certificate := #[case237]
noncomputable def chunk237 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates237[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.one,.separator,.separator,.separator] ++ suf))
theorem chunk237_ok : chunk237 = true := by decide +kernel
end CyclicTag.Found.Size5
