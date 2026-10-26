import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case110 : Certificate := .halt 0
noncomputable def certificates110 : Array Certificate := #[case110]
noncomputable def chunk110 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates110[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.zero,.zero,.one,.one] ++ suf))
theorem chunk110_ok : chunk110 = true := by decide +kernel
end CyclicTag.Found.Size5
