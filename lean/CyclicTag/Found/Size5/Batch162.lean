import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case162 : Certificate := .halt 4
noncomputable def certificates162 : Array Certificate := #[case162]
noncomputable def chunk162 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates162[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.zero,.zero,.zero,.separator] ++ suf))
theorem chunk162_ok : chunk162 = true := by decide +kernel
end CyclicTag.Found.Size5
