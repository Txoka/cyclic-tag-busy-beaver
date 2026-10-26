import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case19 : Certificate := .halt 4
noncomputable def certificates19 : Array Certificate := #[case19]
noncomputable def chunk19 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates19[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.zero,.separator,.zero,.zero] ++ suf))
theorem chunk19_ok : chunk19 = true := by decide +kernel
end CyclicTag.Found.Size5
