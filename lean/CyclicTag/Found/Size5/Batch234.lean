import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case234 : Certificate := .halt 2
noncomputable def certificates234 : Array Certificate := #[case234]
noncomputable def chunk234 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates234[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.zero,.separator,.separator,.separator] ++ suf))
theorem chunk234_ok : chunk234 = true := by decide +kernel
end CyclicTag.Found.Size5
