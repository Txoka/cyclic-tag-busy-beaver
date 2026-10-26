import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case193 : Certificate := .halt 4
noncomputable def certificates193 : Array Certificate := #[case193]
noncomputable def chunk193 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates193[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.one,.zero,.one,.separator] ++ suf))
theorem chunk193_ok : chunk193 = true := by decide +kernel
end CyclicTag.Found.Size5
