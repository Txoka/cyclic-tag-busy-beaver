import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case35 : Certificate := .halt 0
noncomputable def certificates35 : Array Certificate := #[case35]
noncomputable def chunk35 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates35[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.separator,.zero,.one,.zero] ++ suf))
theorem chunk35_ok : chunk35 = true := by decide +kernel
end CyclicTag.Found.Size5
