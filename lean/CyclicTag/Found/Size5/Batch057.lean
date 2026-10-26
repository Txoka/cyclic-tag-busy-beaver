import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case57 : Certificate := .halt 4
noncomputable def certificates57 : Array Certificate := #[case57]
noncomputable def chunk57 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates57[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.one,.zero,.separator,.zero] ++ suf))
theorem chunk57_ok : chunk57 = true := by decide +kernel
end CyclicTag.Found.Size5
