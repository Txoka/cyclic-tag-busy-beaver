import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case168 : Certificate := .halt 1
noncomputable def certificates168 : Array Certificate := #[case168]
noncomputable def chunk168 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates168[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.separator,.zero,.zero,.separator] ++ suf))
theorem chunk168_ok : chunk168 = true := by decide +kernel
end CyclicTag.Found.Size5
