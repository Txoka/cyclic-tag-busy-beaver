import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case177 : Certificate := .halt 1
noncomputable def certificates177 : Array Certificate := #[case177]
noncomputable def chunk177 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates177[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.separator,.one,.zero,.separator] ++ suf))
theorem chunk177_ok : chunk177 = true := by decide +kernel
end CyclicTag.Found.Size5
