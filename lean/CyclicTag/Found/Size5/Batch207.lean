import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case207 : Certificate := .halt 2
noncomputable def certificates207 : Array Certificate := #[case207]
noncomputable def chunk207 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates207[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.zero,.separator,.one,.separator] ++ suf))
theorem chunk207_ok : chunk207 = true := by decide +kernel
end CyclicTag.Found.Size5
