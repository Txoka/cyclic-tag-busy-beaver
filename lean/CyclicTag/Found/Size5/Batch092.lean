import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case92 : Certificate := .halt 0
noncomputable def certificates92 : Array Certificate := #[case92]
noncomputable def chunk92 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates92[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.zero,.one,.zero,.one] ++ suf))
theorem chunk92_ok : chunk92 = true := by decide +kernel
end CyclicTag.Found.Size5
