import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case106 : Certificate := .halt 1
noncomputable def certificates106 : Array Certificate := #[case106]
noncomputable def chunk106 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates106[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.separator,.separator,.zero,.one] ++ suf))
theorem chunk106_ok : chunk106 = true := by decide +kernel
end CyclicTag.Found.Size5
