import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case195 : Certificate := .halt 1
noncomputable def certificates195 : Array Certificate := #[case195]
noncomputable def chunk195 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates195[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.separator,.zero,.one,.separator] ++ suf))
theorem chunk195_ok : chunk195 = true := by decide +kernel
end CyclicTag.Found.Size5
