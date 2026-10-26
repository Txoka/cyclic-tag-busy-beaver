import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case5 : Certificate := .halt 0
noncomputable def certificates5 : Array Certificate := #[case5]
noncomputable def chunk5 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates5[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.one,.zero,.zero,.zero] ++ suf))
theorem chunk5_ok : chunk5 = true := by decide +kernel
end CyclicTag.Found.Size5
