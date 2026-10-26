import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case209 : Certificate := .halt 0
noncomputable def certificates209 : Array Certificate := #[case209]
noncomputable def chunk209 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates209[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.zero,.separator,.one,.separator] ++ suf))
theorem chunk209_ok : chunk209 = true := by decide +kernel
end CyclicTag.Found.Size5
