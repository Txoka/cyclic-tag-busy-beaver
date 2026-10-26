import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case101 : Certificate := .halt 0
noncomputable def certificates101 : Array Certificate := #[case101]
noncomputable def chunk101 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates101[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.zero,.separator,.zero,.one] ++ suf))
theorem chunk101_ok : chunk101 = true := by decide +kernel
end CyclicTag.Found.Size5
