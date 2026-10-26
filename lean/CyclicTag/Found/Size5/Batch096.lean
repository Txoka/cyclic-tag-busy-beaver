import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case96 : Certificate := .halt 1
noncomputable def certificates96 : Array Certificate := #[case96]
noncomputable def chunk96 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates96[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.zero,.separator,.one,.zero,.one] ++ suf))
theorem chunk96_ok : chunk96 = true := by decide +kernel
end CyclicTag.Found.Size5
