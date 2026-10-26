import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case55 : Certificate := .halt 4
noncomputable def certificates55 : Array Certificate := #[case55]
noncomputable def chunk55 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates55[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.zero,.zero,.separator,.zero] ++ suf))
theorem chunk55_ok : chunk55 = true := by decide +kernel
end CyclicTag.Found.Size5
