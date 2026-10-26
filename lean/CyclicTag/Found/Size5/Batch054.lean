import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case54 : Certificate := .halt 3
noncomputable def certificates54 : Array Certificate := #[case54]
noncomputable def chunk54 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates54[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.zero,.zero,.separator,.zero] ++ suf))
theorem chunk54_ok : chunk54 = true := by decide +kernel
end CyclicTag.Found.Size5
