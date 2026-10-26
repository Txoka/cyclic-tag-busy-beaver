import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case149 : Certificate := .halt 0
noncomputable def certificates149 : Array Certificate := #[case149]
noncomputable def chunk149 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates149[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.one,.one,.separator,.one] ++ suf))
theorem chunk149_ok : chunk149 = true := by decide +kernel
end CyclicTag.Found.Size5
