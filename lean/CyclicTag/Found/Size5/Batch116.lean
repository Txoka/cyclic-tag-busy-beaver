import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case116 : Certificate := .halt 0
noncomputable def certificates116 : Array Certificate := #[case116]
noncomputable def chunk116 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates116[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.separator,.zero,.one,.one] ++ suf))
theorem chunk116_ok : chunk116 = true := by decide +kernel
end CyclicTag.Found.Size5
