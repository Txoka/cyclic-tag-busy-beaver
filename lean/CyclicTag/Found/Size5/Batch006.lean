import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case6 : Certificate := .halt 1
noncomputable def certificates6 : Array Certificate := #[case6]
noncomputable def chunk6 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates6[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.separator,.zero,.zero,.zero] ++ suf))
theorem chunk6_ok : chunk6 = true := by decide +kernel
end CyclicTag.Found.Size5
