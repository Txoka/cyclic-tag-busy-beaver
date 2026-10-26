import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case50 : Certificate := .halt 0
noncomputable def certificates50 : Array Certificate := #[case50]
noncomputable def chunk50 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates50[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.one,.separator,.one,.zero] ++ suf))
theorem chunk50_ok : chunk50 = true := by decide +kernel
end CyclicTag.Found.Size5
