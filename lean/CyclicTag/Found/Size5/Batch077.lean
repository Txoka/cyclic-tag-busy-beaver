import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case77 : Certificate := .halt 0
noncomputable def certificates77 : Array Certificate := #[case77]
noncomputable def chunk77 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates77[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.one,.separator,.separator,.zero] ++ suf))
theorem chunk77_ok : chunk77 = true := by decide +kernel
end CyclicTag.Found.Size5
