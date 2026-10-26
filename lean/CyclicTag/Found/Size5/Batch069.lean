import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case69 : Certificate := .halt 1
noncomputable def certificates69 : Array Certificate := #[case69]
noncomputable def chunk69 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates69[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.separator,.one,.separator,.zero] ++ suf))
theorem chunk69_ok : chunk69 = true := by decide +kernel
end CyclicTag.Found.Size5
