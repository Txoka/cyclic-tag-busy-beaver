import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case42 : Certificate := .halt 1
noncomputable def certificates42 : Array Certificate := #[case42]
noncomputable def chunk42 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates42[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.separator,.one,.one,.zero] ++ suf))
theorem chunk42_ok : chunk42 = true := by decide +kernel
end CyclicTag.Found.Size5
