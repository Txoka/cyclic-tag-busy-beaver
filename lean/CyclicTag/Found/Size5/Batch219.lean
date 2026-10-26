import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case219 : Certificate := .halt 3
noncomputable def certificates219 : Array Certificate := #[case219]
noncomputable def chunk219 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates219[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.one,.zero,.separator,.separator] ++ suf))
theorem chunk219_ok : chunk219 = true := by decide +kernel
end CyclicTag.Found.Size5
