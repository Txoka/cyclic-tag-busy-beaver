import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case86 : Certificate := .halt 0
noncomputable def certificates86 : Array Certificate := #[case86]
noncomputable def chunk86 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates86[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.one,.zero,.zero,.one] ++ suf))
theorem chunk86_ok : chunk86 = true := by decide +kernel
end CyclicTag.Found.Size5
