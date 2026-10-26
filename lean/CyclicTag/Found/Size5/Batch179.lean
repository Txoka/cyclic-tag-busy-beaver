import CyclicTag.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace CyclicTag.Found.Size5
noncomputable def case179 : Certificate := .halt 0
noncomputable def certificates179 : Array Certificate := #[case179]
noncomputable def chunk179 : Bool := (codes 0).all (fun suf => checkCodeUsing #[] (fun s => (certificates179[rank (s.drop 5)]?).getD (.halt 0)) 6 ([.separator,.separator,.one,.zero,.separator] ++ suf))
theorem chunk179_ok : chunk179 = true := by decide +kernel
end CyclicTag.Found.Size5
