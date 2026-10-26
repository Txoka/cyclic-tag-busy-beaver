import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case132 : Certificate := .halt 1
noncomputable def certificates132 : Array Certificate := #[case132]
noncomputable def chunk132 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates132[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.separator,.separator,.one,.one] ++ suf))
theorem chunk132_ok : chunk132 = true := by decide +kernel
end CyclicTag.Found.Size5
