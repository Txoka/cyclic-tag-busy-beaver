import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case210 : Certificate := .halt 2
noncomputable def certificates210 : Array Certificate := #[case210]
noncomputable def chunk210 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates210[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.one,.separator,.one,.separator] ++ suf))
theorem chunk210_ok : chunk210 = true := by decide +kernel
end CyclicTag.Found.Size5
