import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case11 : Certificate := .halt 0
noncomputable def certificates11 : Array Certificate := #[case11]
noncomputable def chunk11 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates11[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.zero,.one,.zero,.zero] ++ suf))
theorem chunk11_ok : chunk11 = true := by decide +kernel
end CyclicTag.Found.Size5
