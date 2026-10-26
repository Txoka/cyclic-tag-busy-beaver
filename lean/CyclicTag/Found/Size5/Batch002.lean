import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case2 : Certificate := .halt 0
noncomputable def certificates2 : Array Certificate := #[case2]
noncomputable def chunk2 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates2[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.zero,.zero,.zero,.zero] ++ suf))
theorem chunk2_ok : chunk2 = true := by decide +kernel
end CyclicTag.Found.Size5
