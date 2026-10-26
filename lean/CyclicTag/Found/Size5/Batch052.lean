import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case52 : Certificate := .halt 1
noncomputable def certificates52 : Array Certificate := #[case52]
noncomputable def chunk52 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates52[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.separator,.separator,.one,.zero] ++ suf))
theorem chunk52_ok : chunk52 = true := by decide +kernel
end CyclicTag.Found.Size5
