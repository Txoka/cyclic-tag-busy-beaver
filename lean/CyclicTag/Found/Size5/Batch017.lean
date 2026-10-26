import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case17 : Certificate := .halt 0
noncomputable def certificates17 : Array Certificate := #[case17]
noncomputable def chunk17 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates17[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.separator,.one,.zero,.zero] ++ suf))
theorem chunk17_ok : chunk17 = true := by decide +kernel
end CyclicTag.Found.Size5
