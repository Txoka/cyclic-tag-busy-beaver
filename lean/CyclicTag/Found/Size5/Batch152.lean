import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case152 : Certificate := .halt 0
noncomputable def certificates152 : Array Certificate := #[case152]
noncomputable def chunk152 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates152[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.separator,.one,.separator,.one] ++ suf))
theorem chunk152_ok : chunk152 = true := by decide +kernel
end CyclicTag.Found.Size5
