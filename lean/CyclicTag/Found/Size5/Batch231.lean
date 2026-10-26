import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case231 : Certificate := .halt 1
noncomputable def certificates231 : Array Certificate := #[case231]
noncomputable def chunk231 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates231[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.separator,.one,.separator,.separator] ++ suf))
theorem chunk231_ok : chunk231 = true := by decide +kernel
end CyclicTag.Found.Size5
