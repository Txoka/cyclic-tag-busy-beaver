import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case204 : Certificate := .halt 1
noncomputable def certificates204 : Array Certificate := #[case204]
noncomputable def chunk204 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates204[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.separator,.one,.one,.separator] ++ suf))
theorem chunk204_ok : chunk204 = true := by decide +kernel
end CyclicTag.Found.Size5
