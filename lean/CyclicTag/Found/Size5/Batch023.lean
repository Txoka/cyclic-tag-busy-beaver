import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case23 : Certificate := .halt 0
noncomputable def certificates23 : Array Certificate := #[case23]
noncomputable def chunk23 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates23[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.one,.separator,.zero,.zero] ++ suf))
theorem chunk23_ok : chunk23 = true := by decide +kernel
end CyclicTag.Found.Size5
