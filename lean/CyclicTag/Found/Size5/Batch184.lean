import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case184 : Certificate := .halt 3
noncomputable def certificates184 : Array Certificate := #[case184]
noncomputable def chunk184 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates184[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.one,.one,.separator,.zero,.separator] ++ suf))
theorem chunk184_ok : chunk184 = true := by decide +kernel
end CyclicTag.Found.Size5
