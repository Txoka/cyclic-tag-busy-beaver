import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case165 : Certificate := .halt 4
noncomputable def certificates165 : Array Certificate := #[case165]
noncomputable def chunk165 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates165[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.one,.zero,.zero,.separator] ++ suf))
theorem chunk165_ok : chunk165 = true := by decide +kernel
end CyclicTag.Found.Size5
