import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case227 : Certificate := .halt 0
noncomputable def certificates227 : Array Certificate := #[case227]
noncomputable def chunk227 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates227[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.zero,.one,.separator,.separator] ++ suf))
theorem chunk227_ok : chunk227 = true := by decide +kernel
end CyclicTag.Found.Size5
