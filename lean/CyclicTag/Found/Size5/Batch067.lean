import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case67 : Certificate := .halt 6
noncomputable def certificates67 : Array Certificate := #[case67]
noncomputable def chunk67 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates67[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.one,.one,.separator,.zero] ++ suf))
theorem chunk67_ok : chunk67 = true := by decide +kernel
end CyclicTag.Found.Size5
