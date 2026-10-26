import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case150 : Certificate := .halt 1
noncomputable def certificates150 : Array Certificate := #[case150]
noncomputable def chunk150 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates150[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.separator,.one,.separator,.one] ++ suf))
theorem chunk150_ok : chunk150 = true := by decide +kernel
end CyclicTag.Found.Size5
