import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case220 : Certificate := .halt 3
noncomputable def certificates220 : Array Certificate := #[case220]
noncomputable def chunk220 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates220[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.one,.zero,.separator,.separator] ++ suf))
theorem chunk220_ok : chunk220 = true := by decide +kernel
end CyclicTag.Found.Size5
