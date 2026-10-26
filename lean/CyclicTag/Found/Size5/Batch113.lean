import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case113 : Certificate := .halt 0
noncomputable def certificates113 : Array Certificate := #[case113]
noncomputable def chunk113 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates113[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.one,.zero,.one,.one] ++ suf))
theorem chunk113_ok : chunk113 = true := by decide +kernel
end CyclicTag.Found.Size5
