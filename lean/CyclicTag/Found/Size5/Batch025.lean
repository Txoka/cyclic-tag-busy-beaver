import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case25 : Certificate := .halt 1
noncomputable def certificates25 : Array Certificate := #[case25]
noncomputable def chunk25 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates25[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.separator,.separator,.zero,.zero] ++ suf))
theorem chunk25_ok : chunk25 = true := by decide +kernel
end CyclicTag.Found.Size5
